import pymupdf
import os

refs_dir = r"c:\Users\Matheus Capraro\Documents\UTFPR - Mestrado Computação Aplicada\mainframe-migration-ai\references"
output_dir = os.path.join(os.path.dirname(refs_dir), "pdf_extracts")
os.makedirs(output_dir, exist_ok=True)

for fname in sorted(os.listdir(refs_dir)):
    if not fname.lower().endswith('.pdf'):
        continue
    fpath = os.path.join(refs_dir, fname)
    try:
        doc = pymupdf.open(fpath)
        num_pages = len(doc)
        text = ""
        for i in range(min(num_pages, 5)):
            text += doc[i].get_text()
        if num_pages > 5:
            for i in range(max(5, num_pages-2), num_pages):
                text += "\n--- PAGE " + str(i+1) + " ---\n"
                text += doc[i].get_text()
        doc.close()
        
        base = os.path.splitext(fname)[0]
        safe_name = "".join(c if c.isalnum() or c in "-_ " else "_" for c in base)[:80]
        out_path = os.path.join(output_dir, safe_name + ".txt")
        with open(out_path, "w", encoding="utf-8") as f:
            f.write(f"Pages: {num_pages}\n")
            f.write(f"{'='*80}\n")
            f.write(text[:12000])
        print(f"OK: {fname} ({num_pages}p)")
    except Exception as e:
        print(f"ERR: {fname} -> {e}")
