# Feedback: tosem_main_r1.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_r1.tex`
Exported: 2026-11-05 12:30:54

---

## Comment 1 (line 136)

**Selected text:**
```
tasks
```

**Feedback:** first time task shows up.  it needs to be defined like we do for correctness, token efficiency etc.

---

## Comment 2 (line 250)

**Selected text:**
```
It applies to T3--T6, since every T2 block is flawed
```

**Feedback:** clarify that this mean by design not an unintentional experimental error.

---

## Comment 3 (lines 304–309)

**Selected text:**
```
The unit of inference is the task, and the analysis has two stages \cite{matthews_serial_1990}. In the first stage, the replicates of each model, task, and arm are averaged into the share of correct runs and the mean log value of each token, cost, and time outcome. In the second stage, the arms are compared across tasks, so each task contributes one paired difference and no replicate counts as an independent observation. This task-level analysis replaces the run-level tests of our first analysis. Tiers group tasks but never replace them as the unit. A tier-group result compares the arms across the 18 tasks of the group, and the file-size test compares the 36 task-level differences across the six tiers. Per-tier values describe six tasks each without a test (Section~\ref{sec:safeguards}). For one model $m$, one outcome $y$, and two arms $A$ and $B$, every comparison tests
\begin{align*}
  H_0 &: \theta_{m,y,AB} = 0 \\
  H_1 &: \theta_{m,y,AB} \neq 0
\end{align*}
where $\theta_{m,y,AB}$ is the mean, over the population of tasks, of the task-level difference between arm $A$ and arm $B$ in outcome $y$ for model $m$ (Appendix~\ref{app:twostage}). There is one such parameter for every model, outcome, and pair of arms, and each Results subsection names the members of its family. We test $H_0$ with a sign-flip permutation test \cite{good_permutation_2005}, exact over all sign patterns for up to 20 tasks and with 100{,}000 random patterns for 36. The Wilcoxon signed-rank test \cite{wilcoxon_individual_1945} repeats each test with ranks, as a sensitivity analysis \cite{thabane_sensitivity_2013}. Holm's procedure \cite{holm_simple_1979} adjusts the $p$-values within each family of related tests, and we have evidence to reject $H_0$ when the adjusted value $p_H$ is below $\alpha = 0.05$. A correctness conclusion needs this evidence under both scorings, and only effects with evidence enter the abstract and the conclusion. Intervals are 95\% percentile intervals from a cluster bootstrap that resamples tasks within tiers \cite{field_bootstrapping_2007}.
```

**Feedback:** but then in tables 1 and 2 we do not look at this? generalize this statement to provide a higher level view for as many experiments as possible where we clarify to more specific parameters in subsequent sections.

---

## Comment 4 (lines 354–357)

**Selected text:**
```
Main experiment & control & goal statement & plain list \\
 & treatment & diagnosis and fix & FileMark export (anchor and quoted line) \\
\addlinespace
Contract control & control, treatment & as the main experiment & edit blocks on T1--T3, full rewrites on T4 \\
```

**Feedback:** these should be next to one another since they are connected.  match the 2 rows with control and treament.

---

## Comment 5 (lines 384–396)

**Selected text:**
```
accurate anchor (main treatment) \\
37 & \texttt{~~counts~<-{}~table(d\$g)} &  \\
38 & \texttt{~~list(gm~=~gm,~counts~=~counts)} & return line \\
39 & \texttt{\}} &  \\
40 &  &  \\
41 & \texttt{analyze\_block\_4~<-{}~function(d)~\{} & anchor 5 lines off \\
\addlinespace
162 & \texttt{\#~-{}-{}-{}-{}~driver~-{}-{}-{}-{}} &  \\
163 & \texttt{set.seed(42)} &  \\
164 & \texttt{d~<-{}~make\_data()} &  \\
165 & \texttt{res\_1~<-{}~analyze\_block\_1(d)} &  \\
166 & \texttt{res\_2~<-{}~analyze\_block\_2(d)} &  \\
167 & \texttt{res\_3~<-{}~analyze\_block\_3(d)} & caller line \\
```

**Feedback:** this is a good visual.  use color to help differentiate what each of these correspond to. make sure it abides by pickle and carr's guidelines on color use.

---

## Comment 6 (lines 433–434)

