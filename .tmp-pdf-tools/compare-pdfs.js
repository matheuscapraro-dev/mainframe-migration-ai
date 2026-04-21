const fs = require('fs');
const { PDFParse } = require('pdf-parse');

const files = [
  { label: 'main.pdf', path: '../main.pdf' },
  { label: 'references/Matheus Capraro - Entrega 3.pdf', path: '../references/Matheus Capraro - Entrega 3.pdf' }
];

function codepoints(str) {
  const chars = [...str];
  return chars.length ? chars.map(ch => `U+${ch.codePointAt(0).toString(16).toUpperCase().padStart(4,'0')}`).join(', ') : '(none)';
}

function visible(str) {
  return str === '' ? '(none)' : JSON.stringify(str);
}

function normalizeMinimal(text) {
  return text
    .replace(/\r\n?/g, '\n')
    .replace(/^\s*\d+\s*$/gm, '')
    .replace(/[\t\n\f\v ]+/g, ' ')
    .trim();
}

function firstDiff(a, b) {
  const A = [...a];
  const B = [...b];
  const len = Math.max(A.length, B.length);
  for (let i = 0; i < len; i++) {
    if (A[i] !== B[i]) {
      const start = Math.max(0, i - 20);
      const end = Math.min(len, i + 21);
      return {
        index: i,
        aChar: A[i] ?? '(EOF)',
        bChar: B[i] ?? '(EOF)',
        aContext: A.slice(start, Math.min(A.length, end)).join(''),
        bContext: B.slice(start, Math.min(B.length, end)).join(''),
        aContextStart: start,
        bContextStart: start,
      };
    }
  }
  return null;
}

(async () => {
  const results = [];
  for (const f of files) {
    const parser = new PDFParse({ data: fs.readFileSync(f.path) });
    const result = await parser.getText();
    const text = result.text.replace(/\r/g, '');
    const matches = [...text.matchAll(/humano([\s\S]{0,20}?)(IA|AI)/giu)].map((m, idx) => ({
      n: idx + 1,
      snippet: (`humano${m[1]}${m[2]}`).replace(/\s+/g, ' ').trim(),
      betweenRaw: m[1],
      betweenCompact: m[1].replace(/\s+/g, ' '),
      betweenCodepoints: codepoints(m[1])
    }));
    results.push({ label: f.label, text, norm: normalizeMinimal(text), matches });
    await parser.destroy();
  }

  for (const r of results) {
    console.log(`PDF: ${r.label}`);
    console.log(`humano...IA occurrences: ${r.matches.length}`);
    r.matches.forEach(m => {
      console.log(`#${m.n}: ${m.snippet}`);
      console.log(`  between: ${visible(m.betweenRaw)} | compact: ${visible(m.betweenCompact)}`);
      console.log(`  codepoints: ${m.betweenCodepoints}`);
    });
    console.log('');
  }

  const [main, ref] = results;
  console.log('COMPARE humano...IA pairs:');
  const count = Math.max(main.matches.length, ref.matches.length);
  for (let i = 0; i < count; i++) {
    const a = main.matches[i];
    const b = ref.matches[i];
    if (!a || !b) {
      console.log(`#${i+1}: missing occurrence in ${!a ? 'main.pdf' : 'reference.pdf'}`);
      continue;
    }
    const same = a.betweenRaw === b.betweenRaw && a.snippet === b.snippet;
    console.log(`#${i+1}: ${same ? 'same' : 'DIFF'}`);
    console.log(`  main between: ${visible(a.betweenRaw)} | ${a.betweenCodepoints}`);
    console.log(`  ref  between: ${visible(b.betweenRaw)} | ${b.betweenCodepoints}`);
  }
  console.log('');

  const diff = firstDiff(main.norm, ref.norm);
  if (diff) {
    console.log('GENERAL COMPARISON: MATERIAL DIFFERENCE FOUND');
    console.log(`first diff index: ${diff.index}`);
    console.log(`main char: ${visible(diff.aChar)} | ${codepoints(diff.aChar === '(EOF)' ? '' : diff.aChar)}`);
    console.log(`ref  char: ${visible(diff.bChar)} | ${codepoints(diff.bChar === '(EOF)' ? '' : diff.bChar)}`);
    console.log(`main context: ${visible(diff.aContext)}`);
    console.log(`ref  context: ${visible(diff.bContext)}`);
    console.log(`main context codepoints: ${codepoints(diff.aContext)}`);
    console.log(`ref  context codepoints: ${codepoints(diff.bContext)}`);
  } else {
    console.log('GENERAL COMPARISON: NO MATERIAL CHARACTER/TYPO DIFFERENCE FOUND');
  }
})().catch(err => { console.error(err); process.exit(1); });
