# Feedback: main.tex
File: `/home/billy/Documents/Projects/research/filemark_usage/paper/main.tex`
Exported: 2026-07-03 19:51:16

---

## Comment 1 (lines 160–165)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=\linewidth]{fig_tier_effect.png}
  \caption{Mean partial-credit score by file-size tier and arm. The FileMark advantage emerges at T4 and both arms collapse for local models at T5--T6.}
  \label{fig:tier}
\end{figure}
```

**Feedback:** this plot is very difficult to read.  we need to make the text much larger and bold.  the comments are similar across all of the images.

---

## Comment 2 (lines 195–200)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=\linewidth]{fig_tokens.png}
  \caption{Total token usage by arm for each model (lower is better).}
  \label{fig:tokens}
\end{figure}
```

**Feedback:** this plot is very difficult to read.  we need to make the text much larger and bold.  the comments are similar across all of the images.  we need a visual cue on the boxplots for which are statistically significantly different.

---

## Comment 3 (lines 206–211)

**Selected text:**
```
\begin{figure}[t]
  \centering
  \includegraphics[width=\linewidth]{fig_runstatus.png}
  \caption{Run-status composition (error / runs-fail / correct) by model and arm. FileMark shrinks the silent \texttt{runs\_fail} category for local models.}
  \label{fig:runstatus}
\end{figure}
```

**Feedback:** this plot is very difficult to read.  we need to make the text much larger and bold.  the comments are similar across all of the images.  i cannot read each of the x axis labels.  you need to have bars next to each other per setup.  stacked bars make it very difficult to compare.

---

