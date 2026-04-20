# Data Dictionary — {{STUDY_NAME}}

분석에 사용되는 모든 변수의 정의서. **분석 코드는 여기 정의되지 않은 변수를 사용해서는 안 된다.**

## 구성

- [outcomes.md](outcomes.md) — 결과변수 (primary / secondary)
- [exposures.md](exposures.md) — 노출 / 처치 / 주요 예측변수
- [covariates.md](covariates.md) — 보정변수 / confounder / 인구사회학적 변수

## 변수 정의 작성 규칙

각 변수는 다음 항목을 모두 채운다:

- **이름** (`snake_case` 또는 프로젝트 컨벤션에 맞게)
- **레이블** (한국어 설명)
- **타입** (numeric / integer / factor / ordered / date / character / logical)
- **단위** (mg/dL, mmHg, kg/m², 일, ...)
- **취득 시점** (baseline / index date / follow-up / end of study)
- **데이터 소스** (EMR table / lab / 설문 / ...)
- **결측 처리 정책** (complete case / multiple imputation / LOCF / ...)
- **유효 범위** (예: 수축기혈압 50-300 mmHg, 그 외는 이상치로 검토)
- **파생 변수면 계산식**

## 변수 명세 표 (요약)

전체 변수 한눈에 보는 표. 상세는 각 파일에 작성.

| 변수명 | 분류 | 타입 | 단위 | 결측처리 | 정의 위치 |
|---|---|---|---|---|---|
| `age` | covariate | numeric | year | complete case | covariates.md |
| `sex` | covariate | factor (M/F) | - | complete case | covariates.md |
| `bmi` | covariate | numeric | kg/m² | MI | covariates.md |
| `nt_probnp` | exposure | numeric | pg/mL | MI (log-transform) | exposures.md |
| `mortality_30d` | outcome (primary) | logical | - | n/a | outcomes.md |
| ... | | | | | |
