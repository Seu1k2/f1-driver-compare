# F1 Driver Compare

FastF1으로 F1 레이스 데이터를 수집하고, PostgreSQL에 저장해서 분석한 뒤, Next.js로 시각화하는 개인 프로젝트.

## 첫 목표
- 2025 아제르바이잔 GP (바쿠, 9월 21일) 레이스: 조지 러셀(RUS) vs 카를로스 사인츠(SAI) 비교

## 데이터 흐름
FastF1 (수집) → PostgreSQL (저장) → SQL 분석 → Next.js (시각화)

## 폴더 구조
- `collector/` : FastF1 데이터 수집 (Python)
- `db/` : 테이블 설계 SQL
- `web/` : Next.js 시각화
- `data/` : 뽑은 CSV (Git에 안 올림)

## 진행 기록
- [ ] 0단계: 레포 / 가상환경 세팅
- [ ] 1단계: FastF1으로 랩 데이터 CSV 저장
- [ ] 2단계: PostgreSQL 테이블 설계 + 저장
- [ ] 3단계: SQL 분석
- [ ] 4단계: Next.js 차트

## 막혔던 점 & 해결
(여기에 그때그때 적기)
