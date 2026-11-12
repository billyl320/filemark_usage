#!/usr/bin/env python3
"""check_paper.py: build and writing checks for the TOSEM manuscript, one line per problem.

Adapted for revision R1 of TOSEM-2026-0909 from orchestration/paper/tools/check_paper.py
(writing rules from Lindsay, Scientific Writing = Thinking in Words). Python 3.8+ stdlib
only; the PDF checks call pdfinfo and pdftotext (poppler-utils). Run with uv-managed
Python:

    ~/.local/bin/uv run --no-project python tools/check_paper.py                 # tosem_main_r1
    ~/.local/bin/uv run --no-project python tools/check_paper.py --tex tosem_main_hai.tex --metrics-only
    ~/.local/bin/uv run --no-project python tools/check_paper.py --tex response_to_reviewers.tex --letter

Every problem prints as   LEVEL  check  file:line  message   (E fails the build, W never
does, X is an intentional exception recorded by a "% lindsay: <reason>" comment).

Build checks (E unless marked W): compile, undefined-ref, undefined-cite,
multiply-defined, missing-file, bibtex, cite-key, pdf-text ("??"), overfull (W),
float (W), unreferenced (W), figure (W: no \\Description), text (W: TODO, FIXME, ??).

Writing rules, on body prose only (outside floats, tikzpicture, tabular, verbatim,
math; cite/ref/label/url/texttt arguments removed):
  dash             more than one em dash in a paragraph
  semicolon        any semicolon in prose
  long-sentence W  a sentence above 40 words
  avg-sentence  W  a section whose sentences average more than 25 words (target 20)
  caption          a caption above 2 sentences or 60 words
  title            the title renders on more than 2 lines
  abstract         the abstract above 200 words
  abbreviation  W  first use of an all-caps abbreviation not written "long form (ABBR)"
  term-order    W  a defined term used before the line that defines it
  repeated-number W a headline result (a percentage or a signed difference) stated in
                   more than two sections (referee comment R1.9)
  duplicate     W  the same sentence (8 or more words) twice in the paper
Author's rules (FileMark rounds 1 and 2, 2026-10-22 and 2026-10-23), all E:
  pvalue-decision  a prose sentence that reports a p-value states the test decision as
                   evidence: p below alpha = 0.05 (p = x < 0.05, or p < b or p <= b with
                   b < 0.05) needs "evidence to reject the null hypothesis" (or "... $H_0$");
                   p at or above alpha needs "do not have evidence to reject ..."; a
                   sentence with values on both sides needs both; a statement of the
                   threshold itself (p < 0.05) needs neither. "we reject the null hypothesis"
                   without "evidence to" is an error (the author's wording rule)
  hypothesis-setup every (sub)subsection or appendix section that reports a p-value shows,
                   before it, a display with H_0 and H_1 on separate lines, followed by "where"
                   defining the parameters, or (round 7, 2026-11-12) a prose line that refers to a
                   labelled hypothesis display (\\eqref{eq:...} or (\\ref{eq:...}), the label set inside
                   the display) and defines its parameters with "where" on that line or the next
  pvalue-density   (round 4) results stay high level: a main-text paragraph reports at most
                   three p-values (E); an appendix paragraph more than four is a W
  page-budget      (round 4, W) pages without the bibliography above 45, the cap of the
                   Human-AI Collaboration special section (total pages minus the span from
                   the REFERENCES page to the first appendix page)
  inline-list      a prose paragraph with three or more run-in labels (\\emph{..}: ,
                   \\textbf{..}: , (1), (i)) must be an itemize or enumerate
  table-sig        in a table with p-value columns, a cell with p < 0.05 is marked (\\sigp on
                   the p-value, \\sig, \\sigci, \\sigcii, \\good, \\goodci, or \\goodcii on the estimate before it)
                   and no other is; a table without p columns carries the p-values of its
                   estimate cells, in order, in a "% p:" comment on each row, and the same
                   rule applies to them
  table-good       (round 3) a significant estimate whose direction favors FileMark's arm is
                   underlined (\\good, \\goodci, \\goodcii) and no other cell is: fewer tokens, lower
                   cost, less time, or more correct runs. The column kind comes from the
                   row label, the panel heading, or the column header (token, cost, second,
                   time: lower is better; correct, point: higher is better). The first arm
                   is FileMark's unless a "% filemark: second" comment line precedes the rows
                   (a "% filemark: first" line restores the default)
  table-scale      every table is set in a fittable environment, which logs its natural width
                   and font size; the printed table text must be at least 7 pt
  table-group      table rows form groups by their first cell (a blank first cell continues
                   the group above); when a group has two or more rows, or when every row is
                   one model and both model families (hosted Claude, local) appear, every
                   boundary between groups carries \\addlinespace or a rule (spacing inside a
                   group is a W)
  table-shade      size tiers as a two-level factor: a row whose first or second cell is
                   T4, T5, T6, or T4--T6 starts with \\rowcolor{tablegray} and a T1--T3 row
                   does not; a column headed T4, T5, or T6 has \\columncolor{tablegray} in
                   the column specification and a T1--T3 column does not; and the page of
                   every shaded table, rendered by pdftoppm, shows the tablegray value
  caption-experiment  the caption of a float that reports results (a data figure, or a
                   table with a decimal number or a percent sign) names its experiment
                   (EXPERIMENTS below)
Letters (--letter; author's review of the letters, 2026-11-07): the prose rules only (sentence
metrics and long-sentence, dash, semicolon, abbreviation, duplicate, inline-list, pvalue-density,
pvalue-decision) on the response and cover letters, with the referees' quoted text (quote) and
centered blocks (center) skipped and list items (enumerate) checked; the table, caption,
hypothesis-setup, and build rules do not apply to a letter.
Not used for TOSEM (see REVISION_PLAN.md): fixed section order, Which/What/How
Discussion headings, section word budgets other than the abstract, page limit,
plain-space units, the orchestration figure manifest and Experiment 1/2 captions.
The claim ledger and the Cleveland figure rules are added when paper_numbers.txt and
the figure scripts are ready.
"""
import argparse
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
COMMENT = re.compile(r"(?<!\\)%")
LINDSAY = re.compile(r"%\s*lindsay:\s*(.*)$")
SKIP_ENV = ("figure", "figure*", "table", "table*", "sidewaystable", "tabular", "tabular*", "tikzpicture", "verbatim",
            "Verbatim", "equation", "equation*", "align", "align*", "CCSXML", "minipage", "adjustbox", "enumerate")
STRIP_CMD = re.compile(r"\\(?:cite[tp]?\*?|url|path|texttt|label|ref|eqref|autoref|input|includegraphics|"
                       r"resizebox|Description|VerbatimInput)(?:\[[^\]]*\])?\{[^{}]*\}")
STRIP_MATH = re.compile(r"\$[^$]*\$|\\\[.*?\\\]")      # inline math and one-line display math
ABBREV = ("Fig.", "Figs.", "vs.", "e.g.", "i.e.", "et al.", "cf.", "Eq.", "Sec.", "No.", "approx.", "Dr.", "Prof.")
TERMS = ["edit block", "function patch", "partial-credit score", "run status", "output contract", "size tier",
         "replicate", "discordant", "compliance"]
