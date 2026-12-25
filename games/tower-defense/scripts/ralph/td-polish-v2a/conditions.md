# Ralph Loop Conditions: TD Polish v2a

생성일: 2026-03-31

## 목표
autoplan 리뷰 결과 기반으로 Soul Tower Defense 게임의 버그 수정, 성능 최적화, UI 개선, 비주얼 폴리싱을 수행한다.
바닐라 JS + Canvas2D 유지. Phaser 재작성 금지.

## PASS 조건
아래 체크리스트 항목이 모두 완료되면 PASS:

### 버그 수정 (필수)
- [ ] wave.js: checkWaveEnd()에서 적이 출구에 도달할 때 개별적으로 lives 차감 (벌크 차감 금지)
- [ ] wave.js: getNextWavePreview()와 generateWave()가 동일한 웨이브 구성 사용
- [ ] path.js: getPathPosition() 범위 초과 시 null 반환 (clamping 제거)
- [ ] particles.js: 파티클 GC 매 프레임 dead 파티클 정리 (500 threshold 제거)

### 성능 최적화 (필수)
- [ ] renderer.js: 배경(그라데이션+그리드+경로+장식)을 offscreen canvas에 프리렌더. resize 시만 재생성
- [ ] synergy.js: ctx.shadowBlur 제거 또는 대체 (모바일 성능 킬러)
- [ ] soul.js/renderer.js: 매 프레임 radial gradient 생성 → 캐시 또는 대체

### DRY 개선 (필수)
- [ ] input.js: click/touch 핸들러 통합 → handleCanvasInput(x, y)
- [ ] _towerBaseType() 유틸리티 함수로 추출 (4군데 중복 제거)

### UI 개선 (필수)
- [ ] 로딩 화면 추가 (CSS 스피너 + "Loading..." 텍스트)
- [ ] 패배 화면에 피드백 추가 (도달 웨이브, 총 데미지, 가장 효과적인 타워, 팁)
- [ ] 모바일 landscape orientation lock (meta tag + rotate prompt)
- [ ] 타워 상세 팝업을 타워 근처에 앵커링 (중앙 모달 → 60px 오프셋)
- [ ] 골드/라이프 표시 시각적 강조 (다른 스탯보다 크게)

### 비주얼 (필수)
- [ ] 파티클/주스 스케일링: 후반 웨이브에서 파티클 수 감소, max 200 파티클 제한
- [ ] 타워 idle 애니메이션 (미세한 scale bob, 2% 크기 변동)
- [ ] "close call" 피드백 (출구 근처에서 적 처치 시 빨간 플래시)
- [ ] Lives < 5일 때 빨간 펄스 경고

## FAIL 조건
- 위 체크리스트 중 하나라도 미완료
- 기존 동작 기능이 깨짐 (regression)
- 게임이 로드되지 않거나 에러 발생

## 최대 반복
10

## 환경
- 작업 디렉토리: /Users/ram/programming/vibecoding/autoFarming/games/tower-defense
- 로컬 서버: 없음 (정적 HTML 파일)
- 필요한 도구: 없음 (순수 JS 편집)

## 단계별 역할

### Pre (사전처리)
conditions.md 체크리스트를 읽고 현재 코드와 대조해서 아직 미완료인 항목을 찾는다.
각 미완료 항목의 현재 코드 상태를 분석하고, Dev에게 구체적 수정 지시를 내린다.
우선순위: 버그 > 성능 > DRY > UI > 비주얼

### Dev (개발)
Pre의 피드백을 받아 1~3개 항목을 수정한다.
과도한 변경 금지. 변경 후 git add + git commit.

### Post (후처리 + 판정)
conditions.md 체크리스트의 모든 항목을 코드에서 검증.
완료 항목은 체크, 미완료는 FAIL 사유로 출력.

## 비고
- autoplan 리뷰 파일: ~/.gstack/projects/kangraemin-autoFarming/main-autoplan-review-20260331.md
- 기존 PRD v1 (prd.json)과 PRD v2 (prd-v2.json)는 참고용. 이 루프에서 PRD 파일은 수정하지 않음.
- 모든 변경은 games/tower-defense/ 디렉토리 내에서만.
