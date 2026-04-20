# Secondary Analysis Plan — {{STUDY_NAME}}

> ⚠️ SAP의 일부. 봉인 후 변경 금지.

## 부 결과변수별 분석

각 secondary outcome에 대해 통계 모델을 명시.

### Secondary Outcome 1: `<변수명>`

- **모델**: 
- **보정변수**: (primary와 동일 / 다름 — 다른 경우 명시)
- **효과 크기 보고**: 
- **다중비교 보정**: *(여러 secondary outcome이 있는 경우)*

### Secondary Outcome 2: `<변수명>`

...

---

## 다중비교 보정 (Multiple Testing)

총 ___ 개의 secondary 가설을 검정한다.

- [ ] **보정 안 함** (사유: 모두 사전 명시 + 별개 가설로 해석)
- [ ] **Bonferroni** (보수적, 가설 수 적을 때)
- [ ] **Holm-Bonferroni** (Bonferroni보다 강력)
- [ ] **Benjamini-Hochberg (FDR)** (가설 수 많을 때 권장, FDR 0.05)
- [ ] **Hierarchical testing** (primary 유의 시에만 secondary 검정)

조정된 유의수준 / FDR 임계값: ___

---

## 코드 위치

- 스크립트: `code/05_secondary_analysis.R`
- 결과: `docs/analyses/planned/secondary_<YYYY-MM-DD>.md`
