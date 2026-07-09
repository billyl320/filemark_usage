# Feedback: main.tex
File: `/home/billy/Documents/Projects/research/filemark_usage/paper/main.tex`
Exported: 2026-07-09 11:38:40

---

## Comment 1 (lines 51–68)

**Selected text:**
```
Generative AI (GAI) systems are an increasingly common way to edit and repair source code. Every such interaction has a price. The tokens a model generates drive its inference cost, its latency, and its energy consumption \cite{schwartz_green_2020, luccioni_power_2024}. Some aspects of this cost are well understood, such as the pricing of hosted models per generated token. However, the effect of \emph{how feedback is delivered} to the model on that cost is not well understood.

One way developers already deliver feedback is through code review. Modern code review is localized: reviewers attach specific comments to specific lines, and this granularity is central to how review functions as a quality practice \cite{bacchelli_expectations_2013}. However, AI assistants are typically given feedback in a different form, as a single holistic prompt. FileMark \cite{lamberti_filemark_2026} brings the localized form to AI workflows. It is an extension for VS Code and VSCodium that records pull-request-style inline comments on any file, without requiring a repository or pull request, and exports them to a structured \texttt{.feedback.md} artifact intended to be handed to an AI assistant.

Large pre-trained language models are strong program repairers, outperforming dedicated repair techniques when prompted directly \cite{xia_automated_2023}. Benchmarks such as SWE-bench evaluate models on repository-scale issue resolution \cite{jimenez_swebench_2024}, and EvalPlus shows that rigorous, test-augmented evaluation frequently overturns optimistic correctness claims \cite{liu_is_2023}. We adopt the same execution-based standard --- every generated script is run in a sandbox and validated against ground truth recomputed from the executed data --- but our object of study is the feedback format rather than the model.

Bacchelli and Bird's study of modern code review at Microsoft established that review value concentrates in localized, line-level comments, while also documenting the effort such reviews demand \cite{bacchelli_expectations_2013}. Subsequent work automated parts of the review loop with pre-trained models, learning to generate review comments and to revise code in response to them \cite{tufano_using_2022, li_automating_2022}. Our work inverts this direction: rather than generating review comments, we ask whether \emph{human-authored} line-anchored comments, exported in a structured machine-readable format, make an AI editor more effective than the same feedback expressed holistically.

Prompt formulation is known to change model behavior substantially \cite{wei_chainofthought_2022}. Studies of AI pair programming find that programmers struggle most when they must locate and repair the \emph{misalignment} between intent and generated code \cite{vaithilingam_expectation_2022, barke_grounded_2023}; line-anchored feedback is a natural mechanism for communicating exactly that misalignment. To our knowledge, no prior controlled experiment isolates the causal effect of line anchoring while holding feedback content fixed.

The energy and monetary costs of deep learning have been quantified for training \cite{strubell_energy_2019} and, more recently, for deployment, where inference dominates lifetime cost for widely used systems \cite{luccioni_power_2024}. Green AI argues that efficiency should be a first-class evaluation criterion alongside accuracy \cite{schwartz_green_2020}. We follow that prescription: token efficiency is a co-primary endpoint of this study, not an afterthought. Finally, our fully scripted, seeded, and versioned pipeline responds to persistent reproducibility gaps in AI research \cite{gundersen_state_2018}.

This raises a precise empirical question: holding the requested changes constant, does delivering them as structured, line-anchored feedback yield better outcomes than an equivalent holistic prompt? Further, does the answer depend on the capability of the model and on the size of the file being edited? Two outcomes matter here. The first is \textbf{token efficiency}, the number of tokens the model generates to implement the changes. This is the quantity an organization pays for, waits on, and burns energy over. The second is \textbf{correctness}, whether the model actually implements the requested changes. Any efficiency claim must hold correctness constant to be meaningful. Thus, an experiment that isolates feedback format from feedback content would provide valuable insight into both the cost and the quality of AI-assisted editing.

To answer this question, we provide a controlled, paired, and fully reproducible experiment. We construct a content-matched design that isolates feedback \emph{structure} from feedback \emph{content}, so that the two arms differ only in delivery format. We evaluate seven local and frontier models on a tiered, parametric benchmark of base-R model-building tasks spanning six file-size tiers, from under 10 to over 1{,}000 lines. We show that line-anchored feedback cuts generation cost by 22--38\% overall, and by 36--59\% on files of 100 lines or more, where correctness is already saturated. We also show that it improves correctness where models have headroom. All tasks, harness code, raw model outputs, and analyses are released for reproduction.
```

**Feedback:** using this format instead where it follows my format of my paper seen on https://arxiv.org/abs/2201.11864.  Make sure the intro folloqs a similar writing style as that paper.

---

## Comment 2 (lines 95–97)

**Selected text:**
```
T4 & 100--500 & 6 & function patch $+$ splice \\
T5 & 500--1{,}000 & 6 & function patch $+$ splice \\
T6 & $\geq$1{,}000 & 6 & function patch $+$ splice \\
```

**Feedback:** the output contract needs to be updated here, right?

---

## Comment 3 (lines 367–369)

**Selected text:**
```
\end{document}
```

**Feedback:** there is no appendix with the function patch and splice results here.

---

