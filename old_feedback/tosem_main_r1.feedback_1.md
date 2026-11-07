# Feedback: tosem_main_r1.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_r1.tex`
Exported: 2026-10-22 11:44:34

---

## Comment 1 (line 97)

**Selected text:**
```
Two flaws in our earlier analysis of these data, a context window that truncated long local prompts and a scorer that read only the first code block, are corrected here and documented (Section~\ref{sec:env}, Section~\ref{sec:outcomes}, and Appendix~\ref{app:truncation})
```

**Feedback:** reword this part.

---

## Comment 2 (lines 115–134)

**Selected text:**
```
\begin{figure}[p]
  \centering
  \begin{minipage}{\linewidth}
    \footnotesize\textbf{(a) Original code:} the four flawed lines of \texttt{seed.R} (seed line numbers)
    \VerbatimInput[fontsize=\scriptsize, frame=single, breaklines]{examples/t4_lib_01_flawed_lines.txt}
  \end{minipage}

  \vspace{0pt}
  \begin{minipage}[t]{0.405\linewidth}
    \footnotesize\textbf{(b) Control, prompt lines 201--207}
    \VerbatimInput[fontsize=\scriptsize, frame=single, breaklines]{examples/t4_lib_01_control_tail.txt}
  \end{minipage}\hfill
  \begin{minipage}[t]{0.575\linewidth}
    \footnotesize\textbf{(c) Treatment, prompt lines 201--251}
    \VerbatimInput[fontsize=\scriptsize, frame=single, breaklines, breakafter=/]{examples/t4_lib_01_treatment_tail.txt}
  \end{minipage}
  \Description{Three verbatim panels for task t4\_lib\_01: the four flawed source lines, the seven-line control list of requested changes, and the 51-line FileMark export with line labels, quoted lines, and feedback.}
  \caption{Both prompts for task \texttt{t4\_lib\_01} (edit-block contract), exactly as sent. Prompt lines 1--200 (instructions, answer format, and the full 179-line script) are byte-identical in both arms and for every model, so panels (b) and (c) are the whole difference.}
  \label{fig:prompts}
\end{figure}
```

**Feedback:** this figure has a lot of wasted white space.  the only solution i can think of is to put it in the appendix.  but i am open to other ideas.

---

## Comment 3 (line 154)

**Selected text:**
```
Model output contract
```

**Feedback:** reatment and control? clarify this column.

---

## Comment 4 (line 168)

**Selected text:**
```
Aider coding assistant
```

**Feedback:** what isthe Aider coding assistant?

---

## Comment 5 (line 215)

**Selected text:**
```
T3 or T4
```

**Feedback:** why only T3 or T4?

---

## Comment 6 (line 225)

**Selected text:**
```
Two-sided sign-flip permutation tests are primary: exact for 18 tasks, and with 100{,}000 random flips for 36. Wilcoxon signed-rank tests \cite{wilcoxon_individual_1945} serve as a check. Holm correction \cite{holm_simple_1979} runs within each family of related tests (Appendix~\ref{app:holm}). Intervals come from a cluster bootstrap that resamples tasks within tiers. The arm $\times$ tier interaction is tested with a split-plot ANOVA \cite{montgomery_design_2020} on the task-level cell means, with tasks as the whole plots, and checked with ranks and with mixed-effects models. A finding enters the abstract or the conclusion only if it holds at the task level after correction, and a correctness finding must hold under both scorings. The original run-level tests (paired Wilcoxon, McNemar's test \cite{mcnemar_note_1947}, and a run-level ANOVA \cite{bhattacharyya_statistical_1977}) remain as a secondary analysis that is conditional on these 36 tasks.
```

**Feedback:** i thought reviewer 1 stated to use a completely different setup? Why are we still utiliizing this as the technique to analyze the data?

---

## Comment 7 (line 293)

**Selected text:**
```
95\% CI
```

**Feedback:** is the 95% CI also in %? we need to add the % sign if it is not incorperated into the column.

---

## Comment 8 (line 293)

**Selected text:**
```
Control $\to$ treatment
```

**Feedback:** shouldn't we keep this consistent with the Change column and use CI?  It is jarring to see the way the data is presented change.

---

## Comment 9 (lines 330–333)

**Selected text:**
```
Claude Opus & T1--T3 & $+28.6\%$ & $+8.0\%$ & $+2.0\%$ & $+5.1\%$ & $+10.8\%$ & 9.1 $\to$ 9.8 \\
Claude Opus & T4--T6 & $+4.4\%$ & $-34.0\%$ & $-0.2\%$ & $-4.9\%$ & $-19.1\%$ & 21.7 $\to$ 15.9 \\
Claude Sonnet & T1--T3 & $+28.6\%$ & $-5.2\%$ & $+1.6\%$ & $+1.8\%$ & $-0.6\%$ & 7.6 $\to$ 7.3 \\
Claude Sonnet & T4--T6 & $+4.4\%$ & $-77.4\%$ & $-2.9\%$ & $-10.4\%$ & $-45.6\%$ & 17.7 $\to$ 6.2 \\
```

