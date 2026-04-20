# Outcomes — {{STUDY_NAME}}

## Primary Outcome

### `<변수명>` — *(레이블)*

- **타입**: 
- **단위**: 
- **측정 시점**: 
- **데이터 소스**: 
- **운용적 정의**: *(어떻게 0/1 또는 값을 정하는가? ICD 코드, lab 컷오프, 설문 점수 등)*
- **유효 범위**: 
- **결측 처리**: 
- **시간 기준 변수 (time-to-event인 경우)**: 
  - 시작점: 
  - 종료점 (event / censoring 정의): 

```
# 코드 예시 (R)
df$mortality_30d <- with(df, 
  ifelse(!is.na(death_date) & death_date - index_date <= 30, 1, 0))
```

---

## Secondary Outcomes

### `<변수명>` — *(레이블)*

- 타입 / 단위 / 측정 시점 / 운용적 정의 ...

### `<변수명>` — *(레이블)*

...

---

## Composite Outcomes (있는 경우)

복합 결과변수의 구성 요소를 명시하고, 각 구성 요소의 가중치/우선순위 정의.

| 복합변수 | 구성 요소 | 비고 |
|---|---|---|
| MACE | 사망 + 심근경색 + 뇌졸중 + 재입원 | 첫 발생 사건 기준 |

---

## Outcome 측정의 신뢰성

- 측정자 간 일치도 (있는 경우): 
- 맹검 평가 여부: 
- Adjudication committee 사용 여부:
