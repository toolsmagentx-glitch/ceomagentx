#!/usr/bin/env node
// Đo từng màn của bản bấm thử ERP, để AI nào cũng có cùng bằng chứng khi audit.
//
//   node cong-cu/erp-do-man.js erp/ban-bam-thu/index.html erp/do-man
//
// Cần Node 18+ và gói playwright có trình duyệt Chromium (npm i playwright && npx playwright install chromium).
// Ghi ra thư mục đích:
//   do-man.json   một dòng một màn: số đo máy, không có nhận định
//   do-man.md     cùng số đó dạng bảng để người và AI đọc
//   chu/<mã>.txt  chữ hiện trên màn đầu của từng màn, ở khổ 1440 × 1000, để soát câu chữ
//   anh/<khu>-<số>.jpg  ảnh thu nhỏ từng màn, 9 màn một tấm, để nhìn toàn cảnh
// Chạy lại trên cùng bản bấm thử thì ra cùng số. Bản bấm thử đổi thì chạy lại rồi đưa kết quả mới lên Git.
'use strict';
const fs = require('fs'), path = require('path');
const { chromium } = require('playwright');

const [, , vao, ra] = process.argv;
if (!vao || !ra) { console.error('Cách chạy: node cong-cu/erp-do-man.js <bản bấm thử .html> <thư mục ra>'); process.exit(1); }
const url = 'file://' + path.resolve(vao);
fs.mkdirSync(path.join(ra, 'chu'), { recursive: true });
fs.mkdirSync(path.join(ra, 'anh'), { recursive: true });

// Đo bên trong trang. Chỉ tính phần bên phải thanh bên (x > 264), chỉ phần thấy được ở màn đầu.
function doTrongTrang() {
  const W = innerWidth, H = innerHeight;
  const thay = e => { const r = e.getBoundingClientRect(); return r.width > 0 && r.height > 0 && r.left >= 264 && r.top < H && r.bottom > 0; };
  const la = [...document.querySelectorAll('body *')].filter(e => e.children.length === 0 && e.textContent.trim() && thay(e));
  let kyTu = 0, coMin = 99; const co = {};
  la.forEach(e => { const f = parseFloat(getComputedStyle(e).fontSize), n = e.textContent.trim().length; kyTu += n; coMin = Math.min(coMin, f); co[f] = (co[f] || 0) + n; });
  const bang = [...document.querySelectorAll('table')].filter(thay);
  const dong = bang.flatMap(t => [...t.querySelectorAll('tbody tr')]).filter(thay);
  const dongDau = dong.length ? Math.round(Math.min(...dong.map(r => r.getBoundingClientRect().top))) : null;
  const caoDong = dong.map(r => Math.round(r.getBoundingClientRect().height)).sort((a, b) => a - b);
  const nganPhai = [...document.querySelectorAll('[aria-label="Đóng"]')].some(e => { const r = e.getBoundingClientRect(); return r.width > 0 && r.left > W - 140; });
  const dongLuat = la.filter(e => /^(Luật|Sau khi)\b/.test(e.textContent.trim())).length;
  const nut = [...document.querySelectorAll('button, a')].filter(thay);
  const nutDen = nut.filter(e => { const m = getComputedStyle(e).backgroundColor.match(/\d+(\.\d+)?/g); return m && (m[3] === undefined || +m[3] > 0) && (+m[0] + +m[1] + +m[2]) < 150; }).length;
  const chu = la.map(e => e.textContent.trim().replace(/\s+/g, ' ')).join('\n');
  return { kyTu, coMin, co, soBang: bang.length, soDong: dong.length, dongDau, caoDongGiua: caoDong[Math.floor(caoDong.length / 2)] || null, nganPhai, dongLuat, soNut: nut.length, nutDen, chu };
}

