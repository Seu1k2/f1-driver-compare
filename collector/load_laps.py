import os
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()
engine = create_engine(os.getenv('DATABASE_URL'))

# 1. CSV 읽기 – 1단계에서 저장한 파일 이름
df = pd.read_csv('data/baku2025_rus_sai_laps.csv')

# 2. 시간 → 밀리초 정수로 바꾸는 함수
def to_ms(col):
    return (pd.to_timedelta(col).dt.total_seconds() * 1000).round().astype('Int64')

df['lap_time_ms'] = to_ms(df['LapTime'])
df['sector1_ms'] = to_ms(df['Sector1Time'])   # 섹터1 시간 컬럼 이름
df['sector2_ms'] = to_ms(df['Sector2Time'])
df['sector3_ms'] = to_ms(df['Sector3Time'])
df['pit_in_time_ms'] = to_ms(df['PitInTime'])   # 피트 들어간 시각
df['pit_out_time_ms'] = to_ms(df['PitOutTime'])   # 피트 나온 시각

# 3. 피트 들어갔나? (PitInTime에 값이 있으면 True)
df['pit_in'] = df['PitInTime'].notna()

# 4. CSV에서 소수(51.0)로 읽힌 정수 컬럼 정리
for c in ['LapNumber', 'TyreLife', 'Stint', 'Position']:
    df[c] = df[c].astype('Int64')

with engine.begin() as conn:
    # 5. races 먼저 넣기 (laps가 races를 가리키니까 순서 중요!)
    race_id = conn.execute(text(
        "INSERT INTO races (year, name) VALUES (2025, 'Azerbaijan') RETURNING race_id"
    )).scalar()

    # 6. drivers 넣기 – 드라이버별로 한 줄씩만
    drivers = df[['Driver', 'DriverNumber', 'Team']].drop_duplicates()
    drivers.columns = ['driver_code', 'driver_number', 'team']
    drivers.to_sql('drivers', conn, if_exists='append', index=False)

    # 7. laps 넣기 – FastF1 컬럼 이름 → 우리 테이블 컬럼 이름
    df['race_id'] = race_id
    laps = df.rename(columns={
        'Driver': 'driver_code',
        'LapNumber': 'lap_number',
        'Compound': 'compound',
        'TyreLife': 'tyre_life',
        'Stint': 'stint',
        'SpeedST': 'speed_st',
        'Position': 'position',
        'IsAccurate': 'is_accurate',
    })[['race_id', 'driver_code', 'lap_number', 'lap_time_ms', 
        'sector1_ms', 'sector2_ms', 'sector3_ms', 'compound',
        'tyre_life', 'stint', 'pit_in', 'speed_st', 'position', 'is_accurate',
        'pit_in_time_ms', 'pit_out_time_ms']]
    laps.to_sql('laps', conn, if_exists='append', index=False)

print('완료!', len(laps), '랩 저장')