#!/usr/bin/env python3
"""make_arxiv.py: build the arXiv (IEEEtran) source of the revised paper from the TOSEM source.

Reads tosem_main_r1.tex (acmart, single column, review line numbers) and writes
../filemark_usage/paper/main.tex in the IEEEtran conference format of the arXiv v1 preprint, so the
public repository carries the same text in the format arXiv already has. The script also copies the
inputs the body needs (TikZ sources, prompt examples, figures, the bibliography) next to it.

What changes between the two formats (the text does not):
- preamble: IEEEtran with the TOSEM macros (colors, significance marks, the fittable environment);
- front matter: IEEE author block, abstract after \\maketitle, keywords as IEEEkeywords; the CCS
  concepts, the \\Description texts (ACM accessibility metadata), and the review line numbers go;
- floats: every table becomes table* and every figure figure*, because every table is wider than an
  IEEE column (272 to 555 pt against 252 pt) and the data figures are drawn 5.4 in wide;
- \\begin{acks} becomes an unnumbered section, \\appendix becomes \\appendices, the bibliography style
  becomes IEEEtran, and \\nolinkurl becomes \\url so long paths break in the narrow column;
- every \\VerbatimInput of a prompt example becomes a Verbatim environment holding the file's text, so the
  arXiv source needs no separate .txt files (arXiv's processing left them out of the v2 build, 2026-11-15).

    python3 tools/make_arxiv.py            # writes the files
    python3 tools/make_arxiv.py --check    # parses and reports, writes nothing
Then, in ../filemark_usage/paper: pdflatex main; bibtex main; pdflatex main; pdflatex main.
"""
import os
import re
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TOSEM = os.path.normpath(os.path.join(HERE, ".."))
USAGE = os.path.normpath(os.path.join(TOSEM, "..", "filemark_usage"))
SRC = os.path.join(TOSEM, "tosem_main_r1.tex")
OUT_DIR = os.path.join(USAGE, "paper")
OUT = os.path.join(OUT_DIR, "main.tex")

AUTHOR_BLOCK = r"""\author{\IEEEauthorblockN{William Franz Lamberti}
\IEEEauthorblockA{
\textit{Computational and Data Sciences}\\
\textit{College of Science}\\
\textit{George Mason University}\\
Fairfax, VA, United States \\
wlamber2@gmu.edu
}
}"""

HEADER = r"""% main.tex: arXiv version (IEEEtran) of the revised paper, generated from the TOSEM revision
% source by filemark_tosem/tools/make_arxiv.py. Edit the TOSEM source and regenerate; do not edit
% this file by hand. arXiv v1 (the submitted study, July 2026) is kept under arxiv_v1/.
\documentclass[conference]{IEEEtran}
\IEEEoverridecommandlockouts
\usepackage{cite}
\usepackage{amsmath,amssymb,amsfonts}
\usepackage{graphicx}
\usepackage{xcolor}
\usepackage{array}
\usepackage{url}
"""

FOOTER_PREAMBLE = r"""\usepackage[hidelinks]{hyperref}
"""


def balanced(s, start):
    """Index just past the brace group that opens at s[start] == '{'."""
    depth = 0
    for i in range(start, len(s)):
        if s[i] == "{":
            depth += 1
        elif s[i] == "}":
            depth -= 1
            if depth == 0:
                return i + 1
    raise ValueError("unbalanced braces")


def take_group(s, cmd):
    """Remove the first \\cmd{...} from s and return (s_without, group_text)."""
    m = re.search(r"\\" + cmd + r"(?:\[[^\]]*\])?\{", s)
    if not m:
        return s, None
    end = balanced(s, m.end() - 1)
    grp = s[m.end():end - 1]
    return s[:m.start()] + s[end:], grp


def preamble_block(src):
    """The TOSEM preamble from \\usepackage{booktabs} to the line before \\AtBeginDocument."""
    a = src.index("\\usepackage{booktabs}")
    b = src.index("\\AtBeginDocument")
    block = src[a:b]
    out = []
    for line in block.split("\n"):
        if "\\newcommand{\\pending}" in line:
            continue  # revision placeholders, never used in the body
        out.append(line)
    return "\n".join(out).rstrip() + "\n"


def split_opts(opts):
    """Split a fancyvrb option list on top-level commas."""
    parts, depth, cur = [], 0, ""
    for ch in opts:
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
        if ch == "," and depth == 0:
            parts.append(cur.strip()); cur = ""
        else:
            cur += ch
    if cur.strip():
        parts.append(cur.strip())
    return parts


def inline_examples(body):
    """Replace \\VerbatimInput[opts]{examples/NAME} with a Verbatim environment holding the file's lines
    (sliced by firstline and lastline, which are then dropped from the options)."""
    def repl(m):
        indent, opts, name = m.group(1), m.group(2) or "", m.group(3)
        lines = open(os.path.join(TOSEM, name), encoding="utf-8").read().split("\n")
        if lines and lines[-1] == "":
            lines.pop()
        keep, first, last = [], 1, len(lines)
        for opt in split_opts(opts):
            key, _, val = opt.partition("=")
            if key.strip() == "firstline":
                first = int(val)
            elif key.strip() == "lastline":
                last = int(val)
            else:
                keep.append(opt)
        lines = lines[first - 1:last]
        assert lines and not any("\\end{Verbatim}" in l for l in lines), name
        head = indent + "\\begin{Verbatim}" + ("[" + ", ".join(keep) + "]" if keep else "")
        return head + "\n" + "\n".join(lines) + "\n" + indent + "\\end{Verbatim}"
    return re.sub(r"^([ \t]*)\\VerbatimInput(?:\[([^\]]*)\])?\{(examples/[^}]+)\}[ \t]*$", repl, body, flags=re.M)


