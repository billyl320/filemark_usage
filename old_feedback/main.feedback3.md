# Feedback: main.tex
File: `/home/billy/Documents/Projects/research/filemark_usage/paper/main.tex`
Exported: 2026-07-04 00:41:00

## Comment 3 (line 52)

**Selected text:**
```
(GiA)
```

**Feedback:** this should be GAI.  update this throughout the paper.

---

## Comment 4 (line 75)

**Selected text:**
```
FileMark
```

**Feedback:** add link to took (or cite it whatever is appropriate) https://marketplace.visualstudio.com/items?itemName=billyl320.filemark

---

## Comment 5 (line 79)

**Selected text:**
```
\textbf{size tiers} by lines of code: T1 ($<$10), T2 (
```

**Feedback:** these 6 tiers need to be put in a table for easy reference.

---

## Comment 6 (lines 85–86)

**Selected text:**
```
We evaluate five local open-weight models served by Ollama --- \texttt{qwen2.5-coder:14b}, \texttt{qwen3-coder:30b}, \texttt{llama3.1} (8B), \texttt{gemma3:27b}, and \texttt{gemma4:26b} --- and two hosted frontier models, Claude Sonnet and Claude Opus, invoked through the Claude Code command-line interface (model aliases \texttt{sonnet} and \texttt{opus}, accessed June--July 2026). Local generation used temperature 0.4 with a fixed per-replicate seed.
```

**Feedback:** this info can be put in a table.

---

## Comment 7 (lines 91–92)

**Selected text:**
```
A pilot covering every tier and model estimated effect sizes and within-cell variance. Power analyses at $\alpha = 0.05$ and power $0.80$ (\texttt{power.t.test} on the paired score differences; \texttt{power.prop.test} on binary correctness) required approximately 55 and 92 pairs per cell, respectively; we ran 13 replicates over the 36-task bank, yielding 468 pairs per model per arm --- 6{,}552 runs in total, executed between June 25 and July 3, 2026. Primary analyses are McNemar's test on paired binary correctness per model, linear models \texttt{score $\sim$ arm $\times$ model} and \texttt{score $\sim$ arm $\times$ tier} for the interaction structure, and paired Wilcoxon signed-rank tests on output tokens. All analysis and figure code is base R \cite{rcore_r_2025}.
```

**Feedback:** why are we using 2 different statistical methods? why not use ANOVA or some similar variant.  are the assumptions for these methods met (i.e., normality, etc.). these may be the appropriate methods to use, but I want this explained to me (the user) before we finalize this as the appropriate method for the paper.

---

## Comment 8 (lines 127–128)

**Selected text:**
```

```

**Feedback:** we need to add a section about the local machine setup (i.e., Ubuntu, Nvidia 3090 ti, CPU, ram, etc.).

---

## Comment 9 (line 131)

**Selected text:**
```
546 pairs per tier cell the $F$-tests
```

**Feedback:** am i reading this right? does that mean 546 F tests? we need to address this/account for multiple testing.

---

## Comment 10 (line 178)

**Selected text:**
```
paired $t$-test
```

**Feedback:** why not just use nonparametric everywhere? wouldn't that just be safer?

---

## Comment 11 (lines 200–205)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=\linewidth]{fig_tier_effect.png}
  \caption{Mean partial-credit score by file-size tier and arm. The FileMark advantage emerges at T4 and both arms collapse for local models at T5--T6.}
  \label{fig:tier}
\end{figure}
```

**Feedback:** My suspicion is that the local machine/GPU is holding back the results of T5 and T6.  We need to explicitly state that having a better setup (i.e., GPU with more RAM) might change these results.

---

## Comment 12 (line 265)

**Selected text:**
```
causally improves
```

**Feedback:** if we are going to make a strong claim that this is causal, we need to address each of the causal points explicitly.  this needs to be airtight.

---

## Comment 13 (line 267)

**Selected text:**
```
\section*{Data and Code Availability}
```

**Feedback:** we should add the old feedback.md files that I am creating in editting this file to the github to show evidence of my feedback/updates.  this is in filemark_usage/old_feedback

---

