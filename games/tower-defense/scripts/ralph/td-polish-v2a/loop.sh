#!/usr/bin/env bash
# ralph-loop: TD Polish v2a
# autoplan 리뷰 기반 — 버그 수정 + 성능 최적화 + UI 개선 + 비주얼 폴리싱

set -e

GAME_DIR="$(cd "$(dirname "$0")/../../.." && pwd)"
SCRIPTS_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_DIR="$SCRIPTS_DIR/logs"
MAX_ITER="${MAX_ITER:-10}"
CLAUDE_OPTS="--allowedTools Edit,Read,Grep,Glob,Bash,Write --output-format text --dangerously-skip-permissions"

mkdir -p "$LOG_DIR"

echo ""
echo "🔁 Ralph Loop: TD Polish v2a"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "PASS 조건: 18개 체크리스트 항목 모두 완료"
echo "최대 반복: $MAX_ITER"
echo "게임 디렉토리: $GAME_DIR"
echo ""

FEEDBACK="첫 번째 실행. conditions.md를 읽고 우선순위 순서로 미완료 항목을 찾아라."
ITER=0

while [ $ITER -lt $MAX_ITER ]; do
  ITER=$((ITER + 1))
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo "🔁 Iteration $ITER / $MAX_ITER"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

  # ─── Step 1: Pre (사전처리) ───────────────────
  echo "🔍 Pre-processing..."
  PRE_LOG="$LOG_DIR/pre-iter-${ITER}.log"
  cd /tmp
  claude -p "$(cat "$SCRIPTS_DIR/pre-prompt.md")

현재 피드백: $FEEDBACK" \
    $CLAUDE_OPTS < /dev/null > "$PRE_LOG" 2>&1 || true
  cd "$GAME_DIR"

  # Pre 결과에서 FEEDBACK 추출
  NEW_FEEDBACK=$(grep "^FEEDBACK:" "$PRE_LOG" | tail -1 | sed 's/^FEEDBACK: //')
  [ -n "$NEW_FEEDBACK" ] && FEEDBACK="$NEW_FEEDBACK"
  echo "📋 피드백: $FEEDBACK"

  # ─── Step 2: Dev (개발) ────────────────────────
  echo ""
  echo "🛠️  Dev..."
  DEV_LOG="$LOG_DIR/dev-iter-${ITER}.log"
  DEV_PROMPT=$(sed "s|\$FEEDBACK|$FEEDBACK|g" "$SCRIPTS_DIR/dev-prompt.md")
  cd "$GAME_DIR"
  claude -p "$DEV_PROMPT" \
    $CLAUDE_OPTS < /dev/null > "$DEV_LOG" 2>&1 || true
  tail -3 "$DEV_LOG"

  # ─── Step 3: Post (후처리 + 판정) ─────────────
  echo ""
  echo "🧪 Post / Judging..."
  POST_LOG="$LOG_DIR/post-iter-${ITER}.log"
  cd /tmp
  claude -p "$(cat "$SCRIPTS_DIR/post-prompt.md")" \
    $CLAUDE_OPTS < /dev/null > "$POST_LOG" 2>&1 || true
  cd "$GAME_DIR"

  RESULT=$(cat "$POST_LOG")
  echo ""
  echo "--- 판정 ---"
  echo "$RESULT" | tail -10
  echo "-------------"

  # PASS 체크
  if echo "$RESULT" | grep -q "^PASS:"; then
    PASS_REASON=$(echo "$RESULT" | grep "^PASS:" | head -1)
    echo ""
    echo "✅ $PASS_REASON"
    echo "총 $ITER 회 만에 완료"

    # 완료 후 git push
    cd "$GAME_DIR"
    git push origin main 2>/dev/null || echo "⚠️ push 실패 — 수동으로 push 필요"

    exit 0
  fi

  # FAIL 피드백 갱신
  FAIL_MSG=$(echo "$RESULT" | grep "^FAIL:" | head -1 | sed 's/^FAIL: //')
  [ -n "$FAIL_MSG" ] && FEEDBACK="$FAIL_MSG"

  echo ""
  echo "🔄 계속... 피드백: $FEEDBACK"
  echo ""
done

echo "⚠️  최대 반복 ${MAX_ITER}회 도달. 수동 확인 필요."
echo "마지막 피드백: $FEEDBACK"
exit 1
