# Feedback: tosem_main_r1.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_r1.tex`
Exported: 2026-10-23 13:28:03

---

## Comment 1 (line 208)

**Selected text:**
```
sandbox
```

**Feedback:** sandbox can mean different things (i.e., different settings).  Define the sandbox settings in the appendix.

---

## Comment 2 (lines 208–215)

**Selected text:**
```
\begin{enumerate}
  \item The \textbf{partial-credit score} is the fraction of a task's graded checks passed. 
  \item Binary \textbf{correctness} means that all checks passed. 
  \item The three-level \textbf{run status} is \texttt{error} (the returned edit could not be applied, or the program does not run), \texttt{runs\_fail} (it runs but fails validation), or \texttt{correct}. 
  \item \textbf{Output tokens} are the tokens the model generated, including any hidden reasoning a provider bills as output. They are unaffected by prompt caching and comparable across providers. We also record input tokens by class and the cost of every hosted call. 
  \item \textbf{Constraint adherence} means base R only, with no external packages. 
  \item \textbf{Collateral damage} means that an edit changed the result of a block the reviewer did not ask to change. The validators check only the flawed blocks, so the revision adds this check: the result of every unflawed block is compared with the seed's. It applies to T3--T6, since every T2 block is flawed. The check finds planted damage in all 942 unflawed blocks of the task bank, and none in reference fixes.
\end{enumerate}
```

**Feedback:** if you are going to list out things, do it via itemize or enumerate.  write a rule to check for this in the writing.

---

## Comment 3 (line 242)

**Selected text:**
```
the null hypothesis $H_0$ is that the two arms do not differ, so that the task-level differences are symmetric around zero, and the alternative $H_1$ is that they differ in either direction.
```

**Feedback:** you need to write out all null and alternative hypotheses more clearly.  for example, here is one where I did it for testsing the variances

\begin{frame}[fragile]{Data and Statistics: Comparison of Variances Example}

\begin{lstlisting}[language=R]
#load the EnvStats package
library(EnvStats)
#load the iris data
data(iris)
varTest(iris$Sepal.Length)
\end{lstlisting}

$$H_0: \sigma^2 = 1$$
$$H_1: \sigma^2 \neq 1$$

where $\sigma^2=$ the variance of Iris petal length.


\end{frame}

Ensure that you define each parameter and it is in this format of having each hypothesis on a separate line.  do this throughout the text, not just here.

---

## Comment 4 (line 242)

**Selected text:**
```
and check it with the Wilcoxon signed-rank test \cite{wilcoxon_individual_1945}
```

**Feedback:** i agree that we should check it, but provide an academic journal citation for this claim that checking it makes sense.

---

## Comment 5 (line 242)

**Selected text:**
```
Whether the treatment effect depends on file size is tested with a split-plot analysis of variance (ANOVA) \cite{montgomery_design_2020} of the task-level cell means, with tasks as the whole plots and the arm as the split-plot factor, and checked on ranks.
```

**Feedback:** is this still appropraite given reviewer 1? or is this not appropriate?

---

## Comment 6 (line 244)

**Selected text:**
```
hierarchical (mixed-effects) model
```

**Feedback:** were the model assumptions checked?  here are some slides for multiple regression, so you still may need to double check/update them for hierarchical model.  However, you also mention the use of priors, so if this is a bayesian approach, the slides below may not be appropriate.  however, if it is a bayesian approach, then you need to display different priors and show how different choices of priors impact the final result.  However, you are using p values, so I do not think that this is a bayesian setup. 

\begin{frame}{Evaluating Regression Models: Model Assumptions}

\begin{tabular}{cl}

\begin{tabular}{c}

\parbox{0.6\linewidth}{

\begin{enumerate}
    \item The relationship is linear
    \item Independent variables are independent/non-linear of/with one another
    \item $\epsilon\sim$ Normal(0, $\sigma^2$)\begin{itemize}
        \item The mean of $\epsilon$ is 0
        \item The variance of $\epsilon$ is $\sigma^2$
        \item $\epsilon$ is distributed Normally
    \end{itemize}
    \item Errors are independent from one another
\end{enumerate}

}
\end{tabular}
&\begin{tabular}{l}

