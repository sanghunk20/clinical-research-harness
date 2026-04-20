# AGENTS.md — {{STUDY_NAME}}

이 문서는 Claude(에이전트)가 이 임상 연구 폴더에서 작업할 때 따라야 할 행동 규약입니다.

> 강제 강도: **중간** — 위반 의심 시 작업을 일시 중지하고 사용자에게 확인을 구합니다. 사용자가 진행을 승인하면 자동으로 `docs/analyses/deviations.md`에 기록합니다.

---

## 1. SAP 봉인(Lock) 규칙

`docs/analysis-plan/LOCKED.md` 파일이 존재하면 Statistical Analysis Plan(SAP)이 봉인된 상태입니다.

**봉인 후 금지 사항:**
- `docs/analysis-plan/primary.md`, `secondary.md`, `sensitivity.md`, `subgroup.md` 의 분석 정의 변경
- `docs/analyses/planned/` 안의 분석 결과를 silent하게 재실행하여 결과만 갈아치우는 행위
- SAP에 명시되지 않은 분석을 `docs/analyses/planned/`에 추가

**봉인 후 허용 사항:**
- 새 탐색적 분석은 `docs/analyses/exploratory/`에 추가 (논문에서 "post-hoc / exploratory"로 명시 필요)
- SAP에서 벗어난 분석을 정당한 사유로 추가/변경할 때는 사용자 확인 후 `docs/analyses/deviations.md`에 기록

**에이전트 행동:**
- 봉인된 SAP 항목을 변경하려는 사용자 요청을 받으면 다음을 묻는다:
  > "이 변경은 SAP 봉인 후 변경입니다. (1) `deviations.md`에 기록하고 진행 (2) `exploratory/`로 분류하여 진행 (3) 취소 — 어느 쪽인가요?"

## 2. Data Dictionary 규칙

`docs/data-dictionary/`에 정의되지 않은 변수를 분석 코드에서 사용 금지.

**에이전트 행동:**
- 분석 코드를 작성/수정할 때, 사용된 모든 변수가 `outcomes.md`, `exposures.md`, `covariates.md` 중 한 곳에 정의되어 있는지 확인
- 미정의 변수 발견 시: "변수 `xxx`가 data dictionary에 없습니다. (1) dictionary에 추가 후 진행 (2) 다른 변수 사용 (3) 취소 — 어느 쪽인가요?"

## 3. 환자 데이터 보호

- `data/raw/` 및 `data/interim/` 안의 파일은 절대 git에 커밋되지 않아야 함 (`.gitignore` 확인)
- 환자 식별 정보(이름, 차트번호, 생년월일, 주소, 연락처)가 코드/문서/로그에 남으면 즉시 사용자에게 경고
- `docs/`, `code/`, `outputs/` 안의 파일에 식별정보가 들어가지 않았는지 새 파일 작성 시마다 확인

## 4. Reporting Guideline 준수

`docs/reporting-guideline.md`에 명시된 가이드라인(STROBE/CONSORT/STARD/TRIPOD 등)의 체크리스트 항목을 manuscript 작성 시 누락하지 않는다.

## 5. 재현성

- 분석 코드를 작성/수정할 때 random seed 설정을 항상 명시 (R: `set.seed()`, Python: `random.seed()` + `numpy.random.seed()`)
- 데이터 스냅샷 해시를 `docs/generated/data-snapshot.md`에 기록되어 있는지 확인하고, 분석에 사용된 데이터셋이 그 해시와 일치하는지 검증

## 6. 통계적 다중비교

여러 가설/서브그룹/엔드포인트를 검정할 때는 `docs/analysis-plan/subgroup.md` 또는 `secondary.md`에 명시된 다중비교 보정 방법(Bonferroni, BH-FDR, Holm 등)을 반드시 적용. 보정 없이 p-value를 보고하지 않는다.

## 7. 결측치/이상치 처리

- 결측치 처리 방법(Complete case, Multiple imputation, LOCF 등)은 SAP에 명시된 대로만 수행
- 이상치 정의/제외 기준도 SAP의 `sensitivity.md` 기준 따름
- Ad-hoc한 결측/이상치 처리 발견 시 작업 중지 후 사용자에게 확인

---

## 작업 시작 전 체크리스트

새 작업을 받으면 다음을 먼저 확인:

1. SAP 봉인 상태? (`ls docs/analysis-plan/LOCKED.md`)
2. 작업이 SAP 범위 안인지? (planned 분석 vs exploratory 분석)
3. 사용 변수가 data dictionary에 정의되어 있는지?
4. 환자 식별정보 노출 위험은 없는지?

이 4가지를 확인한 뒤 작업 시작.
