-- 분석 1: 깨끗한 랩(is_accurate) 기준 평균/베스트 랩
SELECT driver_code,
       COUNT(*)                  AS clean_laps,
       AVG(lap_time_ms) / 1000.0 AS avg_lap_sec,
       MIN(lap_time_ms) / 1000.0 AS best_lap_sec
FROM laps
WHERE is_accurate = true
GROUP BY driver_code;

-- 분석 2: 제외된 랩(세이프티카, 피트 인·아웃) 확인
SELECT driver_code, lap_number,
       lap_time_ms / 1000.0 AS lap_sec,
       pit_in, compound, tyre_life
FROM laps
WHERE is_accurate = false
ORDER BY lap_number, driver_code;

-- 분석 3: 피트레인 시간 (셀프 조인: 들어간 랩 + 다음 랩)
SELECT a.driver_code,
       a.lap_number                                    AS pit_lap,
       (b.pit_out_time_ms - a.pit_in_time_ms) / 1000.0 AS pit_lane_sec
FROM laps a
JOIN laps b
  ON b.driver_code = a.driver_code
 AND b.lap_number  = a.lap_number + 1
WHERE a.pit_in = true;

-- 분석 4: 타이어 데그 (스틴트별 기울기, ms/랩)
-- 연료 보정: 결과 기울기 + 55ms (랩당 연료 효과 추정값)
SELECT driver_code, stint, compound,
       COUNT(*)                                              AS laps,
       MIN(tyre_life)                                        AS first_life,
       MAX(tyre_life)                                        AS last_life,
       ROUND(AVG(lap_time_ms) / 1000.0, 3)                   AS avg_sec,
       ROUND(regr_slope(lap_time_ms, tyre_life)::numeric, 1) AS ms_per_lap
FROM laps
WHERE is_accurate = true
GROUP BY driver_code, stint, compound
ORDER BY driver_code, stint;

