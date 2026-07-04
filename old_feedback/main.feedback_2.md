# Feedback: main.tex
File: `/home/billy/Documents/Projects/research/filemark_usage/paper/main.tex`
Exported: 2026-07-03 22:20:26

---

## Comment 1 (lines 27–28)

**Selected text:**
```
Line-Anchored Feedback Improves the Correctness and Token Efficiency of AI-Assisted Code Editing:\\
A Controlled Study of FileMark Across Local and Frontier Models
```

**Feedback:** This title is too long.  it needs to be shorter while still remaining relevant and optimized for seo and generative ai search.

---

## Comment 2 (lines 43–46)

**Selected text:**
```
\begin{abstract}
Generative artificial intelligence (AI) is increasingly used to edit and repair source code, yet little is known about how the \emph{form} in which feedback is delivered affects the outcome. We present a controlled, fully reproducible experiment comparing two ways of delivering the \emph{same} requested code changes to a generative model: a holistic plain prompt (control) versus a structured, line-anchored Markdown export produced by FileMark (treatment), a VS Code extension that records pull-request-style inline comments on any file. Because both arms are derived from a single canonical change list, the only manipulated factor is the delivery format. Using a paired design over 36 base-R model-building tasks spanning six file-size tiers (under 10 to over 1{,}000 lines), seven models (five local open-weight models served by Ollama and two hosted Claude models), and 13 replicates per cell (6{,}552 runs), we measure correctness and generation-token cost. FileMark improved pooled binary correctness from 0.638 to 0.709 (McNemar $p \approx 10^{-37}$), with the largest gains for local models on files of 100--500 lines (partial-credit score 0.674 to 0.865). Critically, the benefit is two-dimensional: for frontier models already at a correctness ceiling, line-anchored feedback instead reduced generation tokens by 22\% (Claude Opus) to 35\% (Claude Sonnet), reaching 36--57\% savings on files of 100 lines or more, and five of seven models generated significantly fewer tokens overall. Targeted, line-anchored feedback therefore improves what weaker models get \emph{right} and what stronger models \emph{spend}. All code, tasks, model outputs, and analyses are released for reproduction.
\end{abstract}
```

**Feedback:** the abstract needs to be shorter and more too the point.

---

## Comment 3 (line 79)

**Selected text:**
```
\textbf{size tiers} by lines of code: T1 ($<$10), T2 (
```

**Feedback:** these 6 tiers need to be put in a table for easy reference.

---

## Comment 4 (lines 85–86)

**Selected text:**
```
We evaluate five local open-weight models served by Ollama --- \texttt{qwen2.5-coder:14b}, \texttt{qwen3-coder:30b}, \texttt{llama3.1} (8B), \texttt{gemma3:27b}, and \texttt{gemma4:26b} --- and two hosted frontier models, Claude Sonnet and Claude Opus, invoked through the Claude Code command-line interface (model aliases \texttt{sonnet} and \texttt{opus}, accessed June--July 2026). Local generation used temperature 0.4 with a fixed per-replicate seed.
```

**Feedback:** this info can be put in a table.

---

## Comment 5 (lines 91–92)

**Selected text:**
```
A pilot covering every tier and model estimated effect sizes and within-cell variance. Power analyses at $\alpha = 0.05$ and power $0.80$ (\texttt{power.t.test} on the paired score differences; \texttt{power.prop.test} on binary correctness) required approximately 55 and 92 pairs per cell, respectively; we ran 13 replicates over the 36-task bank, yielding 468 pairs per model per arm --- 6{,}552 runs in total, executed between June 25 and July 3, 2026. Primary analyses are McNemar's test on paired binary correctness per model, linear models \texttt{score $\sim$ arm $\times$ model} and \texttt{score $\sim$ arm $\times$ tier} for the interaction structure, and paired Wilcoxon signed-rank tests on output tokens. All analysis and figure code is base R \cite{rcore_r_2025}.
```

**Feedback:** why are we using 2 different statistical methods? why not use ANOVA or some similar variant.  are the assumptions for these methods met (i.e., normality, etc.). these may be the appropriate methods to use, but I want this explained to me (the user) before we finalize this as the appropriate method for the paper.

---

