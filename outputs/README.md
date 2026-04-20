# Outputs — {{STUDY_NAME}}

분석 코드로 생성된 표/그림.

## 권장 명명

- `table1_baseline.html`
- `table2_primary.html`
- `table3_secondary.html`
- `table4_sensitivity.html`
- `fig1_flow.png`
- `fig2_km_curve.png`
- `fig3_forest_subgroup.png`
- `fig4_roc.png`

## 파일 형식

- 표: HTML (gtsummary, flextable) 또는 docx
- 그림: PNG (300 dpi 이상) + PDF (vector)
- 원고용 그림은 별도 `manuscripts/figures/`에 정리해도 됨

## 재현성

이 폴더의 모든 파일은 `code/run_all.sh` 로 재생성 가능해야 함. 직접 편집 금지.