def convert(src):
    body = src[src.index("\\begin{document}") + len("\\begin{document}"):src.index("\\end{document}")]

    body, title = take_group(body, "title")
    body, _ = take_group(body, "author")
    body, _ = take_group(body, "orcid")
    body, _ = take_group(body, "affiliation")
    body, _ = take_group(body, "email")
    body, keywords = take_group(body, "keywords")
    m = re.search(r"\\begin\{abstract\}(.*?)\\end\{abstract\}", body, re.S)
    abstract = m.group(1).strip()
    body = body[:m.start()] + body[m.end():]
    body = re.sub(r"\\begin\{CCSXML\}.*?\\end\{CCSXML\}\n?", "", body, flags=re.S)
    body = re.sub(r"^\\ccsdesc\[[^\]]*\]\{[^}]*\}\n", "", body, flags=re.M)
    body = body.replace("\\maketitle\n", "")

    # accessibility descriptions are ACM metadata; they have no IEEEtran counterpart
    while True:
        m = re.search(r"^[ \t]*\\Description\{", body, re.M)
        if not m:
            break
        end = balanced(body, m.end() - 1)
        tail = body[end:]
        tail = tail[1:] if tail.startswith("\n") else tail
        body = body[:m.start()] + tail

    # floats: full width, top of a page
    body = re.sub(r"\\begin\{figure\}(\[[^\]]*\])?", r"\\begin{figure*}[!t]", body)
    body = body.replace("\\end{figure}", "\\end{figure*}")
    body = re.sub(r"\\begin\{table\}(\[[^\]]*\])?", r"\\begin{table*}[!t]", body)
    body = body.replace("\\end{table}", "\\end{table*}")
    body = body.replace("\\includegraphics[width=0.985\\linewidth]", "\\includegraphics[width=0.8\\textwidth]")
    body = body.replace("\\begin{adjustbox}{max width=\\linewidth}", "\\begin{adjustbox}{max width=\\textwidth}")
    body = inline_examples(body)

    body = body.replace("\\begin{acks}\n", "\\section*{Acknowledgments}\n").replace("\\end{acks}\n", "")
    body = body.replace("\\bibliographystyle{ACM-Reference-Format}", "\\bibliographystyle{IEEEtran}")
    body = body.replace("\\appendix\n", "\\appendices\n")
    body = body.replace("\\nolinkurl{", "\\url{")

    front = (HEADER + preamble_block(src) + FOOTER_PREAMBLE + "\n\\begin{document}\n\n"
             + "\\title{" + title + "}\n\n" + AUTHOR_BLOCK + "\n\n\\maketitle\n\n"
             + "\\begin{abstract}\n" + abstract + "\n\\end{abstract}\n\n"
             + "\\begin{IEEEkeywords}\n" + keywords.strip() + "\n\\end{IEEEkeywords}\n")
    return front + body.lstrip("\n") + "\n\\end{document}\n"


def copy_inputs():
    os.makedirs(os.path.join(OUT_DIR, "plots"), exist_ok=True)
    os.makedirs(os.path.join(OUT_DIR, "examples"), exist_ok=True)
    copied = []
    for name in sorted(os.listdir(TOSEM)):
        if re.match(r"tikz_\w+_r1\.tex$", name):
            shutil.copy2(os.path.join(TOSEM, name), os.path.join(OUT_DIR, name)); copied.append(name)
    for name in sorted(os.listdir(os.path.join(TOSEM, "examples"))):
        shutil.copy2(os.path.join(TOSEM, "examples", name), os.path.join(OUT_DIR, "examples", name)); copied.append("examples/" + name)
    src_tex = open(SRC, encoding="utf-8").read()
    for fig in sorted(set(re.findall(r"\\includegraphics\[[^\]]*\]\{([^}]+)\}", src_tex))):
        shutil.copy2(os.path.join(TOSEM, "plots", fig), os.path.join(OUT_DIR, "plots", fig)); copied.append("plots/" + fig)
    shutil.copy2(os.path.join(TOSEM, "main_r1.bib"), os.path.join(OUT_DIR, "main_r1.bib")); copied.append("main_r1.bib")
    return copied


def main():
    check = "--check" in sys.argv
    src = open(SRC, encoding="utf-8").read()
    out = convert(src)
    for cmd in ("\\Description", "\\ccsdesc", "CCSXML", "\\begin{figure}", "\\begin{table}", "\\begin{acks}", "\\orcid", "\\affiliation", "\\VerbatimInput"):
        assert cmd not in out, "leftover %s" % cmd
    n_fig = out.count("\\begin{figure*}"); n_tab = out.count("\\begin{table*}")
    print("converted: %d characters, %d figures, %d tables" % (len(out), n_fig, n_tab))
    if check:
        print("check only"); return
    os.makedirs(OUT_DIR, exist_ok=True)
    open(OUT, "w", encoding="utf-8").write(out)
    copied = copy_inputs()
    print("wrote %s and copied %d input files" % (OUT, len(copied)))


if __name__ == "__main__":
    main()