ABBR_ALLOW = {"AI", "R", "GB", "RAM", "VRAM", "CPU", "GPU", "NVIDIA", "RTX", "LTS", "CLI", "API", "ACM", "TOSEM",
              "USD", "SHA", "MD5", "ANOVA", "OK", "II", "III", "IV", "CCS", "LLM", "LLMS", "SWE", "JSON", "PDF", "HTTP", "VS"}


def read(p):
    with open(p, encoding="utf-8", errors="replace") as fh:
        return fh.read()


def code(line):
    m = COMMENT.search(line)
    return line if not m else line[:m.start()]


class Report:
    def __init__(self):
        self.rows = []

    def add(self, level, check, loc, msg):
        self.rows.append((level, check, loc, msg))


# ---- source model: one main file; prose = body text between \begin{document} and the end
def body_lines(path):
    """(lineno, prose text, raw line, section name) for the prose of the document body."""
    lines = read(path).split("\n")
    out, depth, desc, in_doc, section = [], 0, 0, False, "Front matter"
    env_open = re.compile(r"\\begin\{(%s)\}" % "|".join(re.escape(e) for e in SKIP_ENV))
    env_close = re.compile(r"\\end\{(%s)\}" % "|".join(re.escape(e) for e in SKIP_ENV))
    for i, raw in enumerate(lines, 1):
        c = code(raw)
        if not in_doc:
            in_doc = "\\begin{document}" in c
            continue
        if re.search(r"\\begin\{abstract\}", c):
            section = "Abstract"
        m = re.search(r"\\(section|subsection)\*?\{([^}]*)\}", c)
        if m and m.group(1) == "section":
            section = m.group(2)
        if re.search(r"\\appendix\b", c):
            section = "Appendix"
        if desc:
            desc += c.count("{") - c.count("}")
            out.append((i, "", raw, section)); continue
        d = re.search(r"\\Description\{", c)
        if d:
            rest = c[d.end():]; desc = max(0, 1 + rest.count("{") - rest.count("}")); c = c[:d.start()]
        opened, closed = len(env_open.findall(c)), len(env_close.findall(c))
        if depth or opened:
            depth = max(0, depth + opened - closed)
            out.append((i, "", raw, section)); continue
        if re.match(r"\s*\\(begin|end)\{(enumerate|itemize|description)\}\s*$", c):   # a list boundary is not prose (letters round 1)
            out.append((i, "", raw, section)); continue
        if re.match(r"\s*\\(title|author|orcid|affiliation|department|institution|city|state|country|email|"
                    r"ccsdesc|keywords|maketitle|bibliographystyle|bibliography|end\{document\}|"
                    r"begin\{abstract\}|end\{abstract\}|begin\{acks\}|end\{acks\}|appendix)", c):
            c = re.sub(r"\\(begin|end)\{(abstract|acks)\}", " ", c)
            if re.match(r"\s*\\(title|author|orcid|affiliation|department|institution|city|state|country|email|ccsdesc|keywords)", c):
                out.append((i, "", raw, section)); continue
        if not c.strip():
            out.append((i, "", raw, section)); continue
        t = STRIP_CMD.sub(" ", c)
        t = STRIP_MATH.sub(lambda m: " X. " if re.search(r"\.\s*\\\]$", m.group(0)) else " X ", t)   # a display ending in a period ends its sentence
        t = re.sub(r"\\(section|subsection|subsubsection|paragraph)\*?\{[^}]*\}", " ", t)
        t = re.sub(r"\\label\{[^}]*\}", " ", t)
        out.append((i, t, raw, section))
    return out


def protect(text):
    for a in ABBREV:
        text = text.replace(a, a.replace(".", "\x00"))
    return re.sub(r"(\d)\.(\d)", lambda m: m.group(1) + "\x00" + m.group(2), text)


def sentences(path):
    """(start line, sentence, words, raw start line, section)."""
    out, buf, start, raw0, sec0 = [], [], None, "", ""
    def flush():
        nonlocal buf, start
        s = " ".join(buf).replace("\x00", ".").strip()
        s = re.sub(r"\\[A-Za-z]+\*?", " ", s); s = re.sub(r"[{}~]", " ", s)
        if s and len(s.split()) > 0 and re.search(r"[A-Za-z]", s):
            out.append((start, re.sub(r"\s+", " ", s), len(s.split()), raw0, sec0))
        buf, start = [], None
    for i, t, raw, sec in body_lines(path):
        if not t.strip():
            if buf: flush()
            continue
        pt, pos = protect(t), 0
        for m in re.finditer(r"[.!?](?=[\s\"'\)\}]|$)", pt):
            if start is None: start, raw0, sec0 = i, raw, sec
            buf.append(pt[pos:m.end()]); flush(); pos = m.end()
        rest = pt[pos:]
        if rest.strip():
            if start is None: start, raw0, sec0 = i, raw, sec
            buf.append(rest)
    if buf: flush()
    return out


def paragraphs(path):
    out, buf, start = [], [], None
    for i, t, raw, sec in body_lines(path):
        if not t.strip():
            if buf: out.append((start, " ".join(buf), sec))
            buf, start = [], None; continue
        if start is None: start = i
        buf.append(t)
    if buf: out.append((start, " ".join(buf), sec))
    return out


def with_exception(rep, level, check, loc, msg, raw):
    e = LINDSAY.search(raw)
    rep.add("X", check, loc, "%s [exception: %s]" % (msg, e.group(1).strip())) if e else rep.add(level, check, loc, msg)


# ---- writing rules ----------------------------------------------------------
def check_dash(rep, path, rel):
    lines = read(path).split("\n"); count, last, in_doc = 0, 0, False
    for i, line in enumerate(lines, 1):
        if not in_doc:
            in_doc = "\\begin{document}" in line; continue
        if line.strip().startswith("%"): continue
        if not line.strip():
            if count > 1: rep.add("E", "dash", "%s:%d" % (rel, last), "paragraph has %d em dashes (max 1)" % count)
            count = 0; continue
        c = code(line); count += c.count("---") + c.count("\u2014"); last = i
    if count > 1: rep.add("E", "dash", "%s:%d" % (rel, last), "paragraph has %d em dashes (max 1)" % count)


def check_semicolon(rep, path, rel):
    for i, t, raw, sec in body_lines(path):
        for m in re.finditer(";", t):
            with_exception(rep, "E", "semicolon", "%s:%d" % (rel, i), "reword: ...%s..." % t[max(0, m.start() - 30): m.end() + 30].strip(), raw)


def check_sentences(rep, path, rel, metrics):
    sents = sentences(path)
    for start, s, n, raw, sec in sents:
        if n > 40: with_exception(rep, "W", "long-sentence", "%s:%d" % (rel, start), "%d words: %s..." % (n, s[:70]), raw)
    by = {}
    for start, s, n, raw, sec in sents: by.setdefault(sec, []).append(n)
    for sec, ns in by.items():
        avg = sum(ns) / len(ns)
        if avg > 25 and len(ns) >= 3: rep.add("W", "avg-sentence", "%s [%s]" % (rel, sec), "%d sentences average %.1f words (target 20)" % (len(ns), avg))
    allw = [n for _, _, n, _, _ in sents]
    metrics.update(sentences=len(allw), mean_words=(sum(allw) / len(allw)) if allw else 0,
                   over_40=sum(1 for n in allw if n > 40), longest=max(allw) if allw else 0,
                   by_section={k: (len(v), sum(v) / len(v)) for k, v in by.items()})


