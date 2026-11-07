# Feedback: tosem_main_hai.tex
File: `/home/billy/Documents/Projects/research/filemark/filemark_tosem/tosem_main_hai.tex`
Exported: 2026-07-24 11:17:36

---

## Comment 1 (line 75)

**Selected text:**
```
Generative artificial intelligence (GAI) systems are an increasingly common way to edit and repair source code \cite{liang_survey_2024}.
```

**Feedback:** human-AI collaboration (HAIC) needs to be stated in the 1st sentence to really communicate well how it is a good fit for this special issue.

---

## Comment 2 (line 77)

**Selected text:**
```
A natural source of well-structured feedback already exists in developer practice: code review.
```

**Feedback:** this is a good place to state HAIC as well. paragraph is well suited for it.

---

## Comment 3 (line 81)

**Selected text:**
```
we ask whether human-authored line-anchored comments, exported in a structured machine-readable format, make a GAI editor more effective than the same feedback expressed holistically when using a HAIC setup.
```

**Feedback:** take note of my change here.

---

## Comment 4 (line 100)

**Selected text:**
```
We construct a content-matched, fully paired design that isolates feedback structure from feedback content, so the two arms differ only in delivery format.
```

**Feedback:** HAIC connection needed to be stated here.

---

## Comment 5 (line 106)

**Selected text:**
```
requested HAIC changes
```

**Feedback:** a new change here as well.

---

## Comment 6 (line 106)

**Selected text:**
```
same HAIC review
```

**Feedback:** and here.

---

## Comment 7 (line 142)

**Selected text:**
```
This large-tier contract mirrors how FileMark exports are consumed in practice: the developer hands the \texttt{feedback.md} artifact to a coding assistant, and the assistant decides which edits to make and applies them itself. Regenerating an entire 1{,}000-line file per request is not how such files are edited in practice, and pilot runs showed local models degenerating when asked to do so. An exploratory contract in which the model instead returns whole corrected functions and our harness splices them into the file by name lifts the mechanical application burden from the model. This is reported in full in Appendix~\ref{app:patch}.
```

**Feedback:** this paragraph is a good candidate to emphasize HAIC.

---

## Comment 8 (lines 363–364)

**Selected text:**
```
\textbf{The human in the loop.} These results do not speak to fully autonomous ``vibe coding,'' where no human reviews the code at all: without a person marking what should change, there is no feedback to anchor. What they quantify is the value of human-in-the-loop review. A human's localized judgment, captured cheaply as inline anchors, measurably improves both what the model gets right and what it costs to run \cite{bacchelli_expectations_2013, vaithilingam_expectation_2022, barke_grounded_2023}. In this sense the experiment is evidence for keeping people in GAI-assisted development workflows, not as a compliance formality but because their targeted attention is worth tokens and correctness. Read this way, the paper's two research questions are concerned about a human-AI collaboration mechanism. The first prices the reviewer's contribution: the same human judgment, delivered anchored rather than holistically, saves 22--58\% of frontier output tokens and adds $+5$ to $+7$ correctness points for three of five local models. The second maps where the collaboration pays off: on files of 100 lines or more, and with models capable of acting on the anchors.
```

**Feedback:** this paragraph could emphasize HAIC more as well.

---

## Comment 9 (line 365)

**Selected text:**
```
The user is still encouraged to use FileMark on larger files.
```

**Feedback:** expand on this sentence.

---

## Comment 10 (line 373)

**Selected text:**
```
In this paired, content-matched experiment, structured line-anchored delivery (the format FileMark exports) improved GAI-assisted code editing on two fronts --- efficiency and correctness.
```

**Feedback:** HAIC needs to be emphasized in the first sentence of the conclusion as well.

---