\includegraphics[scale = 0.065]{figs/epsilon.jpeg}

\end{tabular}\\
\end{tabular}


\end{frame}


\begin{frame}{Evaluating Regression Models: Assumptions 1 and 2 }

\begin{itemize}
  \item Linear\begin{itemize}
      \item This is often violated/cannot be perfectly acheived
      \item ``All models are wrong, but some are useful.'' - George Box
      \item A transformation of the data may be needed (i.e., natural log)
  \end{itemize}
  \item Independent/non-linear $x$'s\begin{itemize}
      \item Interaction term may be needed 
      \item ``Double counting'' may be occurring\begin{itemize}
          \item Length of fish to nearest inch 
          \item Length of fish to nearest cm
      \end{itemize}
  \end{itemize}
\end{itemize}

\end{frame}

\begin{frame}{Evaluating Regression Models: Assumptions 3 and 4 }

\begin{itemize}
  \item Normally Distributed\begin{itemize}
      \item QQ Plot helpful
      \item Close to a line $\rightarrow$ Normally Distributed
      \item Non-linear $\rightarrow$ Not Normally Distributed
  \end{itemize}
  \item Error Independence\begin{itemize}
      \item Looking at the shape of the errors
      \item Different shapes indicate different solutions (can help guide which transformation to apply)
      \end{itemize}
\end{itemize}

\end{frame}

\begin{frame}{Evaluating Regression Models: Evaluating QQ-Plots }

\begin{figure}
    \centering
    \includegraphics[scale=0.4]{figs/qqplot_examples.png}
    \caption*{QQ-Plot examples from Examples from ``Using Shape Metrics to Describe 2D Data Points'', Lamberti, W.F.}
    \label{fig:enter-label}
\end{figure}

\end{frame}

\begin{frame}{Evaluating Regression Models: Transformations for Error Independence }

\begin{table}[]
    \centering
    \begin{tabular}{cc|c}
       Shape  & Descriptor & Transformation \\\hline
       \includegraphics[scale=0.5]{figs/cone_0.png}  & Cone Shape\newline (Poisson) & $\sqrt{y}$\\
       \includegraphics[scale=0.5]{figs/bow_0.png}  & Bow or Triangle\newline (Multiplicative) & $\log(y)$ AKA natural log of $y$\\
       \includegraphics[scale=0.5]{figs/normal_0.png}  & Random Scatter & None\\
    \end{tabular}
    \caption*{Examples from ``Using Shape Metrics to Describe 2D Data Points'', Lamberti, W.F.}
    \label{tab:my_label}
\end{table}

\end{frame}

\begin{frame}[fragile]{Evaluating Regression Models: Example Code 1}

\begin{lstlisting}[language=R]
data(anscombe)

#assumption 1
plot(anscombe$x1, anscombe$y1)

#assumption 2 - only 1 variable

fit<-lm(y1~x1, data=anscombe)

#assumption 3
qqnorm(fit$residuals)
qqline(fit$residuals)

#assumption 4
plot(fit$fitted.values, fit$residuals)
abline(a=0, b=0, col='red')
\end{lstlisting}


\end{frame}

\begin{frame}[fragile]{Evaluating Regression Models: Example Code 1 Some Takeaways}

\begin{itemize}
  \item A1: The relationship seems linear.
  \item A2: Only 1 term/independent variable.  Skip. 
  \item A3: QQ-Plot looks fairly linear.  Some slight deviations, but otherwise linear. 
  \item A4: Residuals are scattered fairly uniformly.
\end{itemize}

\end{frame}

\begin{frame}{Evaluating Regression Models: Exercise 1}

\begin{itemize}
  \item Use the anscombe dataset's $y2$ and $x2$ variables to estimate $y_2 = \beta_{0, 2}+\beta_{1, 2}x_2+\epsilon$  
  \item Evaluate the 4 model assumptions.
  \item You have 15 minutes.
  \item Bonus: Is a higher term (i.e., $x_2^2$) appropriate? Either way, build the following model: $y_2 = \beta_{0}+\beta_{1}x_2 +\beta_{2}x_2^2+\epsilon$  
\end{itemize}

\end{frame}

\begin{frame}[fragile]{Evaluating Regression Models: Exercise Code 1}

