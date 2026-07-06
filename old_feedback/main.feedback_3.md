# Feedback: main.tex
File: `/home/billy/Documents/Projects/research/filemark_usage/paper/main.tex`
Exported: 2026-07-06 22:23:12

---

## Comment 1 (lines 50–58)

**Selected text:**
```
\section{Introduction}

Software practitioners increasingly delegate code editing and repair to generative AI (GAI) systems, and every such interaction has a price: the tokens the model generates drive its inference cost, latency, and energy consumption \cite{schwartz_green_2020, luccioni_power_2024}. Yet the feedback a developer provides is rarely one monolithic instruction. Modern code review is \emph{localized}: reviewers attach specific comments to specific lines, and this granularity is central to how review functions as a quality practice \cite{bacchelli_expectations_2013}. FileMark \cite{lamberti_filemark_2026} operationalizes this workflow for arbitrary files. It is a VS Code extension that records pull-request-style inline comments on any file --- without requiring a repository or pull request --- and exports them to a structured \texttt{.feedback.md} artifact intended to be handed to an AI assistant.

This raises a precise empirical question: \emph{holding the requested changes constant, does delivering them as structured, line-anchored feedback yield better outcomes than an equivalent holistic prompt --- and does the answer depend on model capability and on the size of the file being edited?} Outcomes here are deliberately two-dimensional. The first is \textbf{token efficiency}: how many tokens the model generates to implement the changes --- the quantity an organization actually pays for, waits on, and burns energy over. The second is \textbf{correctness}: whether the model actually implements the requested changes, which any efficiency claim must hold constant to be meaningful.

This paper answers that question with a controlled, paired, fully reproducible experiment. Our contributions are: (i) a content-matched experimental design that isolates feedback \emph{structure} from feedback \emph{content}; (ii) results across seven local and frontier models showing that line-anchored feedback cuts generation cost by 22--35\% overall (36--57\% on files of 100 lines or more) where correctness is already saturated, and improves correctness where models have headroom; (iii) a tiered, parametric benchmark of base-R model-building tasks spanning six file-size tiers from under 10 to over 1{,}000 lines; and (iv) a complete open release of tasks, harness, raw model outputs, and analysis code.

\section{Related Work}
```

**Feedback:** review my past papers and reformat this to be more like and sound more like my intro section.

---

## Comment 2 (lines 56–57)

**Selected text:**
```
This paper answers that question with a controlled, paired, fully reproducible experiment. Our contributions are: (i) a content-matched experimental design that isolates feedback \emph{structure} from feedback \emph{content}; (ii) results across seven local and frontier models showing that line-anchored feedback cuts generation cost by 22--35\% overall (36--57\% on files of 100 lines or more) where correctness is already saturated, and improves correctness where models have headroom; (iii) a tiered, parametric benchmark of base-R model-building tasks spanning six file-size tiers from under 10 to over 1{,}000 lines; and (iv) a complete open release of tasks, harness, raw model outputs, and analysis code.
```

**Feedback:** this should be the last paragraph of the revised intro section.

---

## Comment 3 (lines 72–73)

**Selected text:**
```
\section{Methods}
```

**Feedback:** you need a paragraph to introduce the methods section.

---

## Comment 4 (lines 88–93)

**Selected text:**
```
T1 & $<$10 & 6 & full rewrite \\
T2 & 10--50 & 6 & full rewrite \\
T3 & 50--100 & 6 & full rewrite \\
T4 & 100--500 & 6 & function patch $+$ splice \\
T5 & 500--1{,}000 & 6 & function patch $+$ splice \\
T6 & $\geq$1{,}000 & 6 & function patch $+$ splice \\
```

**Feedback:** does this introduce a confounding factor? T1-T3 and T4-T6 have different model output contracts.

---

## Comment 5 (lines 91–93)

**Selected text:**
```
function patch $+$ splice \\
T5 & 500--1{,}000 & 6 & function patch $+$ splice \\
T6 & $\geq$1{,}000 & 6 & function patch $+$ splice
```

**Feedback:** i do not think the function patch + spice is how filemark interacts with these sorts of files, right? or am i misunderstanding what this means?

---

## Comment 6 (line 99)

**Selected text:**
```
output contract
```

**Feedback:** define this.

---

## Comment 7 (line 99)

**Selected text:**
```
For small tiers (T1--T3) the model returns the entire corrected script. For large tiers (T4--T6),
```

**Feedback:** small tiers are easy to conceptualize.  larger tiers are not. provide a basic example to clarify what is happening with larger tiers.  perhaps using tikz?

---

## Comment 8 (lines 126–127)

