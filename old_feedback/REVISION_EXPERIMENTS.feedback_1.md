# Feedback: REVISION_EXPERIMENTS.md
File: `/home/billy/Documents/Projects/research/filemark/filemark_usage/docs/REVISION_EXPERIMENTS.md`
Exported: 2026-10-09 13:04:00

---

## Comment 1 (lines 80–104)

**Selected text:**
```
option 1 below), using the calibrated rule.** One replicate of control and treatment
on all 18 large tasks for both Claude models, run under the same invocation as the new
arms. A cell (model x arm) shows drift if EITHER

- its token statistic, the median over the 18 tasks of log(new replicate / July
  13-replicate mean), falls outside its no-drift range below AND its size is at least
  half the model's minimum detectable token effect (Section 7: 7% for Opus, 14% for
  Sonnet); or
- 2 or more of its 18 tasks fail under lenient scoring (July: none failed).

No-drift ranges, from 20,000 resamples of the July data, two-sided 98.75% per cell
(familywise 5% across the four cells):

| Model | Arm | Flag if outside |
|---|---|---|
| claude-opus | control | -14.1% to +10.4% |
| claude-opus | treatment | -18.6% to +13.0% |
| claude-sonnet | control | -34.4% to +26.9% |
| claude-sonnet | treatment | -3.6% to +0.1% |

If any cell shows drift, the references are re-run within the wave at 3 replicates
(216 calls) before any new-arm contrast is computed. If none does, the July references
are used, and the paper discloses that new and July hosted runs were made months apart
under a newer CLI and changed CLAUDE.md files, and that this check can miss moderate
drift (for Sonnet control, shifts under about 27 to 34%).
```

**Feedback:** this is not happening, right? this is just what you were thinking of doing?

---

