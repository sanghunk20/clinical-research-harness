# Table 1: Baseline Characteristics — {{STUDY_NAME}}

> 자동 생성 권장. 분석 코드(`code/03_baseline_table.R`)의 출력으로 갱신.
> 마지막 갱신: YYYY-MM-DD HH:MM

## Table 1

| Variable | Total (N=___) | Group A (n=___) | Group B (n=___) | p-value* | SMD† |
|---|---|---|---|---|---|
| Age, mean (SD) | | | | | |
| Female, n (%) | | | | | |
| BMI, mean (SD) | | | | | |
| **Comorbidities** | | | | | |
| &nbsp;&nbsp;Diabetes, n (%) | | | | | |
| &nbsp;&nbsp;Hypertension, n (%) | | | | | |
| &nbsp;&nbsp;CKD, n (%) | | | | | |
| **Laboratory** | | | | | |
| &nbsp;&nbsp;Creatinine, median [IQR] | | | | | |
| &nbsp;&nbsp;eGFR, mean (SD) | | | | | |
| **Medication** | | | | | |
| &nbsp;&nbsp;Statin, n (%) | | | | | |

\* p-value: 두 군 비교 (참고용, 군간 균형 평가에는 SMD 권장)
† SMD: standardized mean difference (≥ 0.1 시 불균형 의심)

## 표 작성 규칙

- 연속변수: 정규분포면 mean (SD), 비정규면 median [IQR]
- 범주변수: n (%)
- 결측치: 변수별로 결측 N 명시 (각주 또는 별도 열)
- 소수점: 평균/SD는 1자리, 비율은 1자리
- p-value: 정확값 (p = 0.034) — < 0.001은 "<0.001"

## 자동화 코드 예시 (R)

```r
library(tableone)
library(gtsummary)

# tableone
vars <- c("age", "sex", "bmi", "dm", "htn", "creatinine", "statin")
tab1 <- CreateTableOne(vars = vars, strata = "exposure", data = df, 
                       smd = TRUE)
print(tab1, smd = TRUE, nonnormal = c("creatinine"))

# gtsummary
df %>%
  tbl_summary(by = exposure, missing = "ifany") %>%
  add_p() %>%
  add_difference()  # SMD
```

> 작성 후 표 데이터는 `outputs/table1.html` 또는 `outputs/table1.docx`에 저장.
