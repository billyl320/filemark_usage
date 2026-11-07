# Feedback: tosem_main_r1.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_r1.tex`
Exported: 2026-10-28 11:48:14

---

## Comment 1 (line 235)

**Selected text:**
```
\textbf{Output tokens} are the tokens the model generated, including any hidden reasoning a provider bills as output. They are unaffected by prompt caching and comparable across providers. We also record input tokens by class and the cost of every hosted call.
```

**Feedback:** the reviewers commented that they wanted the paper to focus instead on total tokens, not just output tokens.

---

## Comment 2 (line 263)

**Selected text:**
```
The tasks are a sample to generalize from
```

**Feedback:** reword this sentence.  mention the target population and what the sample is using statistical framework.

---

## Comment 3 (line 265)

**Selected text:**
```
mean log output tokens
```

**Feedback:** why are we talking the log? or is this what was recorded? clarify and verify and reword this.

---

## Comment 4 (line 270)

**Selected text:**
```
$\theta$ is the mean, over the population of tasks, of the task-level difference between arm $A$ and arm $B$ (Appendix~\ref{app:twostage})
```

**Feedback:** are there multiple theta's or just 1? clarify and verify.

---

## Comment 5 (line 272)

**Selected text:**
```
Whether the treatment effect depends on file size is tested on the same task-level differences, with a split-plot analysis of variance (ANOVA) \cite{montgomery_design_2020} that has tasks as whole plots and the arm as the split-plot factor. With two arms, its test of the arm $\times$ tier interaction is the same as a one-way ANOVA of the task-level differences across the six tiers (Appendix~\ref{app:splitplot})
```

**Feedback:** i thought the reviewers said ANOVA was not appropriate? Why is this still here?

---

## Comment 6 (lines 311–321)

**Selected text:**
```
\subsection{Design Safeguards}
\label{sec:safeguards}
The comparison rests on five standard components of a well-designed experiment \cite{montgomery_design_2020}.
\begin{itemize}
  \item One manipulated contrast: both arms are rendered from the same change list, so they request the same changes, and they differ in wording and format together (Section~\ref{sec:conditions}).
  \item Blocking through pairing: each task, replicate, and model runs under both arms with the same seed, so task difficulty, model identity, and replicate noise cancel within pairs.
  \item Replication: 13 replicates per task and arm, analyzed at the task level (Section~\ref{sec:power}).
  \item Blind, identical measurement: one sandbox and one validator score both arms with no knowledge of condition.
  \item Prespecification and complete reporting: all 6{,}552 planned runs completed, infrastructure failures were re-run with the arms interleaved, both output contracts are reported, and the revision's analyses were committed before they ran.
\end{itemize}
The pipeline, raw outputs, and analysis code are public, so these properties can be verified.
```

**Feedback:** this is the main experiment safeguards, right? not all of these are maintained for the follow up experiments/suggestions from the reviewers, right? or am i misrememmbering?

---

## Comment 7 (line 345)

**Selected text:**
```
mean of $\log y$.
```

**Feedback:** why are we taking the log?

---

## Comment 8 (line 347)

**Selected text:**
```
fewer output tokens under the treatment
```

**Feedback:** again, why focus on output tokens when reviewers stated total tokens is the better measure.

---

## Comment 9 (line 358)

**Selected text:**
```
Output tokens
```

**Feedback:** why are we using output tokens here when the reviewer said to use total?  we can still mention and discuss the output tokens, but we need to focus on the most important takeaways.

---

## Comment 10 (line 384)

**Selected text:**
```
Fewer output tokens
```

**Feedback:** total tokens.

---

## Comment 11 (line 399)

**Selected text:**
```
Cost as run
```

**Feedback:** what is cost? define it.

---

## Comment 12 (line 399)

**Selected text:**
```
Cost via API
```

**Feedback:** what is cost via API?

---

## Comment 13 (line 401)

**Selected text:**
```
Tiers
```

**Feedback:** why are we combining into T1-T3 and T4-T6? Why not by task/individual tier?  Make sure we are abiding by reviewer comments.

---

## Comment 14 (line 407)

**Selected text:**
```
\sigci{$-65.2$}{$-68.8$}{$-60.7$}
```

**Feedback:** underline those cases where filemark is having a helpful impact

---

## Comment 15 (line 407)

**Selected text:**
```
\sigci{$-45.6$}{$-49.8$}{$-40.9$
```

**Feedback:** underline those cases where filemark is having a helpful impact.  i won't do all of them, but I am doing a subset (assuming I am reading this table correctly. )

---

## Comment 16 (line 416)

**Selected text:**
```
\sigci{$-6.2$}{$-7.6$}{$-5.0$}
```

**Feedback:** underline those cases where filemark is having a helpful impact.  i won't do all of them, but I am doing a subset (assuming I am reading this table correctly. )

---

## Comment 17 (line 487)

**Selected text:**
```
the same for the feedback-as-list arm minus the control
```

**Feedback:** this is too informal.  formally define it and make it explicitly clear and self contained.

---

## Comment 18 (line 488)

**Selected text:**
```
$\theta_{m,\mathrm{Q}}$ and $\theta_{m,\mathrm{L}}
```

**Feedback:** have separate lines for each of them.

---

## Comment 19 (line 488)

**Selected text:**
```
the same for the list with quoted lines, and the list with line numbers, minus the feedback-as-list arm (descriptive, nominal $p$-values).
```

**Feedback:** too informal.  define clearly and ensure it is self contained.

---

## Comment 20 (line 563)

**Selected text:**
```
failed local run on T4 to T6
```

**Feedback:** for what experiment? We jump from experiment to experiment.  this is very unclear.

---

## Comment 21 (line 574)

**Selected text:**
```
Model with most runs (share
```

**Feedback:** the treatment or control? this column is still very unclear.

---

## Comment 22 (line 596)

**Selected text:**
```
fewer output tokens on large files and made the weaker models correct far more often (Sections~\ref{sec:tokens} and~\ref{sec:correctness}). The decomposition and misplaced-anchor experiments point to one mechanism (Sections~\ref{sec:decomp} and~\ref{sec:misplaced})
```

**Feedback:** address total tokens as the reviewers wanted this to be the main point.  table 5 shows in column 2 that total tokens can be worse.  unless we focus on cost? but what is cost? deine cost in the paper in a proper place.

---

## Comment 23 (line 839)

**Selected text:**
```
fig_r1_hier_qq.png
```

**Feedback:** many of these residuals suggest that a transformation is appropriate.  for example the residual vs fitted for claude opus siggestions multiplicative scatter.  I think the natual log transformation might be approrpiate across the board.  after applying the transformation, do a figure comparing the before and after natural log transoformation for all of the models. then update all of the places in the paper where the hierarchical model is mentioned, because this would change the interpretation of the results if the transformation is appropriate.

---

