import fastf1

# 1. 캐시 켜기 – 방금 만든 폴더 이름
fastf1.Cache.enable_cache('cache')

# 2. 레이스 불러오기 – 연도, 장소, 'R'(레이스)
session = fastf1.get_session(2025, 'Azerbaijan', 'R')
session.load()

# 3. 두 드라이버만 고르기 – 세 글자 코드 2개
laps = session.laps.pick_drivers(['RUS', 'SAI'])

# 4. 확인
print(laps.columns)
print(laps['Driver'].value_counts())

# 5. 저장 – data 폴더 안에 파일 이름 정하기
laps.to_csv('data/baku2025_rus_sai_laps.csv', index=False)