**Selected text:**
```
Each generated script executes in a time-limited sandbox and is graded by a task-specific validator that recomputes expected values from the executed objects (e.g., the stored adjusted $R^2$ must match \texttt{summary(model)} to within $10^{-6}$; a required plot file must exist and be non-empty). We record: (1) \textbf{partial-credit score}, the fraction of a task's graded sub-checks passed; (2) binary \textbf{correctness} (all checks passed); (3) a three-level \textbf{run status} --- \texttt{error} (does not execute), \texttt{runs\_fail} (executes but fails validation), \texttt{correct}; (4) \textbf{output tokens}, the number of tokens the model generated, which is unaffected by prompt caching and therefore comparable across providers; and (5) \textbf{constraint adherence} (base R only, no external packages).
```

**Feedback:** provide tikz flow chart from slides to help explain correctness.

---

## Comment 9 (lines 131–135)

**Selected text:**
```
\subsection{Design, Power, and Analysis}
A pilot covering every tier and model estimated effect sizes and within-cell variance. Power analyses at $\alpha = 0.05$ and power $0.80$ (\texttt{power.t.test} on the paired score differences; \texttt{power.prop.test} on binary correctness) required approximately 55 and 92 pairs per cell, respectively; we ran 13 replicates over the 36-task bank, yielding 468 pairs per model per arm --- 6{,}552 runs in total, executed between June 25 and July 3, 2026.

Rank-based (nonparametric) tests are primary for every pairwise contrast, because they hold regardless of distributional shape: paired Wilcoxon signed-rank tests for output tokens and for per-tier score contrasts, and McNemar's test for paired binary correctness (a 0/1 outcome for which ANOVA is invalid --- no continuous, normally distributed response exists). The choice matters most for tokens, whose paired differences are grossly non-normal (kurtosis 15; Shapiro--Wilk $p \approx 10^{-56}$). Parametric results are retained only as sensitivity checks and agree throughout (e.g., paired $t$ on per-pair log-ratios: Claude Sonnet $-28.6\%$ geometric-mean change, $p \approx 10^{-49}$). The single exception is the interaction structure, which has no standard nonparametric analogue: we fit one two-way ANOVA, \texttt{score $\sim$ arm $\times$ tier}, whose residual skewness is mild ($-0.13$) and whose $F$-tests are CLT-robust at this sample size; a rank-transform ANOVA on the same model reproduces the interaction. Because per-model and per-tier contrasts are families of related tests, we report Holm--Bonferroni-adjusted $p$-values alongside unadjusted ones and claim significance only where the adjusted value survives. All analysis and figure code is base R \cite{rcore_r_2025}.
```

**Feedback:** some of this belongs in the results section not the methods.

---

## Comment 10 (line 134)

**Selected text:**
```
paired Wilcoxon signed-rank tests
```

**Feedback:** citation needed

---

## Comment 11 (line 134)

**Selected text:**
```
McNemar's test for pai
```

**Feedback:** citation needed

---

## Comment 12 (lines 261–262)

**Selected text:**
```
\textbf{Causal interpretation.} We use causal language for the within-experiment effect, and each requirement for that reading is met by construction. \emph{Single manipulated factor}: both arms are generated from the same canonical change list, and a content-parity assertion in the generation code guarantees identical change items --- only the delivery format differs. \emph{No unit-level confounding}: the design is fully paired; each (task, replicate, model) triple runs under both arms with the same seed, so task difficulty, model identity, and replicate-level noise cancel within pairs. \emph{Blind, identical measurement}: one sandbox and one validator score both arms with no knowledge of condition. \emph{No selective analysis}: the sample size was prespecified by power analysis, all 6{,}552 planned runs completed, infrastructure failures were re-run symmetrically under a balanced interleaving of arms, and every planned comparison is reported with multiplicity correction. Two qualifications bound the claim. First, the treatment is the FileMark format \emph{as a whole} --- line anchor, quoted span, and structured layout, which necessarily lengthen the input --- so we attribute the effect to the format, not to any single ingredient. Second, the claim is one of internal validity: it holds for this task population, these models, and this hardware; generalization is addressed under threats below.
```

**Feedback:** citation is needed for this claim.  is this the right spot for this? I think it belongs somewhere else but i am not sure where.

---

## Comment 13 (line 268)

**Selected text:**
```

```

**Feedback:** does not help with vibe coding tasks, but helps with human in the loop setups.  validates the importance of humans (possibly cite the pope here with his most recent encyclical? or is that not appropriate?).

---

## Comment 14 (line 271)

**Selected text:**
```
review practice.
```

**Feedback:** different langages (C, python, etc.) are also future work.

---

