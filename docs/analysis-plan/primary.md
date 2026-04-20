# Primary Analysis Plan — {{STUDY_NAME}}

> ⚠️ **이 문서는 SAP의 일부입니다.** `LOCKED.md` 생성 후에는 변경 금지.
> 변경이 불가피한 경우 `analyses/deviations.md`에 기록하고 사용자 승인 받을 것.

## 분석 대상

- **Analysis set**:
  - [ ] Intention-to-treat (ITT)
  - [ ] Per-protocol (PP)
  - [ ] As-treated
  - [ ] Modified ITT
  - [ ] Complete case (관찰연구)

## 1차 가설 검정

- **H₀**: 
- **H₁**: 
- **유의수준**: α = 0.05 (양측)

## 통계 모델

- [ ] 두 군 비율 비교 (chi-square / Fisher exact)
- [ ] 두 군 평균 비교 (t-test / Wilcoxon)
- [ ] 다변량 로지스틱 회귀 (binary outcome)
- [ ] 다변량 선형 회귀 (continuous outcome)
- [ ] Cox 비례위험 모형 (time-to-event)
- [ ] 경쟁위험 모형 (Fine-Gray)
- [ ] 일반화추정방정식 (GEE) / 혼합효과 모형 (반복측정)
- [ ] Propensity score matching / weighting
- [ ] 도구변수 분석 (instrumental variable)
- [ ] 기타: 

## 모형 식 (Model Specification)

```
# 예: Cox 회귀
Surv(time, event) ~ exposure + age + sex + bmi + comorbidity_index
```

### 보정변수 목록 (사전 확정)

다음 변수만 모형에 포함하며, **데이터를 본 후 추가/제거하지 않는다**:

1. age
2. sex
3. ...

### 모형 가정 점검

- [ ] 선형성 (continuous predictor)
- [ ] 비례위험 (Cox)
- [ ] 다중공선성 (VIF)
- [ ] 영향관측치 (influential points)
- [ ] 잔차 진단 (residual plot)

## 결측치 처리

- [ ] Complete case analysis (이유: ___)
- [ ] **Multiple imputation by chained equations (MICE)**
  - 결측 변수: 
  - Auxiliary 변수: 
  - 대체 횟수 (m): 20
  - Burn-in iteration: 10
  - 결과 통합: Rubin's rules
- [ ] 단일대체 (LOCF, mean imputation 등) — ⚠️ 권장하지 않음

## 효과 크기 보고

- [ ] OR / RR / HR + 95% CI
- [ ] Adjusted mean difference + 95% CI
- [ ] NNT (필요한 경우)

## 분석 코드 위치

- 스크립트: `code/04_primary_analysis.R`
- 결과 저장: `docs/analyses/planned/primary_<YYYY-MM-DD>.md`

## 참고

- 다중비교 보정 정책: `subgroup.md` 참조
- 민감도 분석: `sensitivity.md` 참조
