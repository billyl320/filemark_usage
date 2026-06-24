# FileMark vs. Direct Prompting — An Experiment in AI-Assisted R Model Building

This repository contains a fully reproducible experiment comparing two ways of
delivering the **same** requested code changes to generative-AI models when
performing R model-building tasks:

- **CONTROL** — the requested changes delivered as a single holistic plain prompt.
- **TREATMENT (FileMark)** — the *identical* changes delivered as a structured,
  line-anchored [FileMark](https://github.com/billyl320/filemark) `.feedback.md` file.

Because both arms are generated from the same canonical `changes.json`, the only
difference between them is the **delivery format** — isolating the effect of
FileMark's targeted, line-anchored feedback structure.

The study runs across **7 models** (5 local via Ollama, 2 Claude via the `claude`
CLI), uses a **paired design** (every task instance is run under both arms for
every model), and reports:

- **`run_status`** (3 levels): `error` (corrected code does not run) /
  `runs_fail` (runs but fails validation) / `correct` (runs and passes validation).
- **Efficiency**: token usage (smaller is better).
- **Constraint adherence**: generated scripts must be base R only.

All analysis code and figures are **base R** (no ggplot2, no tidyverse).

## Requirements

- R (≥ 4.5)
- [Ollama](https://ollama.com) with the local models pulled (see `R/config.R`)
- The `claude` CLI (Claude Code), authenticated
- `curl`
- A LaTeX toolchain (`pdflatex`, `bibtex`) for the paper and slides

## Models

Local (Ollama): `qwen2.5-coder:14b`, `qwen3-coder:30b`, `llama3.1:latest`,
`gemma3:27b`, `gemma4:26b`.
Claude (`claude -p --model`): `sonnet`, `opus`.

## Reproduce end-to-end

```bash
# 1. Generate task instances from parametric templates (deterministic)
Rscript R/gen_tasks.R

# 2. (sanity) drive the whole downstream pipeline on synthetic data — no model calls
Rscript R/synth_check.R

# 3. Pilot + power analysis (small; estimates required N)
Rscript R/harness.R --pilot
Rscript R/power.R

# 4. Full run (long; resumable — re-run to fill missing cells)
Rscript R/harness.R --full

# 5. Analysis + figures
Rscript R/analyze.R
Rscript R/figures.R

# 6. Build the paper and slides
( cd paper  && pdflatex main && bibtex main && pdflatex main && pdflatex main )
( cd slides && pdflatex main )
```

## Layout

```
templates/   parametric task templates (the generators)
tasks/       generated, committed task instances (full provenance)
R/           generation, harness, scoring, power, analysis, figures
results/     per-run artifacts, results.csv, power.txt, stats CSVs, plots
paper/       IEEE conference paper (LaTeX)
slides/      45-minute Beamer talk
```

## License

MIT — see [LICENSE](LICENSE).