(async () => {
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: 1440, height: 1000 } });
  await p.goto(url); await p.waitForTimeout(2000);
  const { man, nav } = await p.evaluate(() => ({
    man: Object.entries(window.__M).map(([id, m]) => ({ id, khu: m.khu || 'Vào app', muc: m.item || '', the: m.tab || '', tieuDe: m.h1 || '' })),
    nav: window.__D.nav,
  }));
  const kq = [];
  for (const m of man) {
    await p.evaluate(id => { location.hash = id; }, m.id); await p.waitForTimeout(300);
    const d = await p.evaluate(doTrongTrang);
    await p.screenshot({ path: path.join(ra, 'anh', '_' + m.id + '.png') });
    fs.writeFileSync(path.join(ra, 'chu', m.id + '.txt'), d.chu + '\n');
    const tt = Object.values(nav[m.id] || {});
    kq.push({
      ma: m.id, khu: m.khu, muc: m.muc, the: m.the, tieuDe: m.tieuDe,
      daQuaPhase: !!nav[m.id],
      thaoTacKhaiBao: tt.length, thaoTacChiBao: tt.filter(v => v.startsWith('!')).length,
      dongDuLieuDauPx: d.dongDau, caoDongGiuaPx: d.caoDongGiua, soBang: d.soBang, soDongThay: d.soDong,
      kyTuManDau: d.kyTu, coChuNhoNhatPx: d.coMin, nganPhaiCoDinh: d.nganPhai, dongLuatOChan: d.dongLuat,
      soNutThay: d.soNut, nutNenDen: d.nutDen,
    });
  }
  // Khổ điện thoại: chỉ ghi trang có co lại theo khổ hay không, đo ở trang Hôm nay của nhân viên kinh doanh.
  const dt = await b.newPage({ viewport: { width: 390, height: 844 } });
  await dt.goto(url + '#ERP-20c-HomNay-NhanVienKinhDoanh'); await dt.waitForTimeout(1500);
  const dienThoai = await dt.evaluate(() => { const f = document.getElementById('frame'); const r = f.getBoundingClientRect(); return { rongKhung: innerWidth, rongBanVe: f.offsetWidth, tiLeThu: +(r.width / f.offsetWidth).toFixed(2) }; });
  await dt.screenshot({ path: path.join(ra, 'anh', 'dien-thoai-hom-nay-nhan-vien-kinh-doanh.jpg'), type: 'jpeg', quality: 70 });
  await b.close();

  // Ảnh tổng: 9 màn một tấm theo khu, bằng chính trình duyệt để không cần thêm thư viện.
  const b2 = await chromium.launch(); const q = await b2.newPage({ viewport: { width: 2160, height: 1440 } });
  const khu = [...new Set(kq.map(x => x.khu))];
  for (const k of khu) {
    const ds = kq.filter(x => x.khu === k);
    for (let i = 0; i < ds.length; i += 9) {
      const o = ds.slice(i, i + 9).map(x => `<figure><figcaption>${x.ma.slice(4)}</figcaption><img src="file://${path.resolve(ra, 'anh', '_' + x.ma + '.png')}"></figure>`).join('');
      await q.setContent(`<style>body{margin:0;display:grid;grid-template-columns:repeat(3,720px);font:bold 22px sans-serif}figure{margin:0}figcaption{color:#c00;height:30px;padding:2px 6px}img{width:720px;height:450px;display:block}</style>${o}`);
      await q.waitForTimeout(300);
      const ten = k.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').replace(/Đ/g, 'D').toLowerCase().replace(/\s+/g, '-');
      await q.screenshot({ path: path.join(ra, 'anh', `${ten}-${i / 9 + 1}.jpg`), type: 'jpeg', quality: 62, fullPage: true });
    }
  }
  await b2.close();
  kq.forEach(x => fs.unlinkSync(path.join(ra, 'anh', '_' + x.ma + '.png')));

  fs.writeFileSync(path.join(ra, 'do-man.json'), JSON.stringify({ banBamThu: vao, khoMayTinh: '1440x1000', dienThoai, man: kq }, null, 1) + '\n');
  const co = v => v === null ? '—' : v;
  const so = v => String(v).replace('.', ',');
  const dongMd = kq.map(x => `| ${x.ma.slice(4)} | ${x.khu} | ${[x.muc, x.the].filter(Boolean).join(' · ') || x.tieuDe} | ${x.daQuaPhase ? 'Đã qua' : 'Chưa'} | ${x.thaoTacKhaiBao} / ${x.thaoTacChiBao} | ${co(x.dongDuLieuDauPx)} | ${x.soBang} | ${x.kyTuManDau} | ${x.coChuNhoNhatPx} | ${x.nganPhaiCoDinh ? 'Có' : ''} | ${x.dongLuatOChan || ''} |`).join('\n');
  fs.writeFileSync(path.join(ra, 'do-man.md'), `# Số đo ${kq.length} màn của bản bấm thử ERP

Tạo bằng \`cong-cu/erp-do-man.js\` từ \`${vao}\`, khổ 1440 × 1000 px, đúng khổ bản vẽ nên không bị thu nhỏ. Chỉ có số đo máy, không có nhận định. Chữ từng màn ở \`chu/\`, ảnh ở \`anh/\`.

Bản bấm thử là một khung vẽ cố định ${dienThoai.rongBanVe} px, thu nhỏ theo khổ màn. Ở khổ điện thoại ${dienThoai.rongKhung} px, cả khung thu còn ${so(dienThoai.tiLeThu)} lần, nên chữ 12 px hiện còn khoảng ${so(Math.round(12 * dienThoai.tiLeThu * 10) / 10)} px. Ở laptop 1440 × 900, khung thu còn 0,9 lần.

| Cột | Nghĩa |
|---|---|
| Thao tác | Số nút và chỗ bấm đã khai báo / trong đó chỉ hiện thông báo mô phỏng. 0 / 0 là màn chưa khai báo |
| Dòng đầu | Vị trí đỉnh của dòng dữ liệu đầu tiên trong bảng, tính từ đỉnh màn, px. — là màn không có bảng |
| Ký tự | Số ký tự hiện trên màn đầu, bên phải thanh bên |
| Chữ nhỏ nhất | Cỡ chữ nhỏ nhất đang hiện, px |
| Ngăn phải | Có ngăn chi tiết cố định ở mép phải, kiểu danh sách kèm bảng bên phải |
| Dòng luật | Số dòng bắt đầu bằng "Luật" hoặc "Sau khi" đang hiện trên màn |

| Mã | Khu | Mục | Phase | Thao tác | Dòng đầu | Bảng | Ký tự | Chữ nhỏ nhất | Ngăn phải | Dòng luật |
|---|---|---|---|---|---|---|---|---|---|---|
${dongMd}
`);
  console.log(`Đã đo ${kq.length} màn vào ${ra}`);
})().catch(e => { console.error(e); process.exit(1); });
