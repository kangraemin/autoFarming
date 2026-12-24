# AutoFarming

A small experiment: let an AI coding agent work through a checklist, run after run, and see what kind of game comes out. The first result is **Soul Tower Defense**, a browser game where you collect the souls of defeated enemies and fuse them into your towers.

> **한국어 요약**
> AI 코딩 도구를 반복 실행해 체크리스트를 채워 가게 하는 실험이에요. 첫 결과물은 쓰러뜨린 적의 영혼을 타워에 합성하는 디펜스 게임이에요.
> 설치 없이 `games/tower-defense/index.html`을 열면 바로 할 수 있고, 아직 만드는 중이에요(체크리스트 24개 중 13개 완료 표시).

## Play it

There is nothing to install and no build step. Clone the repo and open the HTML file in a browser:

```bash
git clone https://github.com/kangraemin/autoFarming.git
cd autoFarming
open games/tower-defense/index.html    # macOS; elsewhere, open the file in a browser
```

The in-game text is mostly Korean.

## Soul Tower Defense

Place towers along a path, stop the enemies before they reach the end, and click the souls they leave behind. A soul stays on the map for 14 seconds. Once you have one, click a tower and its popup lists the fusions you can make.

There are 10 fusions, and each one changes how the tower behaves:

| Soul | + Tower | = Result | What changes |
|---|---|---|---|
| Goblin | Arrow | Poison Arrow | poison damage over time, faster fire |
| Goblin | Ice | Cursed Frost | poison on top of the slow |
| Wolf | Arrow | Swift Arrow | double fire rate, longer range |
| Wolf | Lightning | Chain Storm | lightning jumps to more enemies |
| Golem | Arrow | Stone Shot | double damage, arrows pierce |
| Golem | Cannon | Siege Cannon | wider blast, 1.5 s stun |
| Dragon | Arrow | Dragon Fang | burning damage, arrows pierce |
| Dragon | Cannon | Dragon Cannon | triple damage, very wide blast |
| Dragon | Ice | Absolute Zero | freezes everything in range every 8 s |
| Dragon | Lightning | Judgment | strikes every enemy on the map every 10 s |

Goblin, wolf and golem souls drop 40%, 50% and 60% of the time. The dragon boss always drops one, and it only appears every fifth wave, so where you spend that soul matters.

Around that core:

- **Synergies.** Two different tower types within 2.5 tiles of each other boost one another. All six possible pairs have their own effect; Arrow next to Ice, for example, makes arrows slow their target.
- **Three skills on cooldown.** An airstrike you aim, a freeze that slows every enemy by 85% for 4 seconds, and a heal that restores 3 lives.
- **Five stages.** They run from 5 to 12 waves. You earn up to three stars for the lives you have left, and one star unlocks the next stage.
- **Risk for gold.** The game shows what the next wave contains. Starting it early pays 3 gold for every second left on the countdown.

## How the AI loop works

```mermaid
flowchart LR
  A[prd.json<br/>checklist] --> B[ralph.sh]
  B -->|claude -p| C[Agent builds<br/>open items]
  C --> D[Marks it passed,<br/>commits and pushes]
  C --> E[AGENTS.md<br/>notes for the next run]
  D --> A
  E --> C
```

[`ralph.sh`](games/tower-defense/ralph.sh) is about 50 lines of Bash, in the style of the [Ralph loop](https://github.com/snarktank/ralph). It counts the checklist items that have not passed, starts Claude Code with the instructions in [`PROMPT.md`](games/tower-defense/PROMPT.md), and repeats until everything passes or it hits the iteration limit.

Every run starts without memory of the last one, so the instructions tell the agent to read [`AGENTS.md`](games/tower-defense/AGENTS.md) first and add what it learned at the end. That file holds the notes from seven iterations on 30 and 31 March 2026, which completed 13 items between them, and it is the best place to see what the agent actually did.

One weakness to know about: the agent marks its own items as passed. The script does not check the work independently.

## Details worth a look

- **Sound without sound files.** Every shot, hit and explosion is generated in the browser from oscillators and noise. See [`audio.js`](games/tower-defense/js/audio.js).
- **Fast-forward that stays readable.** Enemies, towers and projectiles follow the game speed, while particles, soul timers, skill cooldowns and the countdown run in real time. Playing faster therefore gives you less game time to grab each soul. See [`game.js`](games/tower-defense/js/game.js).
- **The wave preview cannot lie.** The preview and the real wave are built by the same function, so what you see is what arrives. See [`wave.js`](games/tower-defense/js/wave.js).
- **Scenery that never shuffles.** Map decorations come from a random generator with a fixed seed, so they are the same each time for the same layout. See [`renderer.js`](games/tower-defense/js/renderer.js).

## Run the loop yourself

You need Bash, Python 3 and the Claude Code CLI.

```bash
cd games/tower-defense
./ralph.sh 5      # at most 5 iterations; the default is 20
```

Before you start:

- The agent may edit files and run shell commands, and the prompt tells it to **commit and push after every item**. Use your own fork.
- `PROMPT.md` contains the original author's working directory. Change it to yours.

## Project layout

```
games/
├── tower-defense/           the playable game: plain HTML, CSS and JavaScript on Canvas 2D
│   ├── index.html
│   ├── js/                  one file per system (soul, fusion, synergy, wave, stages, audio, ...)
│   ├── ralph.sh, PROMPT.md  the loop and its instructions
│   ├── prd.json             checklist used by the loop (24 items)
│   ├── prd-v2.json          checklist for the Phaser version (46 items, none marked done)
│   └── AGENTS.md            the agent's notes
└── tower-defense-phaser/    unfinished port to Phaser 3 and Vite
```

## Status and known gaps

- **In progress.** 13 of the 24 checklist items are marked as passed. Background music, a main menu, a tutorial and mobile work are among the open ones.
- **Upgrading a fused tower loses its damage bonus.** `upgradeTower()` in [`tower.js`](games/tower-defense/js/tower.js) resets damage to the plain tower's value. Until that is fixed, upgrade first and fuse afterwards.
- **Only stage stars are saved.** The fusion codex starts empty again when you reload the page.
- **The Phaser port will not look right from a clone.** It loads image sprites that are excluded from the repo, and it does not have souls, fusion, synergies or skills yet.
- **There are no automated tests.**
