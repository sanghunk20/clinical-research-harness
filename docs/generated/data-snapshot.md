# Data Snapshot — {{STUDY_NAME}}

> 분석에 사용된 데이터셋의 버전을 고정. 자동 갱신 권장.

## 현재 활성 스냅샷

- **스냅샷 ID**: `snapshot_<YYYY-MM-DD>`
- **추출일**: YYYY-MM-DD HH:MM
- **추출자**: 
- **N (전체)**: ___
- **N (분석 대상)**: ___
- **데이터 위치**: `data/processed/snapshot_<YYYY-MM-DD>/`

## 파일별 해시 (SHA256)

| 파일 | 행 수 | SHA256 | 비고 |
|---|---|---|---|
| `data/processed/cohort.csv` | | | |
| `data/processed/labs.csv` | | | |
| `data/processed/outcomes.csv` | | | |

> 해시 갱신: `cd <study root> && find data/processed -type f -name "*.csv" -exec sha256sum {} \;`

## 결측 패턴 요약

| 변수 | 결측 N | 결측 % |
|---|---|---|
| | | |

## 변수 분포 요약 (sanity check)

연속변수:
| 변수 | min | Q1 | median | Q3 | max | mean | SD |
|---|---|---|---|---|---|---|---|
| age | | | | | | | |

범주변수:
| 변수 | 범주 | n | % |
|---|---|---|---|
| sex | M | | |
| sex | F | | |

## 스냅샷 이력

| ID | 일자 | N | 사유 | 코드 commit |
|---|---|---|---|---|
| snapshot_YYYY-MM-DD | | | initial extraction | |

> ⚠️ 분석 시작 후 데이터 재추출이 필요하면 새 스냅샷으로 등록하고 차이 사유 기록.
> 기존 분석 결과는 보존 (`docs/analyses/planned/`의 파일은 어느 스냅샷으로 산출됐는지 명시).
