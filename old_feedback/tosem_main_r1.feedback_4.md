# Feedback: tosem_main_r1.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_r1.tex`
Exported: 2026-10-31 18:35:54

---

## Comment 1 (line 97)

**Selected text:**
```
Some aspects of this cost are well understood, such as the pricing of hosted models per token.
```

**Feedback:** cite or explain this statement.

---

## Comment 2 (line 241)

**Selected text:**
```
\textbf{Cost},
```

**Feedback:** creat a table for what is included in each measure of cost where each row is a component, and each cell has an X indicating that it belongs to a given cost column.

---

## Comment 3 (line 241)

**Selected text:**
```
Output tokens thus cost five times input
```

**Feedback:** input tokens? clarify.

---

## Comment 4 (line 245)

**Selected text:**
```
than by a fixed amount
```

**Feedback:** a visual needed of before/after of the corresponding histogram(s)

---

## Comment 5 (line 271)

**Selected text:**
```
The unit of inference is the task
```

**Feedback:** about the tier analysis? clarify this connection since we do some analyses using tiers.

---

## Comment 6 (line 278)

**Selected text:**
```
back-transformed mean of the task-level log differences, $\exp(\hat{\theta}) - 1$, the quantity the test above addresses and the one the hierarchical models estimate. The \emph{aggregate} change is the ratio of the arms'
```

**Feedback:** why is this the best approach? citation?

---

## Comment 7 (line 330)

**Selected text:**
```
we have evidence to reject $H_0$ for both (Holm $p \le 2 \times 10^{-5}$).
```

**Feedback:** doing this for nealy every setup is tedious and drags on the reading.  rework and keep it high level, summarizing the key insights and points.

---

## Comment 8 (line 419)

**Selected text:**
```
Four of the five local models
```

**Feedback:** this is a good way to summarize the high level results of the hypothesis testing.

---

## Comment 9 (line 422)

**Selected text:**
```
Pooled over models, correctness
```

**Feedback:** worth keeping as well.

---

## Comment 10 (line 541)

**Selected text:**
```
\emph{caller line} is the driver line that calls the flawed function, such as \texttt{res\_3 <- analyze\_block\_3(d)}. The \emph{return line} is the flawed function's last line, which returns its results, such as \texttt{list(gm = gm, counts = counts)}
```

**Feedback:** i still do not know what the caller line and the return line are.  I need better definitions here.

---

## Comment 11 (lines 544–550)

**Selected text:**
```
\begin{itemize}
  \item $\theta_{m,y,\mathrm{F}}$, the format at fixed wording: the treatment arm (the FileMark export) minus the feedback-as-list arm (the same wording as a plain list). Confirmatory.
  \item $\theta_{m,y,\mathrm{W}}$, the wording at fixed format: the feedback-as-list arm (the treatment's wording as a plain list) minus the control arm (the control's wording as a plain list). Confirmatory.
  \item $\theta_{m,y,\mathrm{Q}}$, the quoted line alone: the list-with-quoted-line arm minus the feedback-as-list arm. Descriptive, nominal $p$-values.
  \item $\theta_{m,y,\mathrm{L}}$, the line number alone: the list-with-line-numbers arm minus the feedback-as-list arm. Descriptive, nominal $p$-values.
  \item $\theta_{m,y,\mathrm{off5}}$, $\theta_{m,y,\mathrm{caller}}$, and $\theta_{m,y,\mathrm{return}}$: the arm with the anchor five lines off, on the caller line, or on the return line minus the treatment arm with the accurate anchor. Confirmatory.
\end{itemize}
```

**Feedback:** perhaps this is better as a table?

---

## Comment 12 (line 589)

**Selected text:**
```
underlined where FileMark's arm did better.
```

**Feedback:** isn't this all filemark though in this table? or am i misunderstanding?

---

## Comment 13 (lines 667–668)

**Selected text:**
```
\textbf{Anchoring pays off as files grow.}
```

**Feedback:** this is the most important takeaway.  what about cost? going from small group of tiers to larger group of tiers shows that costs and tokens go down.

---

## Comment 14 (line 915)

**Selected text:**
```
\item The error distribution: this assumption carried the weight, and the scale of the token counts decides it. Figures~\ref{fig:hier_raw} and~\ref{fig:hier_qq} show, for the seven main-experiment output-token models, the QQ plots and the residuals against the fitted values of a linear mixed model on the raw count scale and on the log scale, side by side. On the raw scale the residuals are heavy-tailed and, for most models, strongly skewed (skewness of magnitude up to 7.7 and excess kurtosis up to 86), and their spread grows with the fitted value for the Claude models, qwen3-coder, and gemma3 (Spearman correlation of the absolute residual with the fitted value 0.24 to 0.53). The log reduces the skewness for every model but gemma4, whose raw residuals were already close to symmetric, and removes the growth of the spread for those four models. For qwen2.5-coder and gemma4 the spread instead shrinks with the fitted value on the log scale (correlation $-0.43$), which is consistent with their Box--Cox exponents above zero. The Box--Cox family \cite{box_analysis_1964}, which includes the log as the exponent 0, estimates exponents between $-0.65$ and 0.55 across the seven models, so the log is a reasonable single transformation for all of them and the one that keeps the effects interpretable as percentage changes. Heavy tails remain on the log scale (excess kurtosis up to 53), mostly from runs that failed outright, such as an empty answer or an answer cut at the output limit. The count model treats these as what they are, counts with extra-Poisson variance, rather than as normal errors. Figure~\ref{fig:hier_nb} shows its randomized quantile residuals \cite{dunn_randomized_1996}, which are standard normal when the model holds. Their excess kurtosis is lower than the log fit's for the four models with the heaviest tails (27 against 38 for qwen2.5-coder, 40 against 53 for qwen3-coder, 9.5 against 12 for llama3.1, and 27 against 53 for gemma3) and about the same for the Claude models and gemma4 (2.9 to 5.1), and they still show the two-cluster shape of the models whose answers either follow the contract or fail it (qwen3-coder, gemma3). % block B34
```

**Feedback:** despite our best efforts, this assumption still fails and the errors look multiplicative. thus, the p values are nominal checks at best.

---

