# Planned Analyses

SAP에 명시된 분석의 결과를 저장하는 폴더.

## 파일 명명 규칙

```
<analysis-type>_<YYYY-MM-DD>.md
```

예시:
- `primary_2026-04-20.md`
- `secondary_outcome1_2026-04-20.md`
- `sensitivity_complete-case_2026-04-20.md`
- `subgroup_age_2026-04-20.md`

## 각 파일에 포함할 내용

1. **분석 정의**: SAP의 어느 항목인지 (`analysis-plan/primary.md` § __)
2. **데이터셋**: 사용한 데이터 스냅샷 해시 (`generated/data-snapshot.md` 참조)
3. **코드**: 사용한 스크립트 경로 + git commit hash
4. **결과 표/그림**: `outputs/` 경로 링크
5. **주요 수치**: 효과 크기 + 95% CI + p-value
6. **모형 진단**: 가정 점검 결과
7. **해석**: 1-2 단락 요약

## ⚠️ 봉인 후 수정 정책

`docs/analysis-plan/LOCKED.md` 존재 시:
- 이 폴더의 파일을 silent하게 갈아치우지 말 것
- 재실행이 필요하면 새 파일 (`primary_2026-04-25.md`)로 추가하고 차이 사유 기록
- 기존 파일은 보존 (분석 이력 추적용)