def captions(path):
    text, out = read(path), []
    for m in re.finditer(r"\\caption\{", text):
        depth = 0
        for k in range(m.end() - 1, len(text)):
            if text[k] == "{": depth += 1
            elif text[k] == "}":
                depth -= 1
                if depth == 0:
                    line = text[:m.start()].count("\n") + 1
                    out.append((line, text[m.end():k], text.split("\n")[line - 1])); break
    return out


def check_captions(rep, path, rel):
    for line, body, raw in captions(path):
        t = STRIP_MATH.sub(" X ", STRIP_CMD.sub(" ", re.sub(r"(?<!\\)%.*", "", body)))
        pt = protect(t).strip()
        n = len(re.findall(r"[.!?](?=[\s\"'\)\}]|$)", pt)) + (0 if re.search(r"[.!?][\"'\)\}]*$", pt) else 1)
        w = len(t.split())
        if n > 2: with_exception(rep, "E", "caption", "%s:%d" % (rel, line), "caption has %d sentences (max 2)" % n, raw)
        if w > 60: with_exception(rep, "E", "caption", "%s:%d" % (rel, line), "caption has %d words (max 60)" % w, raw)


def check_abstract(rep, path, rel, metrics):
    text = read(path); m = re.search(r"\\begin\{abstract\}(.*?)\\end\{abstract\}", text, re.S)
    if not m: return
    t = STRIP_MATH.sub(" X ", STRIP_CMD.sub(" ", re.sub(r"(?<!\\)%.*", "", m.group(1))))
    t = re.sub(r"\\[A-Za-z]+\*?", " ", t); w = len(re.sub(r"[{}]", " ", t).split())
    metrics["abstract_words"] = w
    if w > 200: rep.add("E", "abstract", "%s:%d" % (rel, text[:m.start()].count("\n") + 1), "abstract has %d words (max 200)" % w)


def check_title(rep, path, rel, pdf):
    if not os.path.exists(pdf): return
    out = run(["pdftotext", "-layout", "-l", "1", pdf, "-"]) or ""
    n = 0
    for l in out.split("\n"):
        if "lamberti" in l.lower(): break
        if l.strip() and not re.fullmatch(r"\s*\d+\s*", l): n += 1   # skip review-mode line numbers
    if n > 2: rep.add("E", "title", rel + ":page1", "title renders on %d lines (max 2)" % n)


def check_abbreviation(rep, path, rel):
    seen = set(); rx = re.compile(r"(?<![\w\\-])([A-Z]{2,})(s?)(?![\w-])")
    for i, t, raw, sec in body_lines(path):
        for m in rx.finditer(t):
            tok = m.group(1)
            if tok in seen or tok in ABBR_ALLOW: continue
            seen.add(tok)
            if not (t[:m.start()].rstrip().endswith("(") and t[m.end():].lstrip().startswith(")")):
                with_exception(rep, "W", "abbreviation", "%s:%d" % (rel, i), "first use of %s is not written as \"long form (%s)\"" % (tok, tok), raw)


def check_term_order(rep, path, rel):
    lines = [(i, raw) for i, t, raw, sec in body_lines(path) if t.strip()]
    for term in TERMS:
        use = re.compile(r"(?<![\w-])%ss?(?![\w-])" % re.escape(term), re.I)
        dfn = re.compile(r"\\(textbf|emph)\{%ss?\}" % re.escape(term), re.I)
        fu = next(((i, raw) for i, raw in lines if use.search(STRIP_CMD.sub(" ", code(raw)))), None)
        fd = next((i for i, raw in lines if dfn.search(code(raw))), None)
        if fu and fd and fu[0] < fd:
            with_exception(rep, "W", "term-order", "%s:%d" % (rel, fu[0]), "\"%s\" used before its definition at line %d" % (term, fd), fu[1])


def check_repeated_numbers(rep, path, rel):
    found = {}
    rx = re.compile(r"(?<![\w.])([+\-\u2212]?\d+(?:\.\d+)?)\s*(?:\\%|%|\s*percentage points|\s*points)")
    for i, t, raw, sec in body_lines(path):
        for m in rx.finditer(code(raw)):
            v = m.group(1).replace("\u2212", "-")
            found.setdefault(v, {}).setdefault(sec, i)
    for v, secs in found.items():
        if len(secs) > 2:
            rep.add("W", "repeated-number", rel, "%s stated in %d sections: %s" % (v, len(secs), ", ".join("%s (l.%d)" % (s, l) for s, l in secs.items())))


def check_duplicates(rep, path, rel):
    seen = {}
    for start, s, n, raw, sec in sentences(path):
        if n < 8: continue
        k = re.sub(r"\s+", " ", re.sub(r"[^a-z ]+", "", s.lower())).strip()
        seen.setdefault(k, []).append(start)
    for k, ls in seen.items():
        if len(ls) > 1: rep.add("W", "duplicate", rel, "same sentence at lines %s: %s..." % (", ".join(map(str, ls)), k[:60]))


# ---- author's rules (FileMark round 1) ----------------------------------------
ALPHA = 0.05
EXPERIMENTS = ("main experiment", "decomposition experiment", "misplaced-anchor experiment", "contract-control experiment",
               "function-patch wave", "drift check", "task bank", "revision experiments")
PVAL = re.compile(r"(?<![A-Za-z\\])p(?:_H|_\{H\})?\s*(=|<|>|\\leq?|\\geq?)\s*(\d+(?:\.\d+)?)(?:\s*\\times\s*10\^\{?(-?\d+)\}?)?")
NULL_PHRASE = re.compile(r"evidence\s+to\s+reject\s+(?:the\s+null\s+hypothes[ie]s|\$H_0\$|\\\(H_0\\\))", re.I)
BARE_REJECT = re.compile(r"\breject(?:s|ed)?\s+(?:the\s+null\s+hypothes[ie]s|\$H_0\$)", re.I)
NEGATION = re.compile(r"\b(?:not|cannot|n't|no|none|neither)\b[^.;]{0,40}$", re.I)


def raw_sentences(path):
    """(start line, sentence) for body prose with math kept, so p-values stay readable."""
    out, buf, start = [], [], None
    def flush():
        nonlocal buf, start
        s = re.sub(r"\s+", " ", " ".join(buf)).strip()
        if s: out.append((start, s))
        buf, start = [], None
    for i, t, raw, sec in body_lines(path):
        if not t.strip():
            if buf: flush()
            continue
        c = re.sub(r"\\(?:cite[tp]?\*?|label|ref|eqref|url|texttt)(?:\[[^\]]*\])?\{[^{}]*\}", " ", code(raw))
        maths = []
        c = re.sub(r"\$[^$]*\$", lambda m: maths.append(m.group(0)) or "\x01%d\x01" % (len(maths) - 1), c)
        pt, pos = protect(c), 0
        for m in re.finditer(r"[.!?](?=[\s\"'\)\}]|$)", pt):
            if start is None: start = i
            buf.append(re.sub("\x01(\\d+)\x01", lambda k: maths[int(k.group(1))], pt[pos:m.end()]).replace("\x00", ".")); flush(); pos = m.end()
        rest = pt[pos:]
        if rest.strip():
            if start is None: start = i
            buf.append(re.sub("\x01(\\d+)\x01", lambda k: maths[int(k.group(1))], rest).replace("\x00", "."))
    if buf: flush()
    return out


