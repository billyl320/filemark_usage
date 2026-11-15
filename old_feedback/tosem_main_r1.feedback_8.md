# Feedback: tosem_main_r1.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_r1.tex`
Exported: 2026-11-13 23:13:59

---

## Comment 1 (line 307)

**Selected text:**
```
A pilot of 42 pairs (one task per tier, one replicate, seven models) was used to size the original study before the full runs. That calculation treated pairs as independent: the paired-sample formula of R's \texttt{power.t.test} gave 55 pairs per model for the partial-credit score, and the two-sample proportion formula of \texttt{power.prop.test} gave 92 per arm for correctness (Appendix~\ref{app:power}). Pairs of the same task are not independent (next paragraph), so the calculation does not apply to the analysis reported here, and nothing sized the 36 tasks, which the task bank fixed. We ran 13 replicates of all 36 tasks: 468 pairs per model and 6{,}552 runs in the main experiment. The original runs executed from June 25 to July 7, 2026. The small tiers, which both output contracts share, and the exploratory function-patch wave ran first, and the edit-block wave of the main experiment ran on July 6--7. The main experiment uses the edit-block contract on its large tiers because that contract mirrors how coding assistants consume FileMark exports (Section~\ref{sec:contract}). The revision's re-runs and new arms ran from October 9, 2026, under analysis and experiment plans committed before any of them ran (\texttt{docs/REVISION\_R1.md} and \texttt{docs/REVISION\_EXPERIMENTS.md} in the repository).
```

**Feedback:** add the power component to the Appendix. rework this paragraph so it flows well.

---

## Comment 2 (lines 325–326)

**Selected text:**
```
H_0 &: R_{m,y,AB} = 1 \\
  H_1 &: R_{m,y,AB} \neq 1
```

**Feedback:** Change R to a greek letter than makes sense and has not been used in the paper yet.

---

## Comment 3 (line 340)

**Selected text:**
```
The \emph{aggregate} change is the ratio of the arms' totals over the tasks minus one. It is the right summary when the total itself has meaning \cite{smith_characterizing_1988}, such as the tokens or the bill of a whole workload, and it weights long tasks more. It is tested with the permutation test of \eqref{eq:agg}, added during the revision. The two can differ, even in sign, when the effect reverses between small and large files.
```

**Feedback:** repeating this info? or should this be in the previous paragraph? what would flow better?

---

