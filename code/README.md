# Analysis Code — {{STUDY_NAME}}

> 모든 분석 코드는 여기에 작성. `./run_all.sh` 한 번으로 raw 데이터에서 모든 표/그림이 재생성되어야 함.

## 권장 구조

```
code/
├── 01_data_extraction.R       # raw → interim
├── 02_data_cleaning.R         # interim → processed (변수 정제, 결측 표시)
├── 03_baseline_table.R        # Table 1
├── 04_primary_analysis.R      # SAP primary
├── 05_secondary_analysis.R    # SAP secondary
├── 06_sensitivity_analysis.R  # SAP sensitivity
├── 07_subgroup_analysis.R     # SAP subgroup
├── 08_exploratory.R           # SAP 외 (post-hoc)
├── utils/                     # 공통 함수
│   ├── data_io.R
│   └── reporting.R
├── environment/               # renv.lock / requirements.txt
└── run_all.sh                 # 전체 파이프라인
```

## 각 스크립트 작성 규칙

스크립트 상단에 다음을 항상 포함:

```r
# ================================================================
# 04_primary_analysis.R
# Purpose: SAP primary analysis (analysis-plan/primary.md § 2)
# Input:   data/processed/cohort.csv (snapshot YYYY-MM-DD, sha256 ___)
# Output:  outputs/table_primary.html
#          docs/analyses/planned/primary_YYYY-MM-DD.md
# Author:  ___
# ================================================================

set.seed(20260420)  # 재현성 — docs/reproducibility.md에 동일 값 등록
```

## 패키지 / 환경

- R: `renv` 사용. 새 패키지 추가 시 `renv::snapshot()` 후 `renv.lock` 커밋.
- Python: `uv` 또는 `poetry` 사용. lockfile 커밋.

## 검증

분석 코드가 다음을 만족하는지 commit 전 확인:

- [ ] `set.seed()` 명시
- [ ] 사용 변수가 모두 `docs/data-dictionary/`에 정의됨
- [ ] 환자 식별정보가 코드/주석/로그에 노출되지 않음
- [ ] 데이터 경로가 절대경로 hardcode 되지 않음 (configurable)
- [ ] 산출 표/그림이 `outputs/`에 저장됨