def p_sides(sentence):
    """The decision sides ('reject', 'retain') that the sentence's p-values require."""
    sides = set()
    for m in PVAL.finditer(sentence):
        op, v = m.group(1), float(m.group(2)) * 10 ** int(m.group(3) or 0)
        if abs(v - ALPHA) < 1e-12 and op != "=": continue      # a statement of the threshold, not a result
        if op == "=": sides.add("reject" if v < ALPHA else "retain")
        elif op in ("<", "\\le", "\\leq") and v < ALPHA: sides.add("reject")
        elif op in (">", "\\ge", "\\geq") and v >= ALPHA: sides.add("retain")
    return sides


def check_pvalue_decision(rep, path, rel):
    raw_by_line = read(path).split("\n")
    for start, s in raw_sentences(path):
        for m in BARE_REJECT.finditer(s):
            if "evidence to" not in s[max(0, m.start() - 14):m.start()]:
                with_exception(rep, "E", "pvalue-decision", "%s:%d" % (rel, start),
                               "say \"have evidence to reject\", not \"%s\": %s..." % (m.group(0), s[:70]), raw_by_line[start - 1])
        need = p_sides(s)
        if not need: continue
        have = set()
        for m in NULL_PHRASE.finditer(s):
            have.add("retain" if NEGATION.search(s[:m.start()][-60:]) else "reject")
        for side in sorted(need - have):
            phrase = "we have evidence to reject the null hypothesis ..." if side == "reject" else "we do not have evidence to reject the null hypothesis ..."
            with_exception(rep, "E", "pvalue-decision", "%s:%d" % (rel, start),
                           "p-value %s alpha without \"%s\": %s..." % ("below" if side == "reject" else "at or above", phrase, s[:80]),
                           raw_by_line[start - 1])


def split_cells(row):
    cells, depth, cur = [], 0, []
    for ch in row:
        if ch == "{": depth += 1
        elif ch == "}": depth -= 1
        if ch == "&" and depth == 0 and (not cur or cur[-1] != "\\"):
            cells.append("".join(cur)); cur = []
        else:
            cur.append(ch)
    cells.append("".join(cur))
    return [c.strip() for c in cells]


def spec_columns(spec):
    """Column tokens of a tabular specification, each with its >{...} prefix."""
    spec = re.sub(r"\*\{(\d+)\}\{([^{}]*)\}", lambda m: m.group(2) * int(m.group(1)), spec)
    cols, k, pre = [], 0, ""
    while k < len(spec):
        ch = spec[k]
        if ch in "><@!":
            j, depth = k + 1, 0
            while j < len(spec):
                depth += spec[j] == "{"; depth -= spec[j] == "}"; j += 1
                if depth == 0: break
            if ch == ">": pre += spec[k:j]
            k = j; continue
        if ch in "lcr":
            cols.append(pre + ch); pre = ""
        elif ch in "pmb" and k + 1 < len(spec) and spec[k + 1] == "{":
            j = spec.index("}", k); cols.append(pre + spec[k:j + 1]); pre = ""; k = j
        k += 1
    return cols


MODEL = re.compile(r"claude|qwen|gemma|llama", re.I)
TIER_HI, TIER_LO = {"T4", "T5", "T6", "T4--T6"}, {"T1", "T2", "T3", "T1--T3"}


def tables(path):
    """(first line, caption raw, tabular spec, [(line, kind, text)]) for each table float."""
    lines = read(path).split("\n"); out, k = [], 0
    while k < len(lines):
        if re.match(r"\s*\\begin\{(?:table\*?|sidewaystable)\}", lines[k]):
            j = k
            while not re.match(r"\s*\\end\{(?:table\*?|sidewaystable)\}", lines[j]): j += 1
            body = lines[k:j + 1]
            cap = next((l for l in body if "\\caption{" in l), "")
            for t0, l in enumerate(body):
                m = re.search(r"\\begin\{tabular\}\{((?:[^{}]|\{(?:[^{}]|\{[^{}]*\})*\})*)\}", l)
                if not m: continue
                rows = []
                for t in range(t0 + 1, len(body)):
                    c = code(body[t]).strip()
                    if "\\end{tabular}" in c: break
                    if not c: continue
                    kind = "rule" if re.match(r"\\(toprule|midrule|bottomrule|cmidrule)", c) else "space" if c.startswith("\\addlinespace") else "row"
                    rows.append((k + t + 1, kind, c))
                out.append((k + 1, cap, m.group(1), rows))
            k = j
        k += 1
    return out


