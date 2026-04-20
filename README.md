<!-- TEMPLATE-NOTICE-START -->
> ⚠️ **이 저장소는 임상 연구 하네스 템플릿입니다.**
>
> 새 연구를 시작하려면:
> ```bash
> git clone https://github.com/sanghunk20/clinical-research-harness.git my_study
> cd my_study
> ./init.sh "My Study Name"
> ```
> `init.sh`가 placeholder를 치환하고 새 git 히스토리로 초기화한 뒤, 이 안내 박스를 자동으로 제거합니다.
>
> 자세한 사용법: [HOW-TO-USE.md](HOW-TO-USE.md)
<!-- TEMPLATE-NOTICE-END -->

# {{STUDY_NAME}}

> Initialized: {{DATE}}
> Path: `{{PATH}}`

## 한 줄 요약
*(연구 질문을 한 문장으로: 누구를, 무엇을, 어떻게 비교/분석하여, 무엇을 본다)*

예: "심장수술을 받은 성인 환자에서 수술 전 NT-proBNP 수치가 30일 사망률과 연관되는지를 후향적 코호트로 분석한다."

## 연구 단계 체크리스트

- [ ] **Protocol** — `docs/protocol.md` 작성 완료
- [ ] **IRB / Ethics** — `docs/ethics.md` IRB 승인번호 기재
- [ ] **Cohort 정의** — `docs/cohort/inclusion-exclusion.md` 확정
- [ ] **Sample size** — `docs/cohort/sample-size.md` 검정력 분석 완료
- [ ] **Data dictionary** — 모든 변수 정의 완료
- [ ] **SAP 작성** — `docs/analysis-plan/` 모든 섹션 작성
- [ ] **🔒 SAP 봉인** — `docs/analysis-plan/LOCKED.md` 생성 (이 시점부터 분석 시작 가능)
- [ ] **Planned 분석 실행** — `docs/analyses/planned/`
- [ ] **Manuscript draft** — `docs/manuscripts/`

## 주요 산출물 위치

| 산출물 | 위치 |
|---|---|
| 연구 프로토콜 | `docs/protocol.md` |
| 통계 분석 계획 (SAP) | `docs/analysis-plan/` |
| 변수 사전 | `docs/data-dictionary/` |
| 분석 결과 | `docs/analyses/` |
| 표/그림 | `outputs/` |
| 분석 코드 | `code/` |
| 원고 | `docs/manuscripts/` |

## 에이전트 작업 규칙

[AGENTS.md](AGENTS.md) 참조. 핵심: SAP 봉인 후에는 임의 분석 변경 금지, 미정의 변수 사용 금지.