**Feedback:** utilize shadowing and spacing to create natural visual delinations between the groups.  For example, there should be some space between the CLaude Opus group and the Claude Sonnet Group.  The T4--T6 groups should have a slight gray background, while the T1--T3 does not.  Create rule for tables to generate these kinds of groupings that are verifiable mathematically and apply them to other tables when appropriate.

---

## Comment 10 (line 349)

**Selected text:**
```
fig_r1_tier.png
```

**Feedback:** the y axis needs a label of "worse" and "better" to clearly and quickly communicate what is good/bad values. 

Also the gemma3 27B and llama3.1 8B shapes should swap.  That creates a natural paring.

---

## Comment 11 (line 356)

**Selected text:**
```
so under our claim rule it is not a finding
```

**Feedback:** this does not sound academic.  To interpret p values, we need to state something to the effect of

"We have evidence to reject the null hypothesis" for the case that our p value is less than our alpha level, or

"We do not have evidence to reject the null hypothesis" for the case we our p value is greater than our alpha level. 

This is a starting point and we need to update it for the specific null and alternative that we are testing in the given experiment.  Write a rule for this that can be verified mathematically.

---

## Comment 12 (lines 378–384)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=0.985\linewidth]{fig_r1_decomp.png}
  \Description{Dot plots of correct runs for five local models and output tokens for two Claude models under six feedback formats.}
  \caption{Decomposition experiment (T4--T6): correctness of the local models (confirmatory) and output tokens of the Claude models (exploratory) under each wording and format. The two original arms are the open grey and filled blue circles.}
  \label{fig:decomp}
\end{figure}
```

**Feedback:** what is the message? The main point needs to be clarified.  there is so much going on I do not know what to take away from this plot.

---

## Comment 13 (line 397)

**Selected text:**
```
$-68.5$* & $-93.6$* & $-45.5$* & $-8.5$* & $+3.7$
```

**Feedback:** so negative numbers are bad and positive values are good? Clarify the main message/how this is presented.

---

## Comment 14 (line 398)

**Selected text:**
```
caller
```

**Feedback:** caller never defined. what is it?

---

## Comment 15 (line 399)

**Selected text:**
```
return line
```

**Feedback:** return line never defined.  What is it?

---

## Comment 16 (lines 420–426)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=0.985\linewidth]{fig_r1_misplaced.png}
  \Description{Dot plots of correct runs for five local models and output tokens for two Claude models with accurate, misplaced, or no anchors.}
  \caption{Misplaced-anchor experiment (T4--T6): correctness of the local models (confirmatory) and output tokens of the Claude models (exploratory). Every misplaced arm keeps the treatment's wording.}
  \label{fig:misplaced}
\end{figure}
```

**Feedback:** add a reference line for what I should compare these points to.  what is the main message?

---

## Comment 17 (line 440)

**Selected text:**
```
Mainly
```

**Feedback:** how are these values determined? This is too arbitrary sounding.  clarify with something measurable or remove it.

---

## Comment 18 (line 458)

**Selected text:**
```
\textbf{What carries the effect.} The decomposition answers what the treatment's benefit consists of. It is the format, not the wording. Holding the reviewer's words fixed, delivering them anchored to the code they concern raised correctness for three local models, while better words in the same plain list did not. Within the format, the quoted line did most of the work, and a bare line number did little for a script shown without line numbers. The benefit therefore comes from showing the model the exact code each comment concerns, and it appears in two currencies. Models that already make every edit correctly, here the Claude models, write much shorter answers on large files. Models that do not, here the local coder models and gemma4, make the edits correctly far more often. In both cases the quote spares the model a search that the holistic list leaves to it.
```

**Feedback:** is this the most important takeaway? I'm not convinced it is.  the 2nd word is decomposition.  by i do not think that is what the reader should be thinking about as the most important thing.  i think you are on the right track, but this needs to be redone.

---

## Comment 19 (line 464)

**Selected text:**
```
Why large files?
```

**Feedback:** change this.

---

## Comment 20 (line 468)

**Selected text:**
```
The keystroke-level model \cite{card_keystroke_1980
```

**Feedback:** double check this reference.

---

## Comment 21 (line 472)

**Selected text:**
```
\textbf{Scope and transfer.} The findings apply to code review in which a person has already pinpointed each issue, and the misplaced-anchor results show that the pinpointing must be right. The benchmark is synthetic base R with repeated structure. Library blocks come in five kinds, and 78 of the 110 single-line flaws have a look-alike line elsewhere in their file. Real repositories differ in ways that cut both ways. Their code is less repetitive, which makes content search easier for holistic feedback and could shrink the localization benefit. A real change, however, often spans several files, and an anchor records the file as well as the line, which a holistic comment must describe in words. Languages also differ in their edit units. Exact-match edit blocks may be more fragile under Python's significant indentation, Java methods map onto the function-patch contract, and markup or configuration files offer nothing to anchor to but lines. FileMark anchors any text file by line, so the delivery mechanism transfers. The size of the effect must be measured in each setting, for example on repository benchmarks such as SWE-bench \cite{jimenez_swebench_2024}.
```