def check_tables(rep, path, rel):
    for first, cap, spec, rows in tables(path):
        loc = lambda n: "%s:%d" % (rel, n)
        head, data, seen_mid, gap, panel = [], [], False, None, 0
        for n, kind, c in rows:
            if kind == "rule":
                if c.startswith("\\midrule") or c.startswith("\\bottomrule"):
                    seen_mid = True; gap = "rule"
                elif seen_mid: gap = "rule"
                continue
            if kind == "space":
                gap = gap or "space"; continue
            shaded = c.startswith("\\rowcolor{tablegray}")
            cells = split_cells(re.sub(r"^\\rowcolor\{[^}]*\}\s*", "", re.sub(r"\\\\\s*(\[[^\]]*\])?\s*$", "", c)))
            if seen_mid and len(cells) == 1 and cells[0].startswith("\\multicolumn"):
                gap = "rule"; panel += 1; continue   # a panel heading spanning the table starts a new panel
            (data if seen_mid else head).append((n, cells, shaded, gap, panel)); gap = None
        # table-group, evaluated within each panel
        for pn in sorted(set(d[4] for d in data)):
            pdata = [d for d in data if d[4] == pn]
            keys, prev = [], None
            for n, cells, shaded, g, _ in pdata:
                k0 = cells[0] if cells and cells[0] else prev
                keys.append(k0); prev = k0
            sizes = {}
            for k0 in keys: sizes[k0] = sizes.get(k0, 0) + 1
            group = None
            if any(v > 1 for v in sizes.values()):
                group = keys
            elif pdata and all(MODEL.search(cells[0] or "") for _, cells, _, _, _ in pdata):
                fam = ["hosted" if re.search("claude", cells[0], re.I) else "local" for _, cells, _, _, _ in pdata]
                if len(set(fam)) > 1: group = fam
            if group:
                for a in range(1, len(pdata)):
                    n, cells, shaded, g, _ = pdata[a]
                    if g == "rule": continue
                    if group[a] != group[a - 1] and g != "space":
                        rep.add("E", "table-group", loc(n), "row starts a new group (%s) without \\addlinespace above it" % str(group[a])[:30])
                    elif group[a] == group[a - 1] and g == "space":
                        rep.add("W", "table-group", loc(n), "\\addlinespace inside the group %s" % str(group[a])[:30])
        # table-shade: tier rows
        for n, cells, shaded, g, _ in data:
            tier = next((x for x in cells[:2] if x in TIER_HI | TIER_LO), None)
            if tier in TIER_HI and not shaded:
                rep.add("E", "table-shade", loc(n), "%s row without \\rowcolor{tablegray}" % tier)
            if tier in TIER_LO and shaded:
                rep.add("E", "table-shade", loc(n), "%s row is shaded" % tier)
        # table-shade: tier columns
        cols = spec_columns(spec)
        for n, cells, shaded, g, _ in head:
            if sum(x in {"T1", "T2", "T3", "T4", "T5", "T6"} for x in cells) < 3 or len(cells) != len(cols): continue
            for x, col in zip(cells, cols):
                gray = "\\columncolor{tablegray}" in col
                if x in {"T4", "T5", "T6"} and not gray:
                    rep.add("E", "table-shade", loc(n), "column %s without \\columncolor{tablegray} in the column specification" % x)
                if x in {"T1", "T2", "T3"} and gray:
                    rep.add("E", "table-shade", loc(n), "column %s is shaded" % x)
        # table-sig: p-value columns from the last header row
        hdr = next((cells for n, cells, shaded, g, _ in reversed(head) if any(PCOL.match(c) for c in cells)), None)
        if hdr:
            pcols = [j for j, c in enumerate(hdr) if PCOL.match(c)]
            for n, cells, shaded, g, _ in data:
                if len(cells) != len(hdr): continue
                for j in pcols:
                    v = p_value(cells[j])
                    if v is None: continue
                    sig = v < ALPHA
                    est_col = j - 1 if j - 1 >= 0 and j - 1 not in pcols else None
                    p_mark = cells[j].startswith("\\sigp{")
                    e_mark = est_col is not None and re.match(r"\\(?:sig|good)(?:cii?)?\{", cells[est_col]) is not None
                    if sig and not p_mark:
                        rep.add("E", "table-sig", loc(n), "p = %g < 0.05 in column %d without \\sigp" % (v, j + 1))
                    if sig and est_col is not None and not e_mark:
                        rep.add("E", "table-sig", loc(n), "estimate before p = %g (column %d) without \\sig" % (v, est_col + 1))
                    if not sig and (p_mark or e_mark):
                        rep.add("E", "table-sig", loc(n), "p = %g >= 0.05 in column %d but marked significant" % (v, j + 1))


KIND_LOW, KIND_HIGH = re.compile(r"token|cost|second|time", re.I), re.compile(r"correct|point", re.I)
EST_CELL = re.compile(r"^(?:\\(?:sig|good|cii?|sigcii?|goodcii?)\{|\$|[-+]?\d+(?:\.\d+)?$|n/a$)")


def cell_kind(text):
    if KIND_HIGH.search(text): return "high"
    if KIND_LOW.search(text): return "low"
    return None


def est_sign(cell):
    c = re.sub(r"^\\(?:sig|good|cii?|sigcii?|goodcii?)\{", "", cell).replace("$", "")
    m = re.search(r"([-+]?)\s*(\d+(?:\.\d+)?)", c)
    if not m: return None
    if float(m.group(2)) == 0: return 0
    return -1 if m.group(1) == "-" else 1


def expand_header(cells):
    out = []
    for c in cells:
        m = re.match(r"\\multicolumn\{(\d+)\}\{[^}]*\}\{(.*)\}$", c, re.S)
        out += [m.group(2)] * int(m.group(1)) if m else [c]
    return out


def check_table_good(rep, path, rel):
    """Author's rule (round 3): underline (\\good, \\goodci) exactly the significant estimates whose
    direction favors FileMark's arm. Tables without p columns carry "% p:" comments per row."""
    raw = read(path).split("\n")
    for first, cap, spec, rows in tables(path):
        loc = lambda n: "%s:%d" % (rel, n)
        head, data, seen_mid, panel, pkind = [], [], False, 0, {}
        for n, kind, c in rows:
            if kind == "rule":
                if c.startswith("\\midrule") or c.startswith("\\bottomrule"): seen_mid = True
                continue
            if kind == "space": continue
            cells = split_cells(re.sub(r"^\\rowcolor\{[^}]*\}\s*", "", re.sub(r"\\\\\s*(\[[^\]]*\])?\s*$", "", c)))
            if seen_mid and len(cells) == 1 and cells[0].startswith("\\multicolumn"):
                panel += 1; pkind[panel] = cell_kind(cells[0]); continue
            (data if seen_mid else head).append((n, cells, panel))
        if not data: continue
        ncol = max(len(cells) for _, cells, _ in data)
        coltext = [""] * ncol
        for _, cells, _ in head:
            ex = expand_header(cells)
            for j, t in enumerate(ex[:ncol]): coltext[j] += " " + t
        hdr = next((cells for _, cells, _ in reversed(head) if any(PCOL.match(c) for c in cells)), None)
        pcols = [j for j, c in enumerate(hdr) if PCOL.match(c)] if hdr else []
        last = max(n for n, _, _ in data)
        marker, markers = "first", {}
        for ln in range(first, last + 1):
            m = re.match(r"\s*%\s*filemark:\s*(first|second)", raw[ln - 1])
            if m: marker = m.group(1)
            markers[ln] = marker
        for n, cells, pn in data:
            labels = []
            for c in cells:
                if EST_CELL.match(c): break
                labels.append(c)
            rkind = cell_kind(" ".join(labels))
            pairs = []                                  # (estimate column, p value)
            if pcols and len(cells) == len(hdr):
                for j in pcols:
                    if j - 1 >= 0 and j - 1 not in pcols: pairs.append((j - 1, p_value(cells[j])))
            else:
                m = re.search(r"%\s*p:\s*(.*)$", raw[n - 1])
                if not m: continue
                ps = [None if t == "n/a" else float(t) for t in m.group(1).split()]
                est = [j for j in range(len(labels), len(cells))]
                if len(ps) != len(est):
                    rep.add("W", "table-good", loc(n), "%d p-values in the comment for %d estimate cells" % (len(ps), len(est))); continue
                pairs = list(zip(est, ps))
            for j, p in pairs:
                cell = cells[j]
                good = re.match(r"\\good(?:cii?)?\{", cell) is not None
                sigm = re.match(r"\\sig(?:cii?)?\{", cell) is not None
                sig = p is not None and p < ALPHA
                if not sig:
                    if good: rep.add("E", "table-good", loc(n), "\\good on a cell without evidence (p = %s, column %d)" % (p, j + 1))
                    if sigm and not pcols: rep.add("E", "table-sig", loc(n), "p = %g >= 0.05 but marked significant (column %d)" % (p, j + 1))
                    continue
                if not (good or sigm):
                    if not pcols: rep.add("E", "table-sig", loc(n), "p = %g < 0.05 in column %d without \\sig or \\good" % (p, j + 1))
                    continue
                kind = rkind or pkind.get(pn) or cell_kind(coltext[j] if j < len(coltext) else "")
                sgn_ = est_sign(cell)
                if kind is None or not sgn_:
                    if good: rep.add("W", "table-good", loc(n), "\\good in column %d without a known direction" % (j + 1))
                    continue
                fav = (sgn_ < 0) if kind == "low" else (sgn_ > 0)
                if markers.get(n) == "second": fav = not fav
                if fav and not good: rep.add("E", "table-good", loc(n), "significant estimate in FileMark's favor without \\good (column %d)" % (j + 1))
                if good and not fav: rep.add("E", "table-good", loc(n), "\\good on an estimate that does not favor FileMark's arm (column %d)" % (j + 1))


