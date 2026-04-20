# Sensitivity Analysis Plan — {{STUDY_NAME}}

> ⚠️ SAP의 일부. 봉인 후 변경 금지.

> 결과의 robustness를 확인하기 위한 분석. 가정/정의를 바꿨을 때도 결론이 같은가?

## 결측치 가정 변경

- [ ] **Complete case** vs Multiple imputation 비교
- [ ] **Tipping point analysis**: 결측치를 worst-case로 imputation했을 때 결론이 뒤집히는 지점
- [ ] **MNAR 가정 시뮬레이션** (delta-adjustment)

## 이상치 / 극단값 처리

- [ ] **Winsorization** (1st-99th percentile)
- [ ] **Trimming** (제외)
- [ ] **Log/rank 변환**
- [ ] 영향관측치 제거 후 재분석 (Cook's distance > 4/n)

## 변수 정의 변경

- [ ] **노출 변수 cutoff 변경** (예: median → tertile)
- [ ] **Outcome 정의 변경** (예: 30일 → 90일 사망률)
- [ ] **Index date 변경** (입원일 → 진단일)

## 모형 변경

- [ ] **다른 회귀 모형** (예: 로지스틱 → Poisson)
- [ ] **보정변수 추가/제거**
  - 최소 모형 (age + sex만)
  - 완전 모형 (모든 후보 confounder)
- [ ] **Propensity score 사용 (관찰연구)**
  - PS matching (1:1, caliper 0.2)
  - PS weighting (IPTW)
  - PS adjustment

## 분석 대상 변경

- [ ] **하위 표본** (예: 추적 ≥ 90일)
- [ ] **다기관 연구 시 단일기관 분석**

## 미측정 교란 (Unmeasured Confounding)

- [ ] **E-value 계산** — 미측정 교란이 결과를 무효화하려면 얼마나 강해야 하는지

## 결과 해석 기준

각 sensitivity analysis 결과가 primary와:
- **방향(direction) 일치** + **유의성 일치** → robust
- 방향 일치하나 유의성 불일치 → 부분적 robust
- 방향 불일치 → not robust, 한계 논의 필수

## 코드 위치

- `code/06_sensitivity_analysis.R`
- 결과: `docs/analyses/planned/sensitivity_<YYYY-MM-DD>.md`
