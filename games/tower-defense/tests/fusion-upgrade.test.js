// 합성한 타워를 업그레이드해도 합성 데미지 배율이 유지되는지 확인한다.
// 실행: node games/tower-defense/tests/fusion-upgrade.test.js (설치할 것 없음)
const assert = require('node:assert');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

// 브라우저용 스크립트를 그대로 읽고, 화면·소리 함수만 빈 것으로 바꾼다
const source = ['config', 'utils', 'fusion', 'tower']
  .map(name => fs.readFileSync(path.join(__dirname, '..', 'js', name + '.js'), 'utf8'))
  .join('\n');
const context = {
  state: { gold: 100000, souls: { dragon: 10, golem: 10 }, codex: [], floatingTexts: [], canvas: { width: 800, height: 600 } },
  createParticle() {},
  updateSoulUI() {},
};
vm.createContext(context);
vm.runInContext(source + '\n;this.api = { CONFIG, FUSION_RECIPES, createTower, upgradeTower, performFusion };', context);
const { CONFIG, FUSION_RECIPES, createTower, upgradeTower, performFusion } = context.api;

let checked = 0;
for (const recipe of FUSION_RECIPES) {
  context.state.souls[recipe.soul] = 1;
  context.state.gold = 100000;
  const template = CONFIG.TOWER_TYPES[recipe.tower];
  const tower = createTower(recipe.tower, 0, 0);
  assert.ok(performFusion(tower, recipe.id), recipe.id + ': fusion failed');
  for (let level = 2; level <= 3; level++) {
    const before = tower.damage;
    assert.ok(upgradeTower(tower), recipe.id + ': upgrade failed');
    assert.strictEqual(tower.damage, Math.floor(template.upgradeDamage(level) * recipe.statMult.damage), recipe.id + ' lv' + level);
    assert.ok(tower.damage > before, recipe.id + ': upgrade lowered damage');
  }
  checked++;
}

// 합성하지 않은 타워는 기본 업그레이드 값 그대로
const plain = createTower('arrow', 0, 0);
assert.ok(upgradeTower(plain));
assert.strictEqual(plain.damage, Math.floor(CONFIG.TOWER_TYPES.arrow.upgradeDamage(2)));

console.log('fusion upgrade: ' + checked + ' recipes + 1 plain tower passed');