def check_caption_experiment(rep, path, rel):
    text = read(path)
    for m in re.finditer(r"\\begin\{(figure\*?|table\*?|sidewaystable)\}(.*?)\\end\{\1\}", text, re.S):
        body = m.group(2)
        tab = re.search(r"\\begin\{tabular\}(.*?)\\end\{tabular\}", body, re.S)
        results = re.search(r"\\includegraphics(?:\[[^\]]*\])?\{fig_", body) or (
            tab and re.search(r"(?<![\w{])\d+\.\d+|\\%", re.sub(r"(?<!\\)%.*", "", tab.group(1))))
        if not results: continue
        c = re.search(r"\\caption\{", body)
        if not c: continue
        line = text[:m.start() + c.start()].count("\n") + 1
        cap = body[c.end(): body.find("\\label", c.end()) if "\\label" in body[c.end():] else len(body)]
        if not any(e in cap.lower() for e in EXPERIMENTS):
            with_exception(rep, "E", "caption-experiment", "%s:%d" % (rel, line),
                           "caption does not name its experiment (%s)" % ", ".join(EXPERIMENTS[:5]), text.split("\n")[line - 1])


PCOL = re.compile(r"^\$p(?:_H)?\$$")


def p_value(cell):
    """Numeric p-value of a table cell, or None (n/a, empty)."""
    c = re.sub(r"\\sigp\{(.*)\}$", r"\1", cell.strip())
    m = re.match(r"^\$?\s*(\d+(?:\.\d+)?)\s*(?:\\times\s*10\^\{(-?\d+)\})?\s*\$?$", c)
    if m: return float(m.group(1)) * 10 ** int(m.group(2) or 0)
    m = re.match(r"^\$?\s*<\s*10\^\{(-?\d+)\}\s*\$?$", c)        # "$<10^{-4}$": below that bound
    if m: return 0.99 * 10 ** int(m.group(1))
    return None


def units(lines):
    """Start line (1-based) of each section or subsection: the units of hypothesis-setup."""
    return [i for i, l in enumerate(lines, 1) if re.match(r"\s*\\(?:section|subsection|subsubsection)\*?\{", code(l))] + [len(lines) + 1]


def check_hypothesis_setup(rep, path, rel):
    lines = read(path).split("\n"); starts = units(lines)
    unit_of = lambda n: max([u for u in starts if u <= n], default=0)
    displays, labels = [], set()
    k = 0
    while k < len(lines):
        if re.match(r"\s*\\begin\{(align\*?|gather\*?|equation\*?)\}", lines[k]):
            j = k
            while j < len(lines) and not re.match(r"\s*\\end\{(align\*?|gather\*?|equation\*?)\}", lines[j]): j += 1
            body = "\n".join(lines[k:j + 1])
            if "H_0" in body or "H_1" in body:
                if not ("H_0" in body and "H_1" in body):
                    rep.add("E", "hypothesis-setup", "%s:%d" % (rel, k + 1), "a hypothesis display needs both H_0 and H_1")
                elif not re.search(r"H_0.*\\\\.*H_1|H_1.*\\\\.*H_0", body, re.S):
                    rep.add("E", "hypothesis-setup", "%s:%d" % (rel, k + 1), "H_0 and H_1 must be on separate lines")
                nxt = next((l for l in lines[j + 1:] if l.strip()), "")
                if not nxt.lstrip().startswith("where"):
                    rep.add("E", "hypothesis-setup", "%s:%d" % (rel, j + 1), "a hypothesis display must be followed by \"where\" defining its parameters")
                displays.append((k + 1, unit_of(k + 1)))
                labels.update(re.findall(r"\\label\{([^}]+)\}", body))
            k = j
        k += 1
    # round 7: a prose reference to a labelled display counts as the section's setup when it defines its parameters
    for i, l in enumerate(lines):
        c = code(l)
        refs = [m for m in re.finditer(r"\\(?:eqref|ref)\{([^}]+)\}", c) if m.group(1) in labels]
        if not refs: continue
        nxt = next((x for x in lines[i + 1:] if x.strip()), "")
        if re.search(r"\bwhere\b", c) or nxt.lstrip().startswith("where"):
            displays.append((i + 1, unit_of(i + 1)))
    for start, s in raw_sentences(path):
        if not p_sides(s): continue
        u = unit_of(start)
        if not any(d < start and du == u for d, du in displays):
            with_exception(rep, "E", "hypothesis-setup", "%s:%d" % (rel, start),
                           "p-value reported without an H_0/H_1 display earlier in this (sub)section: %s..." % s[:60], lines[start - 1])


RUNIN = re.compile(r"\\(?:emph|textbf|textit)\{[^{}]{1,60}\}\s*:|\((?:[1-9]|i|ii|iii|iv|v|vi)\)\s")


def check_inline_lists(rep, path, rel):
    raw = read(path).split("\n")
    for start, text, sec in paragraphs(path):
        n = len(RUNIN.findall(text))
        if n >= 3:
            with_exception(rep, "E", "inline-list", "%s:%d" % (rel, start),
                           "%d run-in list labels in one paragraph: use itemize or enumerate" % n, raw[start - 1])


def check_pvalue_density(rep, path, rel, main_max=3, app_max=4):
    """Author's rule (FileMark round 4): summarize results at a high level; the tables carry the
    per-model values. Counts p-values per prose paragraph (consecutive prose lines)."""
    para, start, in_app = [], None, False
    def flush():
        nonlocal para, start
        if para:
            n = sum(len(PVAL.findall(code(r))) for r in para)
            lim = app_max if in_app else main_max
            if n > lim:
                rep.add("W" if in_app else "E", "pvalue-density", "%s:%d" % (rel, start),
                        "%d p-values in one paragraph (max %d%s)" % (n, lim, " in appendices" if in_app else ""))
        para, start = [], None
    for i, t, raw, sec in body_lines(path):
        if re.search(r"\\appendix\b", code(raw)):
            flush(); in_app = True; continue
        if not t.strip():
            flush(); continue
        if start is None: start = i
        para.append(raw)
    flush()


