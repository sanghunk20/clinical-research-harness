# Inclusion / Exclusion Criteria — {{STUDY_NAME}}

## 모집단 정의 (Source Population)

*(예: 2015-01-01 ~ 2024-12-31 ___ 병원에서 ___ 진단으로 입원한 모든 성인 환자)*

## 포함 기준 (Inclusion Criteria)

다음 조건을 **모두** 만족하는 환자:

1. *(예: 만 18세 이상)*
2. *(예: ICD-10 코드 ___ 진단 받음)*
3. *(예: 추적관찰 30일 이상)*

## 제외 기준 (Exclusion Criteria)

다음 중 **하나라도** 해당하는 환자는 제외:

1. *(예: 입원 시 사망 또는 24시간 내 사망)*
2. *(예: 동의 거부)*
3. *(예: 주요 변수 결측)*
4. *(예: 임신 중인 환자)*

## 운용적 정의 (Operational Definitions)

각 기준을 데이터에서 어떻게 식별할지 명시:

| 기준 | 데이터 소스 | 식별 방법 |
|---|---|---|
| 18세 이상 | EMR demographics | `(index_date - birth_date).days / 365.25 >= 18` |
| ___ 진단 | EMR diagnosis table | ICD-10 in (`I50.0`, `I50.1`, ...) |
| 30일 추적관찰 | EMR encounter | last_visit_date - index_date >= 30 |

## Index Date 정의

*(언제를 0일로 잡을 것인가? 분석에서 매우 중요)*

예: "수술 종료 시점" / "첫 입원일" / "첫 진단일"

## 추적관찰 기간

- 시작: 
- 종료 시점 정의:
  - [ ] 사망
  - [ ] 사건 발생
  - [ ] 추적 종료일 (administrative censoring)
  - [ ] Loss to follow-up
  - [ ] 기타: 

## 적용 순서

1. Source population 추출 (N = ___)
2. 포함 기준 1 적용 → N = ___
3. 포함 기준 2 적용 → N = ___
4. 제외 기준 1 적용 → N = ___
5. ...
6. **최종 분석 대상 (N = ___)**

> 위 단계별 인원수는 분석 후 `flow-diagram.md`에 자동 갱신