**Selected text:**
```
All results use the corrected data: the 2{,}652 local main-experiment runs that the context truncation damaged are replaced by their re-runs from October 2026 (Section~\ref{sec:env}), and the other 3{,}900 runs are kept as recorded. Appendix~\ref{app:timeline} shows when each set of runs was made and where its results appear. % block B17
Effects are estimated at the task level, across the 36 tasks of the main experiment and the 18 large tasks of the revision experiments, with token, cost, and time effects given as the typical-task and the aggregate change (Section~\ref{sec:power}). A correctness conclusion needs evidence to reject the null hypothesis ($p_H < 0.05$) under both scorings. In every table, a bold value with an asterisk marks that evidence. It is underlined when the direction favors the main treatment or, in the revision experiments, the arm with the feature under test (Table~\ref{tab:contrasts}): fewer tokens, lower cost, less time, or more correct runs.
```

**Feedback:** not a good intro for this section.  rework and simplify.

---

## Comment 7 (lines 454–455)

**Selected text:**
```
Cost follows the output tokens, because an output token costs five times as much as an input token (Table~\ref{tab:costparts}). Via the API, the typical T4 to T6 edit cost 20.0\% (Opus) and 46.3\% (Sonnet) less, and both models have evidence to reject $H_0$ (Holm $p \le 2 \times 10^{-5}$). On T1 to T3 it cost 14.1\% more for Opus, for which we have evidence to reject $H_0$, and about the same for Sonnet. As run, the interface's own context dilutes these changes to $-5.0\%$ and $-10.5\%$ on T4 to T6. The time per call followed the answer length, falling by 26.7\% (Opus) and 61.7\% (Sonnet) for the typical T4 to T6 call. Energy was not measured, so an energy saving is an implication of the shorter answers, not a result. % block B37 B41
```

**Feedback:** after this paragraph, there was a substantial amount of blank space.  use the space effectively.

---

## Comment 8 (lines 484–490)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=0.985\linewidth]{fig_r1_main.png}
  \Description{Four dot plots: typical-task change in total tokens and in output tokens by model with confidence intervals, the change in hosted cost via the API by model and tier group, and the share of correct runs under control and treatment by model.}
  \caption{Main experiment, task level: the treatment changed the typical task's total tokens little (a), shortened the Claude models' answers (b), lowered the hosted cost of an edit on T4--T6 and raised it on T1--T3 (c), and raised four local models' correctness (d). A filled point marks evidence to reject the null hypothesis of no effect (Holm $p < 0.05$).}
  \label{fig:main}
\end{figure}
```

**Feedback:** after this figure, there was substantial amount of blank space.  use space effectively.

---

## Comment 9 (line 736)

**Selected text:**
```
On large files the answer it shortens is long, so both fall
```

**Feedback:** I do not understand what is trying to be said here.  simplify and clarify.

---

## Comment 10 (line 736)

**Selected text:**
```
For the local models, the large tiers had looked like a capability floor in the submitted analysis. That floor was the truncated context: with the whole prompt, the coder models were correct in nearly every large-file run under the treatment.
```

**Feedback:** do not focus on this but other details.

---

## Comment 11 (lines 759–760)

**Selected text:**
```
The findings apply to code review in which a person has already pinpointed each issue, and the misplaced-anchor results show that the pinpointing must be right. The benchmark is synthetic base R with repeated structure. Library blocks come in five kinds, and 78 of the 110 single-line flaws have a look-alike line elsewhere in their file. Real repositories differ in ways that cut both ways. Their code is less repetitive, which makes content search easier for holistic feedback and could shrink the localization benefit. A real change, however, often spans several files, and an anchor records the file as well as the line, which a holistic comment must describe in words. Languages also differ in their edit units. Exact-match edit blocks may be more fragile under Python's significant indentation, Java methods map onto the function-patch contract, and markup or configuration files offer nothing to anchor to but lines. FileMark anchors any text file by line, so the delivery mechanism transfers, but the size of the effect must be measured in each setting, for example on repository benchmarks such as SWE-bench \cite{jimenez_swebench_2024}. Agent frameworks that plan and apply edits over several turns, rather than answering once through a command-line call, are a further setting we did not test.
```

**Feedback:** missing \emph{ for this paragraph.

---

## Comment 12 (line 818)

**Selected text:**
```
Unlike the preparation method
```

**Feedback:** what is the preparation method? this is very confusing and unclear.

---

## Comment 13 (line 847)

**Selected text:**
```
\eta
```

**Feedback:** eta was never defined.  define it.

---

## Comment 14 (line 847)

**Selected text:**
```
errors gives the decision
```

**Feedback:** what decision? clarify and simplify.

---

