# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/stat_addvar_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 3)

**Selected text:**
```
model <- lm(rating ~ complaints, data = d)
```

**Feedback:** The model omits an important predictor. Add 'learning' so the formula is rating ~ complaints + learning.

---