\begin{lstlisting}[language=R]
#assumption 1
plot(anscombe$x2, anscombe$y2)

#assumption 2 - only 1 variable

fit<-lm(y2~x2, data=anscombe)

#assumption 3
qqnorm(fit$residuals)
qqline(fit$residuals)

#assumption 4
plot(fit$fitted.values, fit$residuals)
abline(a=0, b=0, col='red')
\end{lstlisting}


\end{frame}

\begin{frame}[fragile]{Evaluating Regression Models: Exercise 1 Some Takeaways}

\begin{itemize}
  \item A1: The relationship seems non-linear. A non-linear model/higher order term may be more appropriate here
  \item A2: Only 1 term/independent variable.  Skip. 
  \item A3: QQ-Plot looks fairly linear.  Some slight deviations, but otherwise linear. 
  \item A4: Residuals are NOT randomly scattered.
\end{itemize}

\end{frame}

\begin{frame}[fragile]{Evaluating Regression Models: Bonus Exercise Code 1}

\begin{lstlisting}[language=R]
#assumption 1
plot(anscombe$x2, anscombe$y2)

#assumption 2 - only 1 variable

df<-anscombe
df$x2sqrd<-df$x2^2

fit2<-lm(y2~x2+x2sqrd, data=df)

#assumption 3
qqnorm(fit2$residuals)
qqline(fit2$residuals)

#assumption 4
plot(fit2$fitted.values, fit2$residuals)
abline(a=0, b=0, col='red')
\end{lstlisting}


\end{frame}

\begin{frame}[fragile]{Evaluating Regression Models: Bonus Exercise 1 Some Takeaways}

\begin{itemize}
  \item A1: The relationship seems non-linear. A non-linear model/higher order term may be more appropriate here
  \item A2: Only 1 term/independent variable.  Skip. 
  \item A3: QQ-Plot looks fairly linear.  Some slight deviations, but otherwise linear. 
  \item A4: Residuals are scattered fairly uniformly.
\end{itemize}

\end{frame}

---

## Comment 7 (line 283)

**Selected text:**
```
\emph{One manipulated contrast}: both arms are rendered from the same change list, so they request the same changes, and they differ in wording and format together (Section~\ref{sec:conditions}). \emph{Blocking through pairing}: each task, replicate, and model runs under both arms with the same seed, so task difficulty, model identity, and replicate noise cancel within pairs. \emph{Replication}: 13 replicates per task and arm, analyzed at the task level (Section~\ref{sec:power}). \emph{Blind, identical measurement}: one sandbox and one validator score both arms with no knowledge of condition. \emph{Prespecification and complete reporting}: all 6{,}552 planned runs completed, infrastructure failures were re-run with the arms interleaved, both output contracts are reported, and the revision's analyses were committed before they ran. The pipeline, raw outputs, and analysis code are public, so these properties can be verified.
```

**Feedback:** this is one case where enumerate or itemize whould be appropriate.

---

## Comment 8 (line 297)

**Selected text:**
```
All results use the corrected data
```

**Feedback:** was the corrected data mentioend before?  I think an appendix with the timeline of events would be helpful in the appendix.  this timeline should also indicate the location of the data in the main text or appendix, etc.

---

## Comment 9 (lines 306–328)

