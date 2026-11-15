#!/usr/bin/env python3
"""check_figures.py: Cleveland's graph-construction rules for the manuscript revision's data
figures, adapted from orchestration/paper/tools/check_figures.py. The FileMark figures
are all drawn by one script (filemark_usage/R/figures.R), so it is split into device
segments (a png( or open_png( call through its dev.off()), and each segment is checked
against the figure that includes its PNG in the manuscript.

Rules (W unless marked E; a "# cleveland: <reason>" comment on the offending line records
an intentional exception, reported as X with the reason):
  fig-text-size    E base text and the smallest cex text, after scaling to the printed
                     width, are at least 7 pt
  fig-super-title    no mtext(..., outer = TRUE): the caption carries the title
  fig-key-in-data    legend( follows a plot.new() key panel, not a data plot
  fig-scales         multi-panel segments use one literal ylim tuple, or record why not
  fig-rotated-text   no srt = in text( / axis( / mtext( calls
  fig-bars           barplot( only with a recorded reason
  fig-reference-line an abline(h|v = value) that is not a grid line is labelled within
                     five lines
  fig-symbol-size    points( with cex >= 1.4, lines( with lwd >= 2
  fig-fill           a proportion panel does not reserve headroom (ylim upper > 1.06)
  fig-unused         a PNG the script draws but the manuscript does not include (a repository-
                     only figure records its reason on the drawing line)
  fig-direction    E every data figure says which direction of its outcome axes is better:
                     its code (with the body of a figure wrapper and of the helpers it
                     calls) contains the words "better" and "worse" (author, FileMark
                     round 1, 2026-10-22); a descriptive figure records its exception

  ~/.local/bin/uv run --no-project python tools/check_figures.py [--tex tosem_main_r1.tex]
"""
import argparse
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SCRIPT = os.path.normpath(os.path.join(ROOT, "..", "filemark_usage", "R", "figures.R"))
PLOTS = os.path.join(ROOT, "plots")
TEXTWIDTH_IN = 395.8225 / 72.27     # acmsmall text block (pdflatex \the\textwidth)
MIN_PT = 7.0
EXC = re.compile(r"#\s*cleveland:\s*(.*)$")


def read(path):
    with open(path, encoding="utf-8", errors="replace") as fh:
        return fh.read()


def rel(path):
    return os.path.relpath(path, ROOT)


def code(line):
    """R code part of a line (before a # that is not inside a string)."""
    out, q = [], None
    for ch in line:
        if q:
            out.append(ch)
            if ch == q:
                q = None
        elif ch in "\"'":
            q = ch
            out.append(ch)
        elif ch == "#":
            break
        else:
            out.append(ch)
    return "".join(out)


def png_size(path):
    with open(path, "rb") as fh:
        head = fh.read(24)
    if head[:8] != b"\x89PNG\r\n\x1a\n":
        return None
    return struct.unpack(">II", head[16:24])


def included(tex):
    """{png file: (printed width in inches, caption)} for every \\includegraphics."""
    out = {}
    for m in re.finditer(r"\\begin\{(figure\*?)\}(.*?)\\end\{\1\}", tex, re.S):
        body = m.group(2)
        g = re.search(r"\\includegraphics(?:\[([^\]]*)\])?\{([^}]+)\}", body)
        if not g:
            continue
        wm = re.search(r"width\s*=\s*([\d.]*)\s*\\(textwidth|linewidth|columnwidth)", g.group(1) or "")
        width = (float(wm.group(1)) if wm and wm.group(1) else 1.0) * TEXTWIDTH_IN if wm else None
        c = re.search(r"\\caption\{(.*?)\}\s*\n", body, re.S)
        out[os.path.basename(g.group(2))] = (width, c.group(1) if c else "")
    return out


def segments(lines, codes):
    """(png name, first line, last line) for each device segment of the script. A segment
    starts at any call whose first argument is a literal .png file name (png(, open_png(,
    open_fig(, or a figure wrapper such as arm_fig() and ends at its dev.off() or where the
    next figure starts (a wrapper call that draws inside a function)."""
    segs, start, name = [], None, None
    for i, c in enumerate(codes):
        m = re.search(r"(?<![\w.])([A-Za-z_][\w.]*)\(\s*(?:file\.path\([^,]+,\s*)?\"([^\"]+\.png)\"", c)
        if m and not re.search(r"<-\s*function", c):
            if start is not None:
                segs.append((name, start, i - 1))
            start, name = i, m.group(2)
        if start is not None and re.search(r"\bdev\.off\(\)", c):
            segs.append((name, start, i))
            start, name = None, None
    if start is not None:
        segs.append((name, start, len(codes) - 1))
    return segs