def check_page_budget(rep, pdf, rel_pdf, metrics, cap=45):
    if not os.path.exists(pdf): return
    m = re.search(r"^Pages:\s+(\d+)", run(["pdfinfo", pdf]) or "", re.M)
    if not m: return
    total = int(m.group(1)); t = run(["pdftotext", "-layout", pdf, "-"]) or ""
    pages = t.split("\f")
    ref = next((k for k, pg in enumerate(pages, 1) if re.search(r"^\s*(?:\d+\s+)?REFERENCES\s*$", pg, re.M)), None)   # review mode prints line numbers
    aux = os.path.splitext(pdf)[0] + ".aux"
    app = [int(x) for x in re.findall(r"\\newlabel\{app:[^}]+\}\{\{[^}]*\}\{(\d+)\}", read(aux))] if os.path.exists(aux) else []
    if ref is None: return
    first_app = min(app) if app else total + 1
    wo = total - max(0, first_app - ref)
    metrics["pages_wo_bib"] = wo
    if wo > cap:
        rep.add("W", "page-budget", rel_pdf, "%d pages without the bibliography (cap %d)" % (wo, cap))


def check_table_scale(rep, log, rel_log, min_pt=7.0):
    if not os.path.exists(log): return
    for m in re.finditer(r"FITTABLE line (\d+): natural ([\d.]+)pt line ([\d.]+)pt font ([\d.]+) ?pt", read(log)):
        n, nat, lw, f = int(m.group(1)), float(m.group(2)), float(m.group(3)), float(m.group(4))
        eff = f * min(1.0, lw / nat)
        if eff < min_pt:
            rep.add("E", "table-scale", "%s (table ending at source line %d)" % (rel_log, n), "table text prints at %.1f pt (< %.0f pt)" % (eff, min_pt))


def check_shade_render(rep, path, pdf, rel_pdf):
    """Every shaded table's page shows the tablegray value when rendered."""
    if not os.path.exists(pdf): return
    text = read(path)
    g = re.search(r"\\definecolor\{tablegray\}\{gray\}\{([\d.]+)\}", text)
    if not g: return
    level = round(255 * float(g.group(1)))
    floats = list(re.finditer(r"\\begin\{(table\*?|sidewaystable)\}(.*?)\\end\{\1\}", text, re.S))
    import tempfile
    # table number and page from the .aux file (captions use a non-breaking space, and a
    # sideways caption is rotated, so the PDF text is not a reliable index)
    aux = os.path.splitext(pdf)[0] + ".aux"
    labels = {m.group(1): (m.group(2), int(m.group(3))) for m in
              re.finditer(r"\\newlabel\{([^}]+)\}\{\{([^}]*)\}\{(\d+)\}", read(aux))} if os.path.exists(aux) else {}
    for m in floats:
        if "tablegray" not in m.group(2): continue
        lab = re.search(r"\\label\{([^}]+)\}", m.group(2))
        if not lab or lab.group(1) not in labels:
            rep.add("W", "table-shade", rel_pdf, "shaded table without a label in the .aux; render not checked"); continue
        k, page = labels[lab.group(1)]
        with tempfile.TemporaryDirectory() as d:
            run(["pdftoppm", "-r", "60", "-gray", "-f", str(page), "-l", str(page), pdf, os.path.join(d, "p")])
            files = [f for f in os.listdir(d) if f.endswith(".pgm")]
            if not files: continue
            data = open(os.path.join(d, files[0]), "rb").read()
            parts = data.split(b"\n", 3)                 # P5, size, maxval, pixels
            px = parts[3] if len(parts) > 3 else b""
            hits = sum(1 for b in px if abs(b - level) <= 3)
        if hits < 200:
            rep.add("E", "table-shade", "%s:page%d" % (rel_pdf, page), "Table %s is shaded in the source but shows only %d pixels of gray %d" % (k, hits, level))


# ---- build checks -----------------------------------------------------------
def run(cmd):
    try: return subprocess.run(cmd, capture_output=True, text=True).stdout
    except FileNotFoundError: return None


def check_log(rep, log, rel_log):
    if not os.path.exists(log):
        rep.add("E", "compile", rel_log, "no log file; build first"); return
    t = read(log)
    for m in re.finditer(r"^! (.+)$", t, re.M): rep.add("E", "compile", rel_log, m.group(1).strip())
    for m in re.finditer(r"LaTeX Warning: Reference `([^']+)' on page (\d+) undefined", t): rep.add("E", "undefined-ref", rel_log, "\\ref{%s} (page %s)" % m.groups())
    for m in re.finditer(r"LaTeX Warning: Citation `([^']+)' on page (\d+) undefined", t): rep.add("E", "undefined-cite", rel_log, "\\cite{%s} (page %s)" % m.groups())
    for m in re.finditer(r"LaTeX Warning: Label `([^']+)' multiply defined", t): rep.add("E", "multiply-defined", rel_log, m.group(1))
    for m in re.finditer(r"^Overfull \\hbox \(([\d.]+)pt too wide\) (?:in paragraph|detected) at lines? (\d+)", t, re.M): rep.add("W", "overfull", rel_log, "%spt at line %s" % m.groups())
    for m in re.finditer(r"LaTeX Warning: Float too large for page by ([^ ]+)", t): rep.add("W", "float", rel_log, "float too large by %s" % m.group(1))


# BibTeX warnings that are correct for the entry, with the reason (reported as exceptions)
BIBTEX_OK = {"page numbers missing in both pages and numpages fields in jimenez_swebench_2024":
             "ICLR proceedings have no page numbers",
             "no number and no volume in chen_frugalgpt_2024": "TMLR articles have no volume or issue",
             "page numbers missing in both pages and numpages fields in chen_frugalgpt_2024": "TMLR articles have no page numbers"}


def check_bib(rep, blg, rel_blg):
    if os.path.exists(blg):
        for line in read(blg).split("\n"):
            if line.startswith("Warning--") or line.startswith("I couldn't"):
                ok = BIBTEX_OK.get(line.strip()[len("Warning--"):])
                rep.add("X", "bibtex", rel_blg, "%s [exception: %s]" % (line.strip(), ok)) if ok else rep.add("E", "bibtex", rel_blg, line.strip())


def check_refs_and_files(rep, path, rel, bibfile):
    text = read(path)
    labels = set(re.findall(r"\\label\{([^}]+)\}", text)); refs = set(re.findall(r"\\ref\{([^}]+)\}", text))
    for lab in sorted(labels - refs):
        if lab.startswith(("fig:", "tab:")): rep.add("W", "unreferenced", rel, "label `%s' is never referenced" % lab)
    keys = set(m.group(1).strip() for m in re.finditer(r"^@\w+\s*\{\s*([^,\s]+)\s*,", read(bibfile), re.M)) if os.path.exists(bibfile) else set()
    for m in re.finditer(r"\\cite[tp]?\*?(?:\[[^\]]*\])?\{([^}]+)\}", text):
        for k in m.group(1).split(","):
            if keys and k.strip() not in keys: rep.add("E", "cite-key", rel, "\\cite{%s} not in %s" % (k.strip(), os.path.basename(bibfile)))
    for m in re.finditer(r"\\(?:input|VerbatimInput(?:\[[^\]]*\])?)\{([^}]+)\}", text):
        tgt = m.group(1)
        if not any(os.path.exists(os.path.join(ROOT, p)) for p in (tgt, tgt + ".tex")): rep.add("E", "missing-file", rel, "%s not found" % tgt)
    for m in re.finditer(r"\\begin\{(figure\*?)\}(.*?)\\end\{\1\}", text, re.S):
        if "\\Description" not in m.group(2): rep.add("W", "figure", "%s:%d" % (rel, text[:m.start()].count("\n") + 1), "figure without \\Description")
    for i, line in enumerate(text.split("\n"), 1):
        for needle in ("TODO", "FIXME", "??"):
            if needle in code(line): rep.add("W", "text", "%s:%d" % (rel, i), "\"%s\"" % needle)