**Selected text:**
```
\begin{table}[t]
\caption{Main experiment, task level (36 tasks): treatment minus control, with 95\% cluster-bootstrap intervals and Holm-adjusted sign-flip $p$-values ($p_H$). Output tokens as the change in the ratio of means (negative favors the treatment), and correctness as the difference in the share of correct runs (positive favors the treatment).}
\label{tab:main}
\centering
\begin{adjustbox}{max width=\linewidth}
\begin{tabular}{lrrrrrr}
\toprule
 & \multicolumn{2}{c}{Output tokens} & \multicolumn{2}{c}{Correct runs, strict} & \multicolumn{2}{c}{Correct runs, lenient} \\
\cmidrule(lr){2-3}\cmidrule(lr){4-5}\cmidrule(lr){6-7}
Model & Change, \% (95\% CI) & $p_H$ & Points (95\% CI) & $p_H$ & Points (95\% CI) & $p_H$ \\
\midrule
Claude Opus & $-22.5$ ($-25.7$, $-19.3$) & 0.014 & 0.0 (0.0, 0.0) & n/a & 0.0 (0.0, 0.0) & n/a \\
Claude Sonnet & $-57.5$ ($-61.3$, $-53.0$) & $7 \times 10^{-5}$ & $-4.5$ ($-7.9$, $-1.5$) & 0.036 & $-0.9$ ($-2.6$, 0.0) & 1 \\
\addlinespace
qwen3-coder 30B & $-44.0$ ($-61.1$, $-14.9$) & 0.13 & $+25.9$ ($+16.5$, $+35.5$) & 0.0062 & $+25.9$ ($+16.5$, $+35.5$) & 0.0062 \\
qwen2.5-coder 14B & $-10.0$ ($-15.9$, $-3.6$) & 0.28 & $+30.6$ ($+23.1$, $+37.8$) & 0.0002 & $+30.6$ ($+23.1$, $+37.8$) & 0.0002 \\
gemma4 26B & $-12.9$ ($-15.8$, $-10.2$) & 0.053 & $+20.6$ ($+13.9$, $+27.5$) & 0.0004 & $+20.6$ ($+13.9$, $+27.5$) & 0.0004 \\
llama3.1 8B & $+1.4$ ($-20.9$, $+29.9$) & 0.73 & $+9.2$ ($+5.3$, $+13.7$) & 0.0002 & $+9.2$ ($+5.3$, $+13.7$) & 0.0002 \\
gemma3 27B & $+1.7$ ($+0.1$, $+3.4$) & 0.81 & $-0.9$ ($-2.6$, 0.0) & 1 & $-0.9$ ($-2.6$, 0.0) & 1 \\
\bottomrule
\end{tabular}
\end{adjustbox}
\end{table}
```

**Feedback:** add a * fr each row where the row is significant, alongside using \textb{} to bold that row.

---

## Comment 10 (line 339)

**Selected text:**
```
tokenizer (Table~\ref{tab:cost})
```

**Feedback:** why not just replicate the format of table 4? why is local missing?

---

## Comment 11 (line 368)

**Selected text:**
```
we have evidence to reject the null
```

**Feedback:** make sure you state that you have evidence, not that you reject the null.  that wording difference is very important.  also, where are the H_0 and H_1 setups?

---

## Comment 12 (line 371)

**Selected text:**
```
sign-flip
```

**Feedback:** I want the H_0 and H_1 stated formally.

---

## Comment 13 (line 377)

**Selected text:**
```
fig_r1_tier.png
```

**Feedback:** i like the clarity of this plot a lot, but does this analysis contradict what reviewer 1 said we need to do? clarify the legitamcy of this plot.

---

## Comment 14 (line 391)

**Selected text:**
```
no arm $\times$ tier interaction
```

**Feedback:** are we using ANOVA? I thought we weren't doing this becuase of reviewer 1?

---

## Comment 15 (line 391)

**Selected text:**
```
null hypothesis
```

**Feedback:** missing formal setup.

---

## Comment 16 (line 453)

**Selected text:**
```
59 points under lenient
```

**Feedback:** this needs to be the same format as prior in the sentence.  it is confusing to jump between different ways of presenting the information.

---

## Comment 17 (line 498)

**Selected text:**
```
With the reviewer's words held fixed, anchoring them to the code raised the local models' correctness, whereas better words in the same plain list did not, and quoting the flawed line did most of the work. A bare line number did little for a script shown without line numbers. The benefit appears in two currencies because the models lack different aspects. A model that already makes every edit correctly, such as the Claude models, writes a much shorter answer. A model that does not, such as the local coder models and gemma4, makes the edits correctly far more often. In both cases the quote spares the model a search that a holistic list leaves to it.
```

**Feedback:** isn't this directly related to the next section? and repeating the info?

---

## Comment 18 (line 561)

**Selected text:**
```
split plots
```

**Feedback:** define split plot.

---

## Comment 19 (line 561)

**Selected text:**
```
each task is a whole plot in one tier, and the two arms are the split plots within it.
```

**Feedback:** provide a textbook example of this to provide clarity on this design.

---

## Comment 20 (lines 565–567)

