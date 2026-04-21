const fs = require('fs');
const { PDFParse } = require('pdf-parse');
const files = [
  { label: 'main.pdf', path: '../main.pdf' },
  { label: 'references/Matheus Capraro - Entrega 3.pdf', path: '../references/Matheus Capraro - Entrega 3.pdf' }
];

(async () => {
  for (const f of files) {
    const parser = new PDFParse({ data: fs.readFileSync(f.path) });
    const result = await parser.getText();
    const text = result.text.replace(/\r/g, '');
    const re = /humano([\s\S]{0,20}?)(IA|AI)/giu;
    let m;
    let found = 0;
    console.log('PDF: ' + f.label);
    while ((m = re.exec(text)) !== null) {
      found++;
      const between = m[1];
      const snippet = ('humano' + between + m[2]).replace(/\s+/g, ' ').trim();
      const betweenCompact = between.replace(/\s+/g, ' ');
      const chars = [...between];
      const charDisplay = chars.length === 0 ? '(none)' : JSON.stringify(chars.join(''));
      const codepoints = chars.length === 0 ? '(none)' : chars.map(ch => 'U+' + ch.codePointAt(0).toString(16).toUpperCase().padStart(4, '0')).join(', ');
      console.log('- trecho: ' + snippet);
      console.log('  entre humano e ' + m[2] + ': ' + charDisplay + ' | compactado: ' + JSON.stringify(betweenCompact));
      console.log('  codepoint(s): ' + codepoints);
    }
    if (!found) {
      console.log('- nenhuma ocorrência');
    }
    console.log('');
    await parser.destroy();
  }
})().catch(err => {
  console.error(err);
  process.exit(1);
});
