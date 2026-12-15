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