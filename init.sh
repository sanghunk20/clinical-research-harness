#!/usr/bin/env bash
# init.sh — 임상 연구 하네스 template 초기화 스크립트
#
# Usage:
#   ./init.sh "Study Name"
#   ./init.sh "Study Name" --keep-git
#   ./init.sh                       # 디렉토리명을 study name으로 사용
#
# 동작:
#   1. 모든 *.md / *.md.template 파일의 placeholder 치환
#      ({{STUDY_NAME}}, {{DATE}}, {{PATH}})
#   2. README.md의 template 안내 박스 제거
#   3. 기존 .git 제거 후 새 git 히스토리로 초기화 (--keep-git 시 건너뜀)
#   4. 첫 commit 생성

set -euo pipefail

# ---------- 인자 파싱 ----------
STUDY_NAME=""
KEEP_GIT=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --keep-git)
      KEEP_GIT=1
      shift
      ;;
    -h|--help)
      head -n 14 "$0" | tail -n 13 | sed 's|^# ||;s|^#||'
      exit 0
      ;;
    *)
      if [[ -z "$STUDY_NAME" ]]; then
        STUDY_NAME="$1"
      else
        echo "Unknown argument: $1" >&2
        exit 1
      fi
      shift
      ;;
  esac
done

# Study name 기본값: 디렉토리명
if [[ -z "$STUDY_NAME" ]]; then
  STUDY_NAME="$(basename "$(pwd)")"
  echo "ℹ️  Study name not given, using directory name: $STUDY_NAME"
fi

TODAY="$(date +%Y-%m-%d)"
ABS_PATH="$(pwd)"

# ---------- 안전 장치 ----------
if [[ ! -f AGENTS.md || ! -d docs/analysis-plan ]]; then
  echo "❌ This does not look like a clinical-research-harness directory." >&2
  echo "   Expected files: AGENTS.md, docs/analysis-plan/" >&2
  exit 1
fi

# 이미 초기화된 흔적 (placeholder가 모두 치환되어 있음) 감지
if ! grep -rq "{{STUDY_NAME}}" . 2>/dev/null; then
  echo "⚠️  Placeholders already substituted. Re-running may have unintended effects."
  read -r -p "Continue? [y/N] " ans
  [[ "$ans" =~ ^[Yy]$ ]] || exit 0
fi

# ---------- 1. Placeholder 치환 ----------
echo "📝 Substituting placeholders..."
# sed -i: GNU sed (Linux). macOS는 -i ''. 분기 처리.
if [[ "$(uname)" == "Darwin" ]]; then
  SED_INPLACE=(sed -i '')
else
  SED_INPLACE=(sed -i)
fi

# 안전한 sed 구분자: study name에 / 가 있을 수 있어 |를 사용. | 자체가 들어있으면 escape.
SAFE_NAME="$(printf '%s' "$STUDY_NAME" | sed 's/|/\\|/g')"
SAFE_PATH="$(printf '%s' "$ABS_PATH" | sed 's/|/\\|/g')"

find . -type f \( -name "*.md" -o -name "*.md.template" \) -not -path "./.git/*" -exec \
  "${SED_INPLACE[@]}" \
    -e "s|{{STUDY_NAME}}|$SAFE_NAME|g" \
    -e "s|{{DATE}}|$TODAY|g" \
    -e "s|{{PATH}}|$SAFE_PATH|g" \
  {} +

# ---------- 2. README.md template 안내 박스 제거 ----------
echo "🧹 Removing template notice from README.md..."
if [[ -f README.md ]] && grep -q "<!-- TEMPLATE-NOTICE-START -->" README.md; then
  "${SED_INPLACE[@]}" '/<!-- TEMPLATE-NOTICE-START -->/,/<!-- TEMPLATE-NOTICE-END -->/d' README.md
  # 박스 직후의 빈 줄 정리 (선택)
  "${SED_INPLACE[@]}" '/./,$!d' README.md
fi

# ---------- 3. Git 재초기화 ----------
if [[ $KEEP_GIT -eq 1 ]]; then
  echo "🔗 Keeping existing .git history (--keep-git)."
else
  echo "🆕 Re-initializing git history..."
  rm -rf .git
  git init -q
  # 기본 브랜치 main
  git symbolic-ref HEAD refs/heads/main 2>/dev/null || true
  git add -A
  git -c user.name="$(git config --global user.name 2>/dev/null || echo 'Researcher')" \
      -c user.email="$(git config --global user.email 2>/dev/null || echo 'researcher@local')" \
      commit -q -m "Initial commit: ${STUDY_NAME}"
fi

# ---------- 완료 ----------
cat <<EOF

✅ 하네스 초기화 완료: $STUDY_NAME

📌 다음 단계:
  1. docs/protocol.md       — 연구 프로토콜 작성
  2. docs/ethics.md         — IRB 승인번호 등 윤리 정보
  3. docs/cohort/           — 코호트 정의, sample size
  4. docs/data-dictionary/  — 모든 변수 정의
  5. docs/analysis-plan/    — SAP 작성 → LOCKED.md 로 봉인
  6. code/                  — 분석 스크립트
  7. docs/manuscripts/      — 원고

🤖 AI 에이전트 행동 규약: AGENTS.md 참조
📖 자세한 사용법: HOW-TO-USE.md

이 init.sh 파일은 향후 필요 없으면 'rm init.sh && git add -A && git commit -m "remove init.sh"' 로 제거하세요.
EOF
