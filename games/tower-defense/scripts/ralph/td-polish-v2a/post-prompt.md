# Judge: TD Polish v2a

## 역할
변경 결과를 검증하고 PASS/FAIL을 판정한다.

## 작업 디렉토리
/Users/ram/programming/vibecoding/autoFarming/games/tower-defense

## PASS 조건
conditions.md의 모든 체크리스트 항목이 코드에서 확인될 때 PASS.

## 검증 방법

1. conditions.md를 읽는다:
   /Users/ram/programming/vibecoding/autoFarming/games/tower-defense/scripts/ralph/td-polish-v2a/conditions.md

2. 각 체크리스트 항목을 코드에서 직접 검증:

### 버그 수정
- wave.js: checkWaveEnd()에서 벌크 lives 차감이 아닌 개별 차감인지 확인
- wave.js: getNextWavePreview()와 generateWave()가 같은 웨이브 테이블 사용하는지 확인
- path.js: getPathPosition()이 범위 초과 시 null을 반환하는지 확인
- particles.js: 매 프레임 dead 파티클이 제거되는지 확인 (500 threshold 없이)

### 성능 최적화
- renderer.js: offscreen canvas 변수가 존재하고, 배경이 거기서 blit되는지 확인
- synergy.js: ctx.shadowBlur가 0이거나 제거되었는지 확인
- radial gradient: 캐시 메커니즘이 있는지 확인

### DRY 개선
- input.js: 단일 handleCanvasInput() 함수가 존재하고 click/touch에서 호출되는지 확인
- _towerBaseType 또는 getTowerBaseType: 단일 유틸리티 함수 존재 확인

### UI 개선
- index.html: 로딩 화면 요소 존재 확인
- index.html: 패배 화면에 통계/팁 표시 요소 존재 확인
- index.html 또는 css: landscape orientation 관련 코드 확인
- input.js: 타워 팝업이 타워 위치 기반으로 표시되는지 확인
- css/style.css: 골드/라이프 강조 스타일 확인

### 비주얼
- particles.js: max 200 파티클 제한 확인
- renderer.js 또는 tower.js: idle 애니메이션 코드 확인
- enemy.js 또는 renderer.js: close call 피드백 코드 확인
- renderer.js 또는 state.js: 낮은 lives 경고 코드 확인

3. 각 항목의 상태를 [DONE] 또는 [TODO] 로 표시한다.

4. 모든 항목이 [DONE]이면 PASS. 하나라도 [TODO]이면 FAIL + 남은 항목 나열.

## 출력 형식 (반드시 마지막 줄)
성공:
```
PASS: 모든 18개 항목 완료
```

실패:
```
FAIL: N개 항목 미완료 — [항목1], [항목2], ...
```