def functions(codes):
    """{name: (first line, last line)} for each top-level `name <- function(` definition."""
    out = {}
    for i, c in enumerate(codes):
        m = re.match(r"\s*([A-Za-z_][\w.]*)\s*<-\s*function\s*\(", c)
        if not m:
            continue
        depth, j = 0, i
        while j < len(codes):
            depth += codes[j].count("{") - codes[j].count("}")
            if depth <= 0 and "{" in "".join(codes[i: j + 1]):
                break
            j += 1
        out[m.group(1)] = (i, j)
    return out


def main():
    ap = argparse.ArgumentParser(description="Cleveland rules for the manuscript's data figures")
    ap.add_argument("--tex", default="tosem_main_r1.tex")
    ap.add_argument("--script", default=SCRIPT)
    a = ap.parse_args()
    rows = []

    def emit(level, check, loc, msg, line=""):
        e = EXC.search(line)
        rows.append(("X", check, loc, "%s [exception: %s]" % (msg, e.group(1).strip())) if e else (level, check, loc, msg))

    lines = read(a.script).split("\n")
    codes = [code(l) for l in lines]
    inc = included(read(os.path.join(ROOT, a.tex)))
    # defaults of the script's open_png() helper
    dflt = {"w": None, "h": None, "res": 150.0, "pointsize": 12.0}
    for i, c in enumerate(codes):
        if re.search(r"open_\w+\s*<-\s*function", c):
            for k in ("w", "h"):
                m = re.search(r"\b%s\s*=\s*(\d+)" % k, c)
                if m:
                    dflt[k] = int(m.group(1))
            body = " ".join(codes[i: i + 4])
            for k in ("res", "pointsize"):
                m = re.search(r"\b%s\s*=\s*(\d+)" % k, body)
                if m:
                    dflt[k] = float(m.group(1))
    segs = segments(lines, codes)
    funs = functions(codes)
    for name, s, e in segs:
        idx = list(range(s, e + 1))
        # a figure wrapper (effect_fig("x.png", ...)) draws in its body: check that code too
        m = re.search(r"(?<![\w.])([A-Za-z_][\w.]*)\(\s*\"[^\"]+\.png\"", codes[s])
        if m and m.group(1) in funs:
            f0, f1 = funs[m.group(1)]
            idx += list(range(f0, f1 + 1))
        seg = [codes[k] for k in idx]
        called = set(re.findall(r"(?<![\w.])([A-Za-z_][\w.]*)\(", " ".join(seg)))
        helper = " ".join(" ".join(codes[a: b + 1]) for f, (a, b) in funs.items() if f in called)
        alltext = " ".join(seg) + " " + helper
        if name in inc and not (re.search(r"better", alltext) and re.search(r"worse", alltext)):
            emit("E", "fig-direction", "%s:%d" % (rel(a.script), s + 1),
                 "%s: no \"better\"/\"worse\" direction label on its outcome axes" % name, lines[s])
        loc0 = "%s:%d" % (rel(a.script), s + 1)
        head = " ".join(codes[s: s + 3])
        res = float(re.search(r"\bres\s*=\s*(\d+)", head).group(1)) if re.search(r"\bres\s*=\s*(\d+)", head) else dflt["res"]
        ps = float(re.search(r"\bpointsize\s*=\s*(\d+)", head).group(1)) if re.search(r"\bpointsize\s*=\s*(\d+)", head) else dflt["pointsize"]
        if name not in inc:
            emit("W", "fig-unused", loc0, "%s is drawn but not included in %s" % (name, a.tex), lines[s])
        else:
            width_in, cap = inc[name]
            pngpath = os.path.join(PLOTS, name)
            size = png_size(pngpath) if os.path.exists(pngpath) else None
            px = size[0] if size else None
            if width_in and px:
                scale = width_in * res / px
                # text sizes only: cex.axis/cex.lab/cex.main anywhere, and plain cex in text(),
                # mtext(), and legend() calls (a plain cex in points() or plot() sizes symbols)
                cexes = [float(x) for c in seg for x in re.findall(r"\bcex\.\w+\s*=\s*([\d.]+)", c)]
                cexes += [float(x) for c in seg if re.search(r"(?<![\w.])(text|mtext|legend)\(", c)
                          for x in re.findall(r"\bcex\s*=\s*([\d.]+)", c)]
                small = min([1.0] + [x for x in cexes if x < 1.0])
                base, low = ps * scale, ps * small * scale
                if low < MIN_PT:
                    emit("E", "fig-text-size", loc0, "%s: base text %.1f pt, smallest (cex %.2f) %.1f pt (< %.0f pt); pointsize %d, %d px printed at %.2f in"
                         % (name, base, small, low, MIN_PT, ps, px, width_in))
            elif not px:
                emit("W", "fig-text-size", loc0, "%s not found in plots/; size not checked" % name)
        multi = any(("mfrow" in c or "layout(" in c) for c in seg)
        ylims, last = [], None
        for j, c in enumerate(seg):
            i = idx[j] + 1
            raw = lines[idx[j]]
            loc = "%s:%d" % (rel(a.script), i)
            if re.search(r"\bmtext\(", c) and re.search(r"outer\s*=\s*TRUE", c):
                emit("W", "fig-super-title", loc, "outer title in the figure; the caption carries it", raw)
            if re.search(r"\bplot\.new\(\)", c):
                last = "key"
            elif re.search(r"(?<![\w.])(plot|barplot|dotchart|hist|boxplot|matplot)\(", c):
                last = "data"
            if re.search(r"(?<![\w.])legend\(", c) and last != "key":
                emit("W", "fig-key-in-data", loc, "legend() drawn inside a data panel; put keys in a plot.new() strip", raw)
            m = re.search(r"ylim\s*=\s*c\(([^()]*)\)", c)
            if m:
                tup = re.sub(r"\s+", "", m.group(1))
                ylims.append((loc, raw, tup))
                try:
                    up = float(tup.split(",")[-1])
                except ValueError:
                    up = None
                window = " ".join(seg[j: j + 4])
                if up is not None and up > 1.06 and re.search(r"(lab|names\.arg)\s*=\s*\"[^\"]*(score|fraction|rate|correct|share)", window, re.I):
                    emit("W", "fig-fill", loc, "ylim upper bound %s on a proportion panel reserves headroom" % up, raw)
            if re.search(r"\bsrt\s*=", c) and re.search(r"(?<![\w.])(text|axis|mtext)\(", " ".join(seg[max(0, j - 2): j + 1])):
                emit("W", "fig-rotated-text", loc, "rotated text (srt); use horizontal labels", raw)
            if re.search(r"(?<![\w.])barplot\(", c):
                emit("W", "fig-bars", loc, "barplot(); a dot plot shows the same values with less ink", raw)
            m = re.search(r"abline\(\s*([hv])\s*=\s*([^,)]+)", c)
            if m and not re.search(r"gr[ae]y8\d", c) and not re.search(r"axTicks|pretty\(|seq\(", c):
                if not re.search(r"(?<![\w.])(text|mtext)\(", "\n".join(seg[j: j + 5])):
                    emit("W", "fig-reference-line", loc, "reference line abline(%s = %s) has no label within five lines" % (m.group(1), m.group(2).strip()), raw)
            if re.search(r"(?<![\w.])points\(", c):
                m2 = re.search(r"\bcex\s*=\s*([\d.]+)", c)
                if (m2 and float(m2.group(1)) < 1.4) or not m2:
                    emit("W", "fig-symbol-size", loc, "points() with cex %s (< 1.4)" % (m2.group(1) if m2 else "default 1"), raw)
            if re.search(r"(?<![\w.])lines\(", c):
                m2 = re.search(r"\blwd\s*=\s*([\d.]+)", c)
                if (m2 and float(m2.group(1)) < 2) or not m2:
                    emit("W", "fig-symbol-size", loc, "lines() with lwd %s (< 2)" % (m2.group(1) if m2 else "default 1"), raw)
        if multi and ylims:
            for loc, raw, tup in ylims[1:]:
                if tup != ylims[0][2]:
                    emit("W", "fig-scales", loc, "ylim c(%s) differs from the first panel's c(%s)" % (tup, ylims[0][2]), raw)
    for name in sorted(set(inc) - set(n for n, _, _ in segs)):
        emit("W", "fig-unused", a.tex, "%s is included but not drawn by %s" % (name, rel(a.script)))
    order = {"E": 0, "W": 1, "X": 2}
    for level, check, loc, msg in sorted(rows, key=lambda r: (order[r[0]], r[1], r[2])):
        print("%s  %-18s  %s  %s" % (level, check, loc, msg))
    ne = sum(r[0] == "E" for r in rows)
    print("figure segments %d | E %d | W %d | recorded exceptions %d" % (len(segs), ne, sum(r[0] == "W" for r in rows), sum(r[0] == "X" for r in rows)))
    return 1 if ne else 0


if __name__ == "__main__":
    sys.exit(main())
