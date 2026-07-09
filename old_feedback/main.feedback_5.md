# Feedback: main.tex
File: `/home/billy/Documents/Projects/research/filemark_usage/paper/main.tex`
Exported: 2026-07-09 21:44:57

---

## Comment 1 (line 43)

**Selected text:**
```
multiplicity correction
```

**Feedback:** what does this mean? you mean multiple testing correction?

---

## Comment 2 (lines 52–54)

**Selected text:**
```
od.

One
```

**Feedback:** needs a better transition between paragraphs.

---

## Comment 3 (lines 54–56)

**Selected text:**
```
n AI assistant.

Large
```

**Feedback:** needs a better transition between paragraphs.

---

## Comment 4 (lines 56–58)

**Selected text:**
```
model.

Bacchelli
```

**Feedback:** needs a better transition between paragraphs.

---

## Comment 5 (lines 58–60)

**Selected text:**
```
sed holistically.

Prompt
```

**Feedback:** needs a better transition between paragraphs.

---

## Comment 6 (lines 60–62)

**Selected text:**
```
ontent fixed.

The energy
```

**Feedback:** needs a better transition between paragraphs.

---

## Comment 7 (lines 62–64)

**Selected text:**
```
gaps in AI research \cite{gundersen_state_2018}.

Our
```

**Feedback:** needs a better transition between paragraphs.

---

## Comment 8 (line 64)

**Selected text:**
```
parametric benchmark
```

**Feedback:** what do you mean by parametric? in statistics, this means using a known distribtuion.  but what does that have to do with this?

---

## Comment 9 (line 64)

**Selected text:**
```
We construct a content-matched, fully paired design that isolates feedback \emph{structure} from feedback \emph{content}, so the two arms differ only in delivery format. We evaluate seven local and frontier models on a tiered, parametric benchmark of base-R model-building tasks spanning six file-size tiers, from under 10 to over 1{,}000 lines; on large files the model edits agentically, returning \texttt{SEARCH}/\texttt{REPLACE} blocks of its own choosing. We measure two co-primary outcomes. The first is \textbf{token efficiency}, the number of tokens the model generates to implement the changes --- the quantity an organization pays for, waits on, and burns energy over. The second is \textbf{correctness}, whether the model actually implements the requested changes; any efficiency claim must hold correctness constant to be meaningful.
```

**Feedback:** I think this goes in the intro part of the methods section (right before II.A).

---

## Comment 10 (line 64)

**Selected text:**
```
a companion experiment
```

**Feedback:** this companion experiment should be instead referred to as an exploratory experiment.

---

## Comment 11 (line 75)

**Selected text:**
```
Larger tasks are produced by a ``library'' generator that composes a coherent program from $K$ named analysis functions plus a driver; $K$ controls program length, placing each of the 36 task instances in one of six \textbf{size tiers} by lines of code (Table~\ref{tab:tiers}).
```

**Feedback:** visual of this generator using tikz should be created and put in the paper.

---

## Comment 12 (line 159)

**Selected text:**
```
The largest and most consistent savings belong to the frontier models: \textbf{Claude Sonnet generated 57.5\% fewer tokens} (1{,}282 to 545 mean output tokens; Wilcoxon $p = 5.6\times10^{-58}$) and \textbf{Claude Opus 22.5\% fewer} ($p = 2.2\times10^{-19}$) --- at no correctness cost for Opus, and at a small, quantified cost for Sonnet (Section~\ref{sec:correctness}).
```

**Feedback:** i think that this needs to be closer to the start of the paragraph as this is the most important result in the paragraph.

---

## Comment 13 (lines 161–180)

**Selected text:**
```
\begin{table}[t]
\caption{Paired output-token change under FileMark (negative = fewer tokens). Means are output tokens per run; $p_H$ is the Holm-adjusted Wilcoxon $p$ over the seven-model family.}
\label{tab:tokens}
\centering
\begin{adjustbox}{max width=\columnwidth}
\begin{tabular}{lrrrll}
\toprule
Model & Control & FileMark & Change & Wilcoxon $p$ & $p_H$ \\
\midrule
claude-sonnet & 1282 & 545 & $-57.5\%$ & $5.6\times10^{-58}$ & $3.9\times10^{-57}$ \\
claude-opus & 1282 & 994 & $-22.5\%$ & $2.2\times10^{-19}$ & $1.3\times10^{-18}$ \\
qwen3-coder:30b & 2629 & 2147 & $-18.3\%$ & $4.3\times10^{-5}$ & $1.7\times10^{-4}$ \\
gemma3:27b & 1747 & 1543 & $-11.7\%$ & $2.5\times10^{-6}$ & $1.2\times10^{-5}$ \\
gemma4:26b & 3546 & 3462 & $-2.4\%$ & 0.25 & 0.25 \\
llama3.1 & 450 & 477 & $+6.0\%$ & 0.0023 & 0.0051 \\
qwen2.5-coder:14b & 691 & 905 & $+30.9\%$ & 0.0017 & 0.0051 \\
\bottomrule
\end{tabular}
\end{adjustbox}
\end{table}
```

**Feedback:** break this out by tier in another smaller table for only a useful subset.  have the complete breakdown by tier in the appendix.

---

## Comment 14 (line 204)

**Selected text:**
```
$b$/$c$ are discordant pairs
```

**Feedback:** what are b/c? what does discordant pairs mean?

---

