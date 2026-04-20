# How to Use This Template

전통 통계 기반 임상 의학 연구용 디렉토리 하네스. SAP 봉인, data dictionary 강제, 환자 데이터 보호, 재현성을 구조적으로 강제합니다.

---

## 1. 새 연구 시작

```bash
git clone https://github.com/sanghunk20/clinical-research-harness.git my_study
cd my_study
./init.sh "My Study Name"
```

`init.sh`가 하는 일:
1. 모든 `*.md`, `*.md.template` 파일의 `{{STUDY_NAME}}`, `{{DATE}}`, `{{PATH}}` 치환
2. README.md 상단의 template 안내 박스 자동 제거
3. 기존 `.git` 제거 후 새 git 히스토리로 초기화 (`--keep-git` 플래그로 유지 가능)
4. 첫 commit 생성

옵션:
```bash
./init.sh "My Study Name" --keep-git    # 기존 git 히스토리 유지 (template 추적용)
./init.sh                                # study name 없이 → 디렉토리명 사용
```

---

## 2. 디렉토리 구조

```
.
├── AGENTS.md                       # AI 에이전트 행동 규약
├── README.md                       # 연구 한 페이지 요약
├── docs/
│   ├── protocol.md                 # 연구 프로토콜
│   ├── ethics.md                   # IRB / 환자 데이터 거버넌스
│   ├── reporting-guideline.md      # STROBE / CONSORT / TRIPOD 등
│   ├── reproducibility.md          # 환경, seed, lockfile
│   ├── cohort/                     # 코호트 정의, sample size
│   ├── data-dictionary/            # 변수 사전 (분석 전 확정 필수)
│   ├── analysis-plan/              # SAP — 분석 시작 전 봉인
│   ├── analyses/                   # planned / exploratory / deviations
│   ├── references/                 # 참고 문헌
│   ├── manuscripts/                # 원고 draft
│   └── generated/                  # 자동 산출 (table 1, results, data snapshot)
├── code/                           # 분석 스크립트
├── data/                           # gitignored (raw / interim / processed)
└── outputs/                        # 표 / 그림
```

---

## 3. 권장 작업 순서

1. `docs/protocol.md` — 연구 프로토콜 작성
2. `docs/ethics.md` — IRB 승인번호 등록
3. `docs/cohort/inclusion-exclusion.md` — 포함/제외 기준 확정
4. `docs/cohort/sample-size.md` — 검정력 분석
5. `docs/data-dictionary/` — 모든 변수 정의 (outcomes, exposures, covariates)
6. `docs/analysis-plan/` — Primary / Secondary / Sensitivity / Subgroup analysis plan 작성
7. **🔒 SAP 봉인**: `docs/analysis-plan/LOCKED.md.template` → `LOCKED.md`로 이름 변경
   - 봉인 후에는 `analysis-plan/` 변경 시 deviations.md 기록 필수
8. `code/` — 분석 스크립트 작성 (`./code/run_all.sh` 한 번으로 모든 표/그림 재생성)
9. `docs/manuscripts/` — IMRaD 원고 작성

---

## 4. AI 에이전트 협업

이 하네스는 Claude Code 등 AI 에이전트와의 협업을 가정해 설계되었습니다.

[`AGENTS.md`](AGENTS.md)에 다음 규약이 명시되어 있어, 에이전트는 작업 시 자동으로 이를 점검합니다:

- **SAP 봉인 강제**: `LOCKED.md` 존재 시 planned 분석 변경 차단 (위반 의심 시 사용자 확인)
- **Data dictionary 강제**: 미정의 변수 사용 차단
- **환자 데이터 보호**: 식별정보 노출 시 즉시 경고
- **재현성**: random seed 명시, 데이터 스냅샷 해시 검증
- **다중비교 보정**: SAP 명시 방법 강제

> 강제 강도는 **"중간"**: 위반 의심 시 작업 중지 후 사용자 확인. 진행 승인 시 자동으로 `docs/analyses/deviations.md`에 기록.

---

## 5. 템플릿 업데이트 받기

원본 template이 업데이트되면 가져오기:

```bash
# 첫 1회만
git remote add template https://github.com/sanghunk20/clinical-research-harness.git

# 매번
git fetch template
git merge template/main --allow-unrelated-histories
# (충돌은 수동 해결 — 본인이 채운 내용을 우선)
```

> ⚠️ SAP 봉인 후 template merge는 신중. analysis-plan 변경이 들어오면 deviations.md에 기록.

---

## 6. 라이선스 / 기여

- 본 template의 내용은 자유롭게 수정/배포 가능
- 개선 제안: GitHub Issue 또는 PR
