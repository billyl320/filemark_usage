# Feedback: tosem_main_r1.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_r1.tex`
Exported: 2026-11-12 22:41:51

---

## Comment 1 (lines 307–309)

**Selected text:**
```
A pilot of 42 pairs (one task per tier, one replicate, seven models) set the original sample size before the full runs. Its calculation sized pairs and treated them as independent: 55 per model for the partial-credit score with a paired $t$ formula, and 92 per arm for correctness with a two-sample proportion formula (Appendix~\ref{app:power}). The 36 tasks were its input, converted into replicates per task, not its output. We ran 13 replicates of all 36 tasks: 468 pairs per model and 6{,}552 runs in the main experiment. The original runs executed from June 25 to July 7, 2026. The small tiers, which both output contracts share, and the exploratory function-patch wave ran first, and the edit-block wave of the main experiment ran on July 6--7. The main experiment uses the edit-block contract on its large tiers because that contract mirrors how coding assistants consume FileMark exports (Section~\ref{sec:contract}). The revision's re-runs and new arms ran from October 9, 2026, under analysis and experiment plans committed before any of them ran (\texttt{docs/REVISION\_R1.md} and \texttt{docs/REVISION\_EXPERIMENTS.md} in the repository).

Replicates of one task are not independent observations. The intraclass correlation of the paired differences within a task reaches 0.95 (a design effect of 12.4) for qwen3-coder's correctness and 0.78 (10.3) for Sonnet's output tokens. Sonnet's 468 token pairs thus carry about as much information as 45 independent ones. Inference about tasks in general therefore rests on the 36 tasks rather than on the replicates (Appendix~\ref{app:power}). In statistical terms, the target population is the set of tasks these templates can generate: model-building base-R scripts of these six sizes with these kinds of injected flaw. The 36 tasks are the sample drawn from it, and each replicate is a repeated measurement of one sampled task. The inferences generalize from the sample to that population, as the items of a language study generalize to theirs \cite{clark_language_1973}.
```

**Feedback:** this is still unclear.  it seems to suggest that the power analysis is applied and appropriate.  but based on what we did it is not.  correct? or am i misunderstanding?

---

## Comment 2 (lines 314–315)

**Selected text:**
```
\item The aggregate change: for token, cost, and time outcomes, the null hypothesis that the ratio of the arms' totals over the tasks is 1, tested with a permutation test that swaps the arms within tasks (below).
  \item The tier effect: the null hypothesis that the arm contrast is the same in every size tier, tested with a permutation test of the tier labels (Sections~\ref{sec:interaction} and~\ref{sec:contractctl}). Tiers group tasks but never replace them as the unit: a tier-group result compares the arms across its 18 tasks, and per-tier values describe six tasks each without a test (Section~\ref{sec:safeguards}).
```

**Feedback:** these need hypotheses setup here. a null and alternative pair for each with interpretations.

---

## Comment 3 (lines 318–321)

**Selected text:**
```
\begin{align*}
  H_0 &: \theta_{m,y,AB} = 0 \\
  H_1 &: \theta_{m,y,AB} \neq 0
\end{align*}
```

**Feedback:** this corresponds to the first item.

This should be assigned a label so it is easy to refer to later in the paper. 

---

## Comment 4 (line 338)

**Selected text:**
```
(Section~\ref{sec:power})
```

**Feedback:** but the power analysis is wrong? or am i mistaken?

---

## Comment 5 (lines 456–460)

**Selected text:**
```
For each model $m$ and outcome $y$ we test
\begin{align*}
  H_0 &: \theta_{m,y} = 0 \\
  H_1 &: \theta_{m,y} \neq 0
\end{align*}
```

**Feedback:** referred to using the equation label.

---

## Comment 6 (lines 566–569)

**Selected text:**
```
\begin{align*}
  H_0 &: \theta^{\mathrm{cor}}_m = 0 \\
  H_1 &: \theta^{\mathrm{cor}}_m \neq 0
\end{align*}
```

**Feedback:** this is a good start for the general setup.  at this specific position, you can referred to using the equation label

---

## Comment 7 (lines 664–669)

**Selected text:**
```
{sec:conditions}). The decomposition experiment separates them on T4 to T6 with four new arms (Fig.~\ref{fig:decomp}, Table~\ref{tab:newarms}). For each local model $m$, outcome $y$, and contrast $k$ we test
\begin{align*}
  H_0 &: \theta_{m,y,k} = 0 \\
  H_1 &: \theta_{m,y,k} \neq 0
\end{align*}
where $\theta_{m,y,k}$
```

**Feedback:** this is a good start for the general setup.  at this specific position, you can referred to using the equation label

---

## Comment 8 (lines 730–734)

**Selected text:**
```
A misplaced anchor hurts far more than we expected. For each local model $m$, outcome $y$, and misplaced anchor $k$ we test
\begin{align*}
  H_0 &: \theta_{m,y,k} = 0 \\
  H_1 &: \theta_{m,y,k} \neq 0
\end{align*}
```

**Feedback:** this is a good start for the general setup.  at this specific position, you can referred to using the equation label

---

## Comment 9 (lines 751–756)

**Selected text:**
```
so that all six tiers share one contract. For each model we test
\begin{align*}
  H_0 &: \theta_{\mathrm{T1}} = \theta_{\mathrm{T2}} = \cdots = \theta_{\mathrm{T6}} \\
  H_1 &: \theta_{\mathrm{T}j} \neq \theta_{\mathrm{T}k} \text{ for at least one pair of tiers } j, k
\end{align*}
where $\theta_{\mathrm{T}j}$
```

**Feedback:** this is a good start for the general setup.  at this specific position, you can referred to using the equation label

---

