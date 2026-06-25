# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/stat_addvar_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 3)

**Selected text:**
```
model <- lm(mpg ~ wt, data = d)
```

**Feedback:** The model omits an important predictor. Add 'hp' so the formula is mpg ~ wt + hp.

---

