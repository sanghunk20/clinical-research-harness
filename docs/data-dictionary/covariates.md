# Covariates / Confounders — {{STUDY_NAME}}

## 보정변수 선정 근거

다음 중 어떤 전략으로 confounder를 선정했는가:

- [ ] **사전 지식 기반** (DAG: Directed Acyclic Graph)
- [ ] **선행 연구에서 보고된 confounder**
- [ ] **표 1에서 두 군간 차이 (p < 0.1)** ⚠️ 권장하지 않음
- [ ] **단변수 분석에서 outcome과 연관 (p < 0.2)** ⚠️ 권장하지 않음
- [ ] **Change-in-estimate (10% 변화)**
- [ ] **자동 변수 선택** (stepwise, LASSO 등)

> 권장: DAG 기반 사전 지식. 데이터 기반 선택은 bias 위험.

## DAG (Directed Acyclic Graph)

```
*(예시 - dagitty.net 또는 Mermaid로 작성)*

  Age ──┬──► Exposure
        │       │
        ├──► Outcome ◄── ...
        │
  Sex ──┘

Confounders to adjust: Age, Sex, ...
```

## 인구사회학적 변수

| 변수명 | 레이블 | 타입 | 단위 | 결측처리 |
|---|---|---|---|---|
| `age` | 연령 | numeric | year | complete case |
| `sex` | 성별 | factor (M/F) | - | complete case |
| `bmi` | 체질량지수 | numeric | kg/m² | MI |
| `smoking` | 흡연 | factor (never/ex/current) | - | MI |
| `alcohol` | 음주 | factor | - | MI |

## 동반질환 (Comorbidity)

| 변수명 | 레이블 | 정의 (ICD-10 등) |
|---|---|---|
| `dm` | 당뇨 | E10-E14 또는 HbA1c ≥ 6.5 또는 약물 |
| `htn` | 고혈압 | I10-I15 또는 수축기 ≥ 140 또는 약물 |
| `ckd` | 만성신장질환 | eGFR < 60 또는 N18 |
| ... | | |

## 검사실 결과 (Laboratory)

| 변수명 | 레이블 | 단위 | 측정 시점 | 결측처리 |
|---|---|---|---|---|
| `creatinine` | 크레아티닌 | mg/dL | baseline | MI |
| `egfr` | 추정사구체여과율 | mL/min/1.73m² | baseline (CKD-EPI) | MI |
| `albumin` | 알부민 | g/dL | baseline | MI |

## 약물 (Medication)

| 변수명 | 레이블 | 정의 |
|---|---|---|
| `statin` | 스타틴 사용 | baseline 처방 |
| `acei_arb` | ACEi/ARB 사용 | |

## 파생 변수 계산식

```r
# 예시: Charlson Comorbidity Index
df$cci <- with(df, 
  (mi * 1) + (chf * 1) + (pvd * 1) + ... )

# eGFR (CKD-EPI 2021)
df$egfr <- ckd_epi(creatinine = df$creatinine, age = df$age, sex = df$sex)
```

## 결측 패턴

분석 시작 전 결측 패턴 검토 결과 기록:

| 변수 | 결측 % | 패턴 (MCAR/MAR/MNAR 가정) | 처리 방법 |
|---|---|---|---|
| | | | |
