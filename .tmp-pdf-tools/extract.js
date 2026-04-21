const fs = require('fs');
const path = require('path');
const pdf = require('pdf-parse');

function normRaw(t) {
  return t.replace(/\r\n?/g, '\n').replace(/\f/g, '\n');
}

async function extract(inFile, outRaw) {
  const data = fs.readFileSync(inFile);
  const res = await pdf(data);
  const text = normRaw(res.text || '');
  fs.writeFileSync(outRaw, text, 'utf8');
  console.log(JSON.stringify({ file: inFile, pages: res.numpages, chars: text.length, out: outRaw }));
}

(async () => {
  const root = path.resolve('..');
  await extract(path.join(root, 'main.pdf'), path.join(process.cwd(), 'main.raw.txt'));
  await extract(path.join(root, 'references', 'Matheus Capraro - Entrega 3.pdf'), path.join(process.cwd(), 'ref.raw.txt'));
})().catch(err => { console.error(err); process.exit(1); });
