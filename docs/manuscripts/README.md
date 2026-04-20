# Manuscripts — {{STUDY_NAME}}

원고 draft, response-to-reviewer.

## 권장 구조

```
manuscripts/
├── main/
│   ├── title-page.md
│   ├── abstract.md
│   ├── introduction.md
│   ├── methods.md
│   ├── results.md
│   ├── discussion.md
│   ├── references.bib
│   └── full.md            # 위 섹션 합본
├── figures/               # 원고용 figure (publication quality)
├── supplements/           # supplementary material
└── revisions/
    ├── v1-submission/
    ├── v2-r1-response/
    └── ...
```

## IMRaD 작성 가이드

### Methods
- Study design / setting / participants — `docs/protocol.md` 인용
- Variables — `docs/data-dictionary/`
- Statistical analysis — `docs/analysis-plan/` 요약
- Reporting guideline 명시 — `docs/reporting-guideline.md`

### Results
- 표/그림은 `outputs/`에서 가져옴
- N은 `docs/cohort/flow-diagram.md`와 일치
- 효과 크기 + 95% CI + 정확한 p-value

### Discussion
- 주요 발견 1-2 문장
- 선행 연구와 비교
- 강점 / 한계 (selection bias, information bias, confounding, generalizability)
- 임상적 의미
- 향후 연구 방향

## SAP 일치성 점검

원고 작성 시 다음을 점검:

- [ ] 보고된 분석이 모두 SAP에 있거나 deviations.md에 기록됨
- [ ] Exploratory 분석은 명시적으로 표기됨 ("post-hoc", "exploratory")
- [ ] 다중비교 보정이 SAP대로 적용됨
- [ ] 보고 가이드라인 체크리스트 충족 (`docs/reporting-guideline.md`)

## 투고 시

- Manuscript의 분석 코드 commit hash 기록
- Pre-registration 정보 (있는 경우) Methods에 명시
- COI / Funding 명시
- Data sharing statement (가능한 범위)
