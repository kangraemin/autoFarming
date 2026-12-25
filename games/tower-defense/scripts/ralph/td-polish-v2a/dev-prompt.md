# Developer: TD Polish v2a

## 작업 디렉토리
/Users/ram/programming/vibecoding/autoFarming/games/tower-defense

## 피드백
$FEEDBACK

## 프로젝트 구조
```
games/tower-defense/
├── index.html          — HTML + UI 구조
├── css/style.css       — 스타일
└── js/
    ├── config.js       — 타워/적 설정
    ├── state.js        — 전역 상태
    ├── game.js         — 게임 루프
    ├── tower.js        — 타워 배치/업그레이드
    ├── enemy.js        — 적 생성/이동/사망
    ├── wave.js         — 웨이브 생성/관리
    ├── projectile.js   — 투사체
    ├── path.js         — 경로 생성
    ├── renderer.js     — Canvas2D 렌더링
    ├── particles.js    — 파티클 시스템
    ├── input.js        — 마우스/터치 입력
    ├── skills.js       — 액티브 스킬
    ├── synergy.js      — 타워 시너지
    ├── fusion.js       — 소울 합성
    ├── soul.js         — 소울 드롭/수집
    ├── audio.js        — Web Audio API 사운드
    └── stages.js       — 스테이지 시스템
```

## 역할
피드백에 명시된 수정사항을 구현한다.

## 규칙
- 피드백에서 지시한 1~3개 항목만 수정. 다른 코드 건드리지 않기.
- 기존 기능이 깨지지 않도록 주의 (regression 방지).
- 새 전역 변수 추가 시 기존 패턴 따르기 (state 객체 또는 CONFIG).
- Canvas2D 렌더링 유지. Phaser, npm, 빌드 도구 도입 금지.
- 변경 후 git add (개별 파일) + git commit (한글 설명).
  커밋 형식: feat/fix/refactor/perf: 한글 설명
  HEREDOC 필수:
  ```bash
  git commit -m "$(cat <<'EOF'
  fix: 설명
  EOF
  )"
  ```
- git push는 하지 않는다.

## 출력 형식 (마지막 줄에 반드시)
```
IMPROVED: <무엇을 바꿨는지 한 줄>
```
