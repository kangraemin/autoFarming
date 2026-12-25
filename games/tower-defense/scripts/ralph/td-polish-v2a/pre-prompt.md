# Pre-Processor: TD Polish v2a

## 역할
현재 코드 상태를 분석하고 Dev 에이전트에게 전달할 구체적 수정 지시를 생성한다.

## 작업 디렉토리
/Users/ram/programming/vibecoding/autoFarming/games/tower-defense

## 실행할 것

1. conditions.md 체크리스트를 읽는다:
   /Users/ram/programming/vibecoding/autoFarming/games/tower-defense/scripts/ralph/td-polish-v2a/conditions.md

2. 각 미완료 항목에 대해 해당 JS 파일을 읽고 현재 상태를 확인한다:
   - wave.js: checkWaveEnd() 함수에서 lives 차감 방식 확인
   - wave.js: getNextWavePreview()와 generateWave() 로직 비교
   - path.js: getPathPosition() 범위 처리 확인
   - particles.js: GC 로직 확인
   - renderer.js: 배경 렌더링 방식 확인
   - synergy.js: shadowBlur 사용 확인
   - input.js: click/touch 핸들러 중복 확인
   - index.html: 로딩 화면, 패배 화면, orientation 관련 확인
   - css/style.css: 관련 스타일 확인

3. 우선순위별로 미완료 항목 중 다음에 수정할 1~3개를 선택한다.
   우선순위: 버그 > 성능 > DRY > UI > 비주얼

4. 선택한 항목에 대해 구체적 수정 지시를 작성한다.
   - 어떤 파일의 어떤 함수를 어떻게 바꿔야 하는지
   - 변경 시 주의할 점 (regression 방지)

## 출력 형식 (마지막 줄에 반드시)
```
FEEDBACK: <구체적 수정 지시 1~3개, 파일명과 함수명 포함>
```
