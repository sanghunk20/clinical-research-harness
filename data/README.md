# Data Directory — {{STUDY_NAME}}

> ⚠️ **이 디렉토리의 모든 데이터 파일은 git에 커밋되지 않습니다** (`.gitignore` 참조).
> 환자 데이터는 외부 저장소/클라우드에 업로드 금지.

## 구조

```
data/
├── raw/         # 원본 데이터 (병원 EMR 추출, 절대 수정 금지)
├── interim/     # 중간 처리 데이터 (raw → 일부 가공)
└── processed/   # 분석에 사용할 최종 데이터셋
```

## 권장 워크플로

1. `raw/` 에 원본 데이터를 read-only로 보관
2. `code/01_data_extraction.R` 으로 raw → interim 추출
3. `code/02_data_cleaning.R` 으로 interim → processed 정제
4. `processed/` 의 데이터셋에 대해 SHA256 해시 계산 → `docs/generated/data-snapshot.md`에 기록

## 비식별화 확인

`processed/` 데이터셋에 식별정보가 없는지 확인:
- 이름 / 차트번호 / 주민번호 → study ID로 대체
- 생년월일 → 연령
- 주소 → 시/도

`docs/ethics.md` 의 비식별화 체크리스트 참조.