**Feedback:** should this be under threats to validity? not here?

---

## Comment 22 (line 481)

**Selected text:**
```
The command-line invocation
```

**Feedback:** of what?

---

## Comment 23 (line 536)

**Selected text:**
```
Tasks up/down
```

**Feedback:** what does this even mean?

---

## Comment 24 (lines 592–613)

**Selected text:**
```
\begin{table}[t]
\caption{Main design, corrected data: change in output tokens (\%) and difference in correct runs (lenient, points) by model and size tier (descriptive, six tasks per cell).}
\label{tab:tiers_full}
\centering
\begin{adjustbox}{max width=\linewidth}
\begin{tabular}{lrrrrrrrrrrrr}
\toprule
 & \multicolumn{6}{c}{Output tokens (\%)} & \multicolumn{6}{c}{Correct runs (points)} \\
\cmidrule(lr){2-7}\cmidrule(lr){8-13}
Model & T1 & T2 & T3 & T4 & T5 & T6 & T1 & T2 & T3 & T4 & T5 & T6 \\
\midrule
Claude Opus & $+11.8$ & $+8.9$ & $+6.2$ & $-38.4$ & $-24.3$ & $-37.0$ & 0 & 0 & 0 & 0 & 0 & 0 \\
Claude Sonnet & $-8.8$ & $-3.0$ & $-5.2$ & $-80.3$ & $-74.7$ & $-76.5$ & $-5.1$ & 0 & 0 & 0 & 0 & 0 \\
qwen3-coder 30B & $-8.9$ & $0.0$ & $-0.5$ & $-75.2$ & $-26.3$ & $-26.9$ & 0 & 0 & 0 & $+23.1$ & $+83.3$ & $+48.7$ \\
qwen2.5-coder 14B & $+0.8$ & $0.0$ & $-0.1$ & $-16.9$ & $-27.1$ & $-29.0$ & $+1.3$ & 0 & 0 & $+34.6$ & $+73.1$ & $+74.4$ \\
gemma4 26B & $+23.8$ & $-9.7$ & $-19.1$ & $-17.7$ & $-16.0$ & $-12.2$ & 0 & 0 & $+3.8$ & $+37.2$ & $+50.0$ & $+32.8$ \\
llama3.1 8B & $+0.6$ & $+1.0$ & $+2.2$ & $+250.8$ & $-22.6$ & $-49.0$ & $+10.3$ & $+3.8$ & $+15.4$ & $+1.3$ & $+12.8$ & $+11.5$ \\
gemma3 27B & $-10.6$ & $-0.5$ & $+0.2$ & $-0.1$ & $+5.5$ & $0.0$ & $-5.1$ & 0 & 0 & 0 & 0 & 0 \\
\bottomrule
\end{tabular}
\end{adjustbox}
\end{table}
```

**Feedback:** for what experiment?

---

## Comment 25 (lines 644–650)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=0.62\linewidth]{fig_r1_seed_lines.png}
  \Description{Dot plot of the median and range of total and code-only seed lines per size tier on a log scale.}
  \caption{Seed length by size tier: median and range of total and code-only lines over six seeds per tier, on a log scale. Within-tier spread is minimal by design.}
  \label{fig:seed_lines}
\end{figure}
```

**Feedback:** these should be boxplots instead. if it is too small, have each tier be in its own panel.

---

## Comment 26 (lines 680–690)

**Selected text:**
```
\medskip\noindent\textbf{Shared prompt lines 1--51 (both arms).}
\VerbatimInput[fontsize=\scriptsize, frame=single, breaklines]{examples/t2_lib_01_shared_prefix.txt}

\noindent\begin{minipage}[t]{0.40\linewidth}
  \footnotesize\textbf{Control, lines 52--56}
  \VerbatimInput[fontsize=\scriptsize, frame=single, breaklines]{examples/t2_lib_01_control_tail.txt}
\end{minipage}\hfill
\begin{minipage}[t]{0.58\linewidth}
  \footnotesize\textbf{Treatment, lines 52--80}
  \VerbatimInput[fontsize=\scriptsize, frame=single, breaklines, breakafter=/]{examples/t2_lib_01_treatment_tail.txt}
\end{minipage}
```

**Feedback:** why do all of these have arrows? is that included in the script? Or is is a visual cue that indicates the line continues for the script? Clarify and define this visual helper (if it is that).

---

## Comment 27 (lines 757–758)

**Selected text:**
```
Table~\ref{tab:power} gives, for each model, the clustering of the paired differences and the smallest effects the design can detect at the task level ($\alpha = 0.05$ two-sided, power 0.80). The main design detects token changes of about 4\% to 40\% and correctness changes of about 3 to 21 points, depending on how much the effect varies between tasks. The new arms, with 3 replicates on 18 tasks, detect only larger effects, especially for the coder models, whose treatment effect varies strongly across tasks. Smaller effects are reported as estimates with intervals, not as findings. % block B7 B22 B23
```

**Feedback:** i do not know what the conclusion is here.  rewrite and clarify.

---

