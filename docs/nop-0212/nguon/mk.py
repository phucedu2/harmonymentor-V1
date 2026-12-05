#!/usr/bin/env python3
"""md -> docx (+pdf) with cover, real page numbers in a static TOC, header/footer.
usage: mk.py in.md out_dir  (front matter in md: title, subtitle, doc_id, version, date)"""
import re, subprocess, sys, os, tempfile, shutil
from pathlib import Path
from docx import Document
from docx.shared import Pt, Cm
from docx.oxml import OxmlElement
from docx.oxml.ns import qn

HERE = Path(__file__).parent
PB = '```{=openxml}\n<w:p><w:r><w:br w:type="page"/></w:r></w:p>\n```\n'

def parse(md):
    m = re.match(r"---\n(.*?)\n---\n(.*)", md, re.S)
    meta = dict(l.split(":", 1) for l in m.group(1).splitlines() if ":" in l)
    return {k.strip(): v.strip().strip('"') for k, v in meta.items()}, m.group(2)

def headings(body):
    out, fence = [], False
    for l in body.splitlines():
        if l.startswith("```"): fence = not fence
        if fence: continue
        m = re.match(r"(#{1,2}) (.+)", l)
        if m: out.append((len(m.group(1)), m.group(2).strip()))
    return out

def cover(meta):
    lines = ['::: {custom-style="Title"}', meta["title"], ":::", "",
             '::: {custom-style="Subtitle"}', meta.get("subtitle", ""), ":::", "", "&nbsp;", "",
             f'**Project:** HarmonyMentor AI — adaptive music-theory learning platform  ', f'**Group:** Group 2 (Class T3.2511.M0)  ',
             f'**Supervisor:** Mr. TRƯƠNG THÀNH TRUNG  ', f'**Document ID:** {meta["doc_id"]}  ',
             f'**Version:** {meta["version"]}  ', f'**Date:** {meta["date"]}  ',
             f'**Source snapshot:** commit b5a31b5, branch phuc-music', "", PB]
    return "\n".join(lines)

def toc_md(hs, pages):
    rows = ["| Section | Page |", "|:--------------------------------------------------|----:|"]
    for lvl, t in hs:
        rows.append(f"| {'&nbsp;&nbsp;&nbsp;&nbsp;' if lvl == 2 else '**'}{t}{'' if lvl == 2 else '**'} | {pages.get(t, '')} |")
    return "# Table of contents {.unnumbered}\n\n" + "\n".join(rows) + "\n\n" + PB

def post(docx, meta):
    d = Document(docx)
    for s in d.sections:
        s.page_width, s.page_height = Cm(21), Cm(29.7)
        h = s.header.paragraphs[0]; h.text = f'{meta["title"]} — HarmonyMentor AI (Group 2)'
        for r in h.runs: r.font.size = Pt(8); r.font.name = "Arial"
        f = s.footer.paragraphs[0]; f.text = f'v{meta["version"]} · {meta["date"]} · Page '
        for r in f.runs: r.font.size = Pt(8); r.font.name = "Arial"
        run = f.add_run(); run.font.size = Pt(8)
        for t, txt in (("begin", None), (None, "PAGE"), ("end", None)):
            if t:
                e = OxmlElement("w:fldChar"); e.set(qn("w:fldCharType"), t)
            else:
                e = OxmlElement("w:instrText"); e.set(qn("xml:space"), "preserve"); e.text = txt
            run._r.append(e)
    for t in d.tables:
        t.style = d.styles["Table"] if "Table" in [s.name for s in d.styles] else t.style
        tblPr = t._tbl.tblPr
        b = OxmlElement("w:tblBorders")
        for edge in ("top", "left", "bottom", "right", "insideH", "insideV"):
            e = OxmlElement(f"w:{edge}"); e.set(qn("w:val"), "single"); e.set(qn("w:sz"), "4"); e.set(qn("w:color"), "999999"); b.append(e)
        tblPr.append(b)
        for row in t.rows:
            for c in row.cells:
                for p in c.paragraphs:
                    for r in p.runs: r.font.size = Pt(9.5)
    d.save(docx)

def page_of(pdf, hs, start):
    txt = subprocess.run(["pdftotext", "-layout", pdf, "-"], capture_output=True, text=True).stdout.split("\f")
    pages, cur = {}, start
    for lvl, t in hs:
        key = re.sub(r"\s+", " ", t.replace("`", ""))
        for i in range(cur, len(txt)):
            if key in re.sub(r"\s+", " ", txt[i]):
                pages[t] = i + 1; cur = i; break
    return pages, len(txt) - 1

def build(src, outdir):
    meta, body = parse(Path(src).read_text(encoding="utf8"))
    hs = headings(body)
    outdir = Path(outdir); outdir.mkdir(parents=True, exist_ok=True)
    stem = Path(src).stem
    pages, start = {}, 2
    for _ in range(2):
        md = cover(meta) + toc_md(hs, pages) + body
        tmp = Path(tempfile.mkdtemp()); (tmp / "a.md").write_text(md, encoding="utf8")
        docx = outdir / f"{stem}.docx"
        subprocess.run(["pandoc", str(tmp / "a.md"), "-f", "markdown+pipe_tables+raw_attribute+fenced_divs", "-o", str(docx),
                        "--reference-doc", str(HERE / "ref.docx"), "--resource-path", str(Path(src).parent), "--wrap=preserve"], check=True)
        post(docx, meta)
        subprocess.run(["soffice", "--headless", "--convert-to", "pdf", "--outdir", str(tmp), str(docx)], check=True, capture_output=True)
        pdf = tmp / f"{stem}.pdf"
        # tìm tiêu đề sau trang mục lục: bỏ qua 2 trang đầu (bìa + mục lục có thể dài hơn)
        txt = subprocess.run(["pdftotext", "-layout", str(pdf), "-"], capture_output=True, text=True).stdout.split("\f")
        start = next((i for i, p in enumerate(txt) if "Table of contents" in p), 1)
        toc_end = start
        while toc_end + 1 < len(txt) and not any(re.sub(r"\s+", " ", hs[0][1]) in re.sub(r"\s+", " ", txt[toc_end + 1]) and "Page" not in txt[toc_end + 1][:0] for _ in [0]) and toc_end < start + 6:
            toc_end += 1
        pages, n = page_of(str(pdf), hs, toc_end + 1)
        shutil.copy(pdf, outdir / f"{stem}.pdf")
    miss = [t for _, t in hs if t not in pages]
    print(f"{stem}: {n} pages, headings {len(hs)}, missing page numbers: {miss}")

if __name__ == "__main__":
    build(sys.argv[1], sys.argv[2])