**Selected text:**
```
For one model and a contrast between arms $A$ and $B$, let run $r$ of task $i$ have outcome $y_{ir}$ and arm indicator $x_{ir}$, which is 1 for arm $A$. The model is
\[ y_{ir} = (\beta_0 + u_{0i}) + (\beta_1 + u_{1i})\,x_{ir} + \varepsilon_{ir}, \qquad (u_{0i}, u_{1i}) \sim N(0, \Sigma), \quad \varepsilon_{ir} \sim N(0, \sigma^2). \]
Each task thus has its own baseline and its own arm effect, and $\beta_1$ is the average arm effect.
```

**Feedback:** parameters need to be listed out using itemize.

---

## Comment 21 (line 617)

**Selected text:**
```
The two analyses reach the same Holm decision in 74 of the 82 comparisons that at least one of them can test. They agree in 18 of 19 comparisons in the main experiment, 22 of 24 in the decomposition experiment, and 34 of 39 in the misplaced-anchor experiment. They agree on the direction of the effect in 80 of the 82. The two exceptions are the small token changes of llama3.1 and gemma3 in the main experiment, for which neither analysis rejects the null hypothesis (Holm $p \ge 0.72$).
```

**Feedback:** table for this info needs to be provided.

---

## Comment 22 (lines 692–724)

**Selected text:**
```
\section{Claude Results of the New Arms (Exploratory)}
\label{app:claude_r1}

The two Claude models ran every new arm in October 2026, 1{,}044 calls in all. They used the same Claude Code command-line interface (\texttt{claude -p}) as in July, with each model pinned to the identifier its July runs had used. Their control and treatment references are the July runs, three months older and made under an older Claude Code version and different instruction files. These results are therefore exploratory, with nominal $p$-values.

\textbf{Drift check.} Before the new arms, a pre-registered check repeated one replicate of control and treatment on the 18 large tasks for both models (72 calls). A cell would show drift in two cases. Either the median task-level change in output tokens against July left its no-drift range, computed by resampling the July data, and was at least half the model's minimum detectable effect, or two or more tasks failed under lenient scoring. No cell showed drift. The median changes were $-2.5\%$ (Opus control), $-12.0\%$ (Opus treatment), $-10.0\%$ (Sonnet control), and $-2.7\%$ (Sonnet treatment), each inside its range, and no task failed. The check can miss moderate drift, for Sonnet's control up to about 30\%. % block B20

\textbf{Results.} Table~\ref{tab:claude_r1} gives the contrasts. The format at fixed wording cut output tokens by 26.7\% (Opus) and 70.5\% (Sonnet), and the wording at fixed format by 10.1\% and 12.0\%. Every misplaced anchor raised output tokens, most of all the offset anchor, and the offset anchor also cut Sonnet's correctness. Opus stayed correct in every run. % block B15

\begin{table}[t]
\caption{Decomposition and misplaced-anchor experiments, Claude models against their July references (exploratory, T4--T6, 18 tasks, nominal sign-flip $p$-values): first arm minus second arm, correctness under lenient scoring. Opus was correct in every run.}
\label{tab:claude_r1}
\centering
\begin{adjustbox}{max width=\linewidth}
\begin{tabular}{llrrrrr}
\toprule
 & & \multicolumn{2}{c}{Opus} & \multicolumn{3}{c}{Sonnet} \\
\cmidrule(lr){3-4}\cmidrule(lr){5-7}
Experiment & Contrast (first arm $-$ second arm) & Tokens (\%) & $p$ & Tokens (\%) & $p$ & Correct (points) \\
\midrule
Decomposition & Format: export $-$ feedback as list & $-26.7$ & $2 \times 10^{-5}$ & $-70.5$ & $8 \times 10^{-6}$ & 0 \\
 & Wording: feedback as list $-$ control & $-10.1$ & 0.037 & $-12.0$ & 0.19 & 0 \\
\addlinespace
Misplaced anchors & Anchor 5 lines off $-$ accurate anchor & $+373.6$ & $8 \times 10^{-6}$ & $+297.9$ & $8 \times 10^{-6}$ & $-59.3$ ($p = 0.0001$) \\
 & Anchor on the caller line $-$ accurate anchor & $+57.7$ & $2 \times 10^{-5}$ & $+70.0$ & $3 \times 10^{-5}$ & 0 \\
 & Anchor on the return line $-$ accurate anchor & $+146.0$ & $8 \times 10^{-6}$ & $+150.7$ & $2 \times 10^{-5}$ & $-1.9$ \\
\bottomrule
\end{tabular}
\end{adjustbox}
\end{table}
% block B15

\textbf{Tool use.} Claude Code's command-line interface lets the model use tools, such as reading or searching a file. In 26 of the 1{,}116 calls (2.3\%, against 0.4\% in July), the model read or searched the task's own script before answering, mostly under misplaced anchors. The session transcripts show that no call touched the change list, the validator, or any other experiment file. Without these calls, every contrast keeps its direction and significance. The offset anchor's cost to Sonnet's correctness grows from 59.3 to 72.5 points, because the calls that checked the script recovered more often. % block B15 B16 B28
```

