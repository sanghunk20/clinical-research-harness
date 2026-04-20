# Sample Size Justification — {{STUDY_NAME}}

> 사전(a priori) 검정력 분석. SAP 봉인 전에 확정.

## 가설 / 효과 크기

- 귀무가설 H₀: 
- 대립가설 H₁: 
- **검출하고자 하는 최소 임상적으로 의미 있는 차이 (MCID)**: 

## 가정

| 항목 | 값 | 근거 / 출처 |
|---|---|---|
| 유의수준 (α) | 0.05 (양측) | 관행 |
| 검정력 (1-β) | 0.80 또는 0.90 | |
| 대조군 사건율 | | (선행 연구 / pilot) |
| 효과 크기 (RR/OR/HR/Cohen's d) | | |
| 결측 / 추적탈락 보정률 | 10-15% | |
| 군간 비율 (allocation ratio) | 1:1 | |

## 산출 방법

- [ ] 두 비율 비교 (chi-square / Fisher)
- [ ] 두 평균 비교 (t-test)
- [ ] 생존분석 (log-rank / Cox)
- [ ] 회귀분석 (events per variable rule, EPV ≥ 10)
- [ ] 진단 정확도 (민감도/특이도 신뢰구간 폭)
- [ ] 일치도 (kappa, ICC)
- [ ] 비열등성 / 동등성 (margin: ___)

## 산출 도구

- [ ] G*Power
- [ ] R: `pwr` / `survival` / `epiR` / `pmsampsize`
- [ ] PASS
- [ ] Stata: `power` command
- [ ] 손계산

### 코드 (재현 가능)

```r
# 예시: 두 비율 비교
library(pwr)
pwr.2p.test(h = ES.h(p1 = 0.20, p2 = 0.10), 
            sig.level = 0.05, 
            power = 0.80)
# → 군당 n = ___
```

## 결과

- **군당 필요 표본수**: n = ___
- **총 필요 표본수**: N = ___
- **추적탈락 보정 후 모집 목표**: N = ___

## 실제 모집된 표본수와 비교

| | 계획 | 실제 |
|---|---|---|
| 전체 N | | |
| 노출군 | | |
| 비노출군 | | |
| Power 재산출 (post-hoc, 참고용) | | |

> Post-hoc power 분석은 보고하지 않는 것이 일반적 (의미 없음). 실제 N과 관찰 효과의 신뢰구간 폭으로 한계 논의.
