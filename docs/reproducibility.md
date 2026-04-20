# Reproducibility — {{STUDY_NAME}}

분석을 누구든 동일하게 재현할 수 있도록 환경/시드/데이터 버전을 기록한다.

## 분석 환경

### 언어 및 버전
- [ ] R version: ___
- [ ] Python version: ___
- [ ] Stata version: ___
- [ ] SAS version: ___
- [ ] SPSS version: ___

### OS / 하드웨어
- OS: 
- CPU/RAM: *(계산이 무거운 분석인 경우)*

### 패키지 관리
- [ ] R: `renv` 사용 → `renv.lock` 파일 위치: 
- [ ] Python: `uv` / `poetry` / `pip-tools` 사용 → lockfile 위치: 
- [ ] Stata: `.do` 파일에 패키지 버전 명시
- 환경 파일 위치: `code/environment/`

## Random Seed

| 분석 | Seed 값 | 사용 위치 |
|---|---|---|
| Multiple imputation | | |
| Bootstrap CI | | |
| Cross-validation (예측모델) | | |
| Permutation test | | |
| Train/test split | | |

> 모든 stochastic 분석에는 seed를 명시. R: `set.seed()`, Python: `random.seed() + np.random.seed()`.

## 데이터 스냅샷

분석에 사용된 데이터셋의 버전/해시를 고정한다.

| 데이터셋 | 위치 | SHA256 해시 | 추출일 | N |
|---|---|---|---|---|
| | | | | |

> 자동 갱신: `docs/generated/data-snapshot.md` 참조

## 분석 실행 순서

```
code/
├── 01_data_extraction.R       # raw → interim
├── 02_data_cleaning.R         # interim → processed
├── 03_baseline_table.R        # → outputs/table1.html
├── 04_primary_analysis.R      # SAP primary
├── 05_secondary_analysis.R
├── 06_sensitivity_analysis.R
└── run_all.sh                 # 전체 파이프라인 한 번에 실행
```

`./code/run_all.sh` 한 번으로 raw 데이터에서 모든 표/그림이 재생성되어야 한다.

## 코드 버전 관리

- Git repository: *(URL 또는 path)*
- Manuscript 투고 시 commit hash 기록: ___

## 재현 점검 체크리스트

- [ ] `code/run_all.sh` 가 처음부터 끝까지 에러 없이 실행됨
- [ ] 산출된 표/그림이 manuscript의 값과 일치
- [ ] 모든 random seed가 명시됨
- [ ] 모든 패키지 버전이 lockfile에 고정됨
- [ ] 데이터 스냅샷 해시가 검증됨
