# Subgroup Analysis Plan — {{STUDY_NAME}}

> ⚠️ SAP의 일부. 봉인 후 변경 금지.
> 사후(post-hoc) 서브그룹 분석은 `analyses/exploratory/`로 분류하고 논문에서 명시.

## 사전 정의된 서브그룹

각 서브그룹 분석은 다음 정보를 명시:

### Subgroup 1: 연령 (예시)

- **층화 변수**: `age_group` (< 65 vs ≥ 65)
- **사전 가설**: 노인에서 효과가 더 클 것이다
- **검정 방법**: 
  - [ ] 층별 분석 + 효과 추정치 비교
  - [ ] **상호작용항 추가 (권장)**: `outcome ~ exposure × age_group + ...`
- **상호작용 검정 p-value 기준**: 0.05 (또는 다중비교 보정)

### Subgroup 2: 성별

...

### Subgroup 3: ___

...

## 다중비교 보정

총 ___ 개 서브그룹을 검정.

- 보정 방법: ___
- 조정된 유의수준: ___

> ⚠️ Forest plot으로 시각화 권장. 각 서브그룹의 효과 + 95% CI + 상호작용 p-value.

## 해석 시 주의

- 서브그룹 분석은 **검정력이 낮음** → "유의하지 않음"이 "효과 없음"을 의미하지 않음
- "유의한 서브그룹"을 강조해 일반화하지 말 것 (chance finding 가능)
- 사전 정의 vs 사후 정의를 명확히 구분

## 코드 위치

- `code/07_subgroup_analysis.R`
- 결과: `docs/analyses/planned/subgroup_<YYYY-MM-DD>.md`
