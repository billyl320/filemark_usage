# Feedback: tikz_workflow.tex
File: `/home/billy/Documents/Projects/research/filemark_usage/paper/tikz_workflow.tex`
Exported: 2026-07-03 19:47:28

---

## Comment 1 (lines 3–53)

**Selected text:**
```
begin{tikzpicture}[
    font=\scriptsize,
    >={Stealth[length=2mm]},
    node distance=4mm and 6mm,
    box/.style={draw, rounded corners=2pt, align=center, inner sep=3pt,
                minimum height=7mm, fill=gray!5, text width=20mm},
    data/.style={box, fill=blue!6},
    arm/.style={box, fill=green!8, text width=22mm},
    model/.style={box, fill=orange!8, text width=24mm},
    score/.style={box, fill=red!6},
    outp/.style={box, fill=gray!12},
    arr/.style={->, thick, gray!60!black}
  ]

  % generation
  \node[box] (tmpl) {Parametric templates\\(T1--T6, 6 tiers)};
  \node[data, right=of tmpl] (tasks) {Task instances\\\texttt{seed.R}+\texttt{changes.json}};

  % two arms (content-matched)
  \node[arm, right=14mm of tasks, yshift=8mm] (trt) {TREATMENT\\\texttt{feedback.md}\\(line-anchored)};
  \node[arm, right=14mm of tasks, yshift=-8mm] (ctl) {CONTROL\\\texttt{prompt\_control.txt}\\(holistic)};

  % models
  \node[model, right=10mm of trt, yshift=-8mm] (models) {7 models\\Ollama $\times$5\\Claude $\times$2};

  % output contract
  \node[outp, right=of models] (gen) {Output:\\full rewrite (T1--T3)\\function-patch (T4--T6)};

  % validation + scoring
  \node[score, below=10mm of gen] (val) {Sandboxed run\\+ graded \texttt{validate.R}};
  \node[score, left=of val] (metrics) {run\_status\\partial score\\output tokens};

  % analysis + outputs
  \node[box, left=of metrics] (analysis) {Base-R analysis\\McNemar / \texttt{lm}\\arm$\times$tier};
  \node[outp, left=of analysis] (paper) {Tables, figures,\\IEEE paper};

  % edges
  \draw[arr] (tmpl) -- (tasks);
  \draw[arr] (tasks.east) -- (trt.west);
  \draw[arr] (tasks.east) -- (ctl.west);
  \draw[arr] (trt.east) -- (models.west);
  \draw[arr] (ctl.east) -- (models.west);
  \draw[arr] (models) -- (gen);
  \draw[arr] (gen) -- (val);
  \draw[arr] (val) -- (metrics);
  \draw[arr] (metrics) -- (analysis);
  \draw[arr] (analysis) -- (paper);

  % brace note: content parity
  \node[below=1mm of ctl, text width=30mm, align=center, gray!50!black] {\itshape both arms from the same \texttt{changes.json}};
\end{tikzpicture}
```

**Feedback:** this is difficult to see/read.  the text is too small and is not boldened.  make sure it is clearly visable.

---

