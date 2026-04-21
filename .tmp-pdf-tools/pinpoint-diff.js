const fs = require('fs');
const path = require('path');
const { PDFParse } = require('pdf-parse');
async function extractText(relPath) {
  const parser = new PDFParse({ data: fs.readFileSync(path.resolve('..', relPath)) });
  try {
    const result = await parser.getText();
    if (typeof result?.text === 'string' && result.text.length) return result.text;
    if (Array.isArray(result?.pages)) return result.pages.map((p) => typeof p === 'string' ? p : (p?.text || p?.content || JSON.stringify(p))).join('\n\f\n');
    return JSON.stringify(result);
  } finally { try { await parser.destroy(); } catch {} }
}
function normalizeLiteral(s) { return s.replace(/\r\n?/g, '\n').split('\n').filter((line) => !/^\s*\d+\s*$/.test(line)).join('\n'); }
function normalizeMinimal(s) { return normalizeLiteral(s).replace(/-\n(?=[\p{L}\p{N}])/gu, '').replace(/\s+/g, ' ').trim(); }
function firstMismatch(a, b) {
  const max = Math.min(a.length, b.length);
  let i = 0; while (i < max && a[i] === b[i]) i++;
  return { i, a: a[i] || '', b: b[i] || '', aCtx: a.slice(Math.max(0, i - 25), Math.min(a.length, i + 25)), bCtx: b.slice(Math.max(0, i - 25), Math.min(b.length, i + 25)) };
}
(async()=>{
  const [mainText, refText] = await Promise.all([extractText('main.pdf'), extractText(path.join('references','Matheus Capraro - Entrega 3.pdf'))]);
  const lit = firstMismatch(normalizeLiteral(mainText), normalizeLiteral(refText));
  const min = firstMismatch(normalizeMinimal(mainText), normalizeMinimal(refText));
  const out = {
    literal: { index: lit.i, mainChar: lit.a, mainCodePoint: lit.a ? 'U+' + lit.a.codePointAt(0).toString(16).toUpperCase() : '', refChar: lit.b, refCodePoint: lit.b ? 'U+' + lit.b.codePointAt(0).toString(16).toUpperCase() : '', mainContext: lit.aCtx.replace(/\n/g,'\\n'), refContext: lit.bCtx.replace(/\n/g,'\\n') },
    minimal: { index: min.i, mainChar: min.a, mainCodePoint: min.a ? 'U+' + min.a.codePointAt(0).toString(16).toUpperCase() : '', refChar: min.b, refCodePoint: min.b ? 'U+' + min.b.codePointAt(0).toString(16).toUpperCase() : '', mainContext: min.aCtx, refContext: min.bCtx }
  };
  console.log(JSON.stringify(out,null,2));
})().catch(e=>{console.error(e);process.exit(1)});