def check_pdf(rep, pdf, rel_pdf, metrics):
    if not os.path.exists(pdf): rep.add("E", "compile", rel_pdf, "no PDF"); return
    m = re.search(r"^Pages:\s+(\d+)", run(["pdfinfo", pdf]) or "", re.M); metrics["pages"] = int(m.group(1)) if m else 0
    t = run(["pdftotext", "-layout", pdf, "-"])
    if t is not None:
        for pno, page in enumerate(t.split("\f"), 1):
            if "??" in page or "[?]" in page: rep.add("E", "pdf-text", "%s:page%d" % (rel_pdf, pno), "\"??\" or \"[?]\" in rendered text")


def main():
    global SKIP_ENV
    ap = argparse.ArgumentParser(description="TOSEM manuscript checks")
    ap.add_argument("--tex", default="tosem_main_r1.tex")
    ap.add_argument("--bib", default=None, help="default: the file named by \\bibliography{} in the .tex, else main.bib")
    ap.add_argument("--metrics-only", action="store_true", help="print writing metrics only (for a baseline)")
    ap.add_argument("--only", default=None, help="comma-separated rule names to run without the build checks "
                    "(for example pvalue-decision for the response letter)")
    ap.add_argument("--letter", action="store_true", help="a response or cover letter: prose rules only, "
                    "referee quotes and centered blocks skipped, list items checked")
    a = ap.parse_args()
    if a.letter:
        SKIP_ENV = tuple(e for e in SKIP_ENV if e != "enumerate") + ("quote", "center")
        path = os.path.join(ROOT, a.tex); rel = a.tex; rep, metrics = Report(), {}
        check_sentences(rep, path, rel, metrics); check_dash(rep, path, rel); check_semicolon(rep, path, rel)
        check_abbreviation(rep, path, rel); check_duplicates(rep, path, rel); check_pvalue_decision(rep, path, rel)
        check_inline_lists(rep, path, rel); check_pvalue_density(rep, path, rel)
        rows = sorted(set(rep.rows), key=lambda r: ({"E": 0, "W": 1, "X": 2}[r[0]], r[1], r[2]))
        for lv, ck, loc, msg in rows: print("%s  %-14s  %s  %s" % (lv, ck, loc, msg))
        print("sentences %d | mean words %.1f | over 40 words %d | longest %d" % (
            metrics.get("sentences", 0), metrics.get("mean_words", 0), metrics.get("over_40", 0), metrics.get("longest", 0)))
        n_e = sum(1 for r in rows if r[0] == "E")
        print("LETTER %s: %s" % (rel, "OK" if n_e == 0 else "FAIL (E %d)" % n_e))
        return 1 if n_e else 0
    if a.only:
        path = os.path.join(ROOT, a.tex); rep = Report(); rules = set(a.only.split(","))
        table = {"pvalue-decision": check_pvalue_decision, "table-group": check_tables, "table-shade": check_tables,
                 "table-sig": check_tables, "table-good": check_table_good, "caption-experiment": check_caption_experiment, "dash": check_dash,
                 "semicolon": check_semicolon, "caption": check_captions, "hypothesis-setup": check_hypothesis_setup,
                 "inline-list": check_inline_lists, "pvalue-density": check_pvalue_density}
        for fn in {table[r] for r in rules}: fn(rep, path, a.tex)
        rows = sorted(r for r in set(rep.rows) if r[1] in rules)
        for lv, ck, loc, msg in rows: print("%s  %s  %s  %s" % (lv, ck, loc, msg))
        n_e = sum(1 for r in rows if r[0] == "E")
        print("%s: %s" % (a.only, "OK" if n_e == 0 else "FAIL (E %d)" % n_e))
        return 1 if n_e else 0
    path = os.path.join(ROOT, a.tex); base = os.path.splitext(path)[0]; rel = a.tex
    if a.bib is None:
        b = re.search(r"^\\bibliography\{([^}]+)\}", read(path), re.M)
        a.bib = (b.group(1).strip() + ".bib") if b else "main.bib"
    rep, metrics = Report(), {}
    check_sentences(rep, path, rel, metrics); check_abstract(rep, path, rel, metrics)
    if not a.metrics_only:
        check_log(rep, base + ".log", os.path.basename(base) + ".log"); check_bib(rep, base + ".blg", os.path.basename(base) + ".blg")
        check_refs_and_files(rep, path, rel, os.path.join(ROOT, a.bib)); check_pdf(rep, base + ".pdf", os.path.basename(base) + ".pdf", metrics)
        check_title(rep, path, rel, base + ".pdf")
    check_dash(rep, path, rel); check_semicolon(rep, path, rel); check_captions(rep, path, rel)
    check_abbreviation(rep, path, rel); check_term_order(rep, path, rel); check_repeated_numbers(rep, path, rel); check_duplicates(rep, path, rel)
    check_pvalue_decision(rep, path, rel); check_tables(rep, path, rel); check_table_good(rep, path, rel); check_caption_experiment(rep, path, rel)
    check_hypothesis_setup(rep, path, rel); check_inline_lists(rep, path, rel); check_pvalue_density(rep, path, rel)
    if not a.metrics_only:
        check_table_scale(rep, base + ".log", os.path.basename(base) + ".log")
        check_page_budget(rep, base + ".pdf", os.path.basename(base) + ".pdf", metrics)
        check_shade_render(rep, path, base + ".pdf", os.path.basename(base) + ".pdf")
    rows = sorted(set(rep.rows), key=lambda r: ({"E": 0, "W": 1, "X": 2}[r[0]], r[1], r[2]))
    counts = {k: sum(1 for r in rows if r[1] == k) for k in sorted(set(r[1] for r in rows))}
    if a.metrics_only:
        print("metrics for %s" % rel)
    else:
        w = max([len(r[1]) for r in rows] + [10])
        for lv, ck, loc, msg in rows: print("%s  %-*s  %s  %s" % (lv, w, ck, loc, msg))
    print("sentences %d | mean words %.1f | over 40 words %d | longest %d | abstract words %s | pages %s | pages without bibliography %s" % (
        metrics.get("sentences", 0), metrics.get("mean_words", 0), metrics.get("over_40", 0), metrics.get("longest", 0),
        metrics.get("abstract_words", "?"), metrics.get("pages", "?"), metrics.get("pages_wo_bib", "?")))
    print("counts by check: " + ", ".join("%s %d" % kv for kv in counts.items()))
    n_e = sum(1 for r in rows if r[0] == "E")
    if not a.metrics_only: print("BUILD: OK" if n_e == 0 else "BUILD: FAIL (E %d)" % n_e)
    return 1 if (n_e and not a.metrics_only) else 0


if __name__ == "__main__":
    sys.exit(main())
