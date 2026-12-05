// Takes the UI screenshots used in the submission documents (light and dark theme).
//   node chup_anh.cjs <out_dir> <light|dark> [base_url]
// Needs the demo database (scripts/release/seed_demo_accounts.py) and the demo password in env DEMO_PW.
const { chromium } = require('playwright');
const fs = require('fs');
const OUT = process.argv[2] || 'shots';
const THEME = process.argv[3] || 'light';
const BASE = process.argv[4] || 'http://127.0.0.1:5173';
const PW = process.env.DEMO_PW;
const LEARNER = 'learner.demo@harmonymentor.dev', NEWBIE = 'learner.new@harmonymentor.dev', ADMIN = 'admin.demo@harmonymentor.dev';
fs.mkdirSync(OUT, { recursive: true });

async function ctx(b, mobile) {
  const c = await b.newContext({ viewport: mobile ? { width: 390, height: 844 } : { width: 1440, height: 900 }, deviceScaleFactor: 1.5 });
  await c.addInitScript((t) => { try { localStorage.setItem('hm-theme', t); } catch (e) {} }, THEME);
  return c;
}
async function login(p, email) {
  await p.goto(BASE + '/dang-nhap', { waitUntil: 'networkidle' });
  await p.getByLabel('Email').fill(email); await p.getByLabel('Mật khẩu').fill(PW);
  await p.getByRole('button', { name: 'Đăng nhập' }).last().click();
  await p.waitForURL(/\/(app|admin)/, { timeout: 20000 }); await p.waitForTimeout(1200);
}
async function shot(p, name, full = false) { await p.waitForTimeout(900); await p.screenshot({ path: `${OUT}/${name}_${THEME}.png`, fullPage: full }); console.log('shot', name); }
async function step(name, fn) { try { await fn(); } catch (e) { console.log('SKIP', name, String(e.message).split('\n')[0]); } }
async function go(p, path, name, full) { await p.goto(BASE + path, { waitUntil: 'networkidle' }).catch(() => {}); await p.waitForTimeout(1200); await shot(p, name, full); }

(async () => {
  const b = await chromium.launch();
  // public pages
  let c = await ctx(b), p = await c.newPage();
  await go(p, '/', '01_home', true);
  await go(p, '/dang-nhap', '02_login');
  await go(p, '/dang-ky', '03_register');
  await go(p, '/quen-mat-khau', '04_forgot_password');
  await c.close();
  // new learner: placement test
  c = await ctx(b); p = await c.newPage(); await login(p, NEWBIE);
  await go(p, '/app/kiem-tra-dau-vao', '05_placement');
  await c.close();
  // learner with progress
  c = await ctx(b); p = await c.newPage(); await login(p, LEARNER);
  await shot(p, '06_dashboard');
  await go(p, '/app/hoc', '07_learn_list');
  await go(p, '/app/hoc?bai=L01', '08_lesson_stepper');
  for (let i = 0; i < 12; i++) { await p.getByRole('button', { name: 'Bước tiếp →' }).click().catch(() => {}); await p.waitForTimeout(200); }
  await shot(p, '09_lesson_piano_notation');
  await step('08b feedback', async () => {
    await go(p, '/app/hoc?bai=L01', '08b_x'); await p.getByRole('button', { name: 'Xem cả bài' }).click(); await p.waitForTimeout(1200);
    const card = p.locator('div.grid.gap-2').filter({ has: p.locator('b', { hasText: 'Dựng hợp âm D minor' }) }).last();
    await card.scrollIntoViewIfNeeded(); await card.locator('input').fill('D F# A');
    await card.getByRole('button', { name: /^Kiểm tra/ }).click(); await p.waitForTimeout(1200); await shot(p, '09b_wrong_answer_feedback');
    await card.locator('input').fill('D F A'); await card.getByRole('button', { name: /^Kiểm tra/ }).click(); await p.waitForTimeout(1200); await shot(p, '09c_correct_answer');
  });
  await go(p, '/app/luyen-tap', '10_practice');
  await go(p, '/app/quiz', '11_quiz');
  await go(p, '/app/tien-do', '12_progress', true);
  await go(p, '/app/composition', '13_harmony_lab', true);
  await step('ai tutor', async () => {
    await go(p, '/app/hoc?bai=L02', '15_x');
    await p.getByRole('button', { name: /AI Tutor|Hỏi AI|Trợ lý/i }).last().click(); await p.waitForTimeout(1200);
    await p.getByLabel('Câu hỏi cho AI Tutor').fill('Hợp âm Cmaj7 gồm những nốt nào?');
    await p.keyboard.press('Enter'); await p.waitForTimeout(6000); await shot(p, '15_ai_tutor');
  });
  await go(p, '/app/ho-so', '14_profile');
  await c.close();
  // admin
  c = await ctx(b); p = await c.newPage(); await login(p, ADMIN);
  await go(p, '/admin', '20_admin_home', true);
  for (const [tab, name] of [['Bài học', '21_admin_lessons'], ['AI soạn bài', '22_admin_ai_drafting'], ['Người dùng', '23_admin_users']]) {
    await step(name, async () => { await p.getByRole('button', { name: tab, exact: true }).click(); await p.waitForTimeout(1500); await shot(p, name, true); });
  }
  await c.close();
  // mobile
  c = await ctx(b, true); p = await c.newPage(); await login(p, LEARNER);
  await go(p, '/app/hoc', '30_mobile_learn');
  await c.close();
  await b.close();
})().catch((e) => { console.error(e); process.exit(1); });