**Feedback:** define the purpose of this section more clearly.

---

## Comment 23 (lines 704–717)

**Selected text:**
```
\centering
\begin{adjustbox}{max width=\linewidth}
\begin{tabular}{llrrrrr}
\toprule
 & & \multicolumn{2}{c}{Opus} & \multicolumn{3}{c}{Sonnet} \\
\cmidrule(lr){3-4}\cmidrule(lr){5-7}
Experiment & Contrast (first arm $-$ second arm) & Tokens (\%) & $p$ & Tokens (\%) & $p$ & Correct (points) \\
\midrule
Decomposition & Format: export $-$ feedback as list & $-26.7$ & $2 \times 10^{-5}$ & $-70.5$ & $8 \times 10^{-6}$ & 0 \\
 & Wording: feedback as list $-$ control & $-10.1$ & 0.037 & $-12.0$ & 0.19 & 0 \\
\addlinespace
Misplaced anchors & Anchor 5 lines off $-$ accurate anchor & $+373.6$ & $8 \times 10^{-6}$ & $+297.9$ & $8 \times 10^{-6}$ & $-59.3$ ($p = 0.0001$) \\
 & Anchor on the caller line $-$ accurate anchor & $+57.7$ & $2 \times 10^{-5}$ & $+70.0$ & $3 \times 10^{-5}$ & 0 \\
 & Anchor on the return line $-$ accurate anchor & $+146.0$ & $8 \times 10^{-6}$ & $+150.7$ & $2 \times 10^{-5}$ & $-1.9$ \\
```

**Feedback:** the text here is too small.

---

## Comment 24 (line 732)

**Selected text:**
```
Main experiment
```

**Feedback:** i thought it was table 5 with the main experiment results? What is this? this is very confusing.

---

## Comment 25 (line 897)

**Selected text:**
```
that the main experiment establishes
```

**Feedback:** lots of times the "main experiment" is referenced in different places.  What is the "Main experiment"? Where is that defined? I think that the timeline tikz graphic will help to clarify this.

---

## Comment 26 (lines 897–899)

**Selected text:**
```
Table~\ref{tab:power} gives, for each model, the clustering of the paired differences and the minimum detectable effect (MDE) at the task level, for a single two-sided test at $\alpha = 0.05$ with power 0.80 (Appendix~\ref{app:stats}). In the main experiment, the MDE is 4\% to 40\% for output tokens and 3 to 21 points for correctness, depending on the model, because an effect that varies more from task to task must be larger to be detected. Every effect that the main experiment establishes, with rejection under both scorings for correctness, is larger than its model's MDE. % block B7 B22 B23
The new arms compare 3 replicates with the reference's 13 on only 18 tasks, so they can detect only larger effects, up to 78\% for tokens and 35 points for correctness. % block B23
The conclusion is therefore asymmetric. A new-arm contrast for which we reject the null hypothesis is evidence of an effect, but one for which we do not reject it is not evidence of no effect. For example, the wording effect of $+27.6$ points for qwen3-coder (Section~\ref{sec:decomp}) is below that model's new-arm MDE of 34.9 points, so a wording effect of that size can neither be shown nor ruled out. Such contrasts are reported as estimates with intervals, not as findings, and Holm correction raises the detectable effects somewhat further.
```

**Feedback:** so are my main results insightly or not?

---

