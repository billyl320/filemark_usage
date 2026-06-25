# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/stat_addvar_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 3)

**Selected text:**
```
model <- lm(mpg ~ disp, data = d)
```

**Feedback:** The model omits an important predictor. Add 'hp' so the formula is mpg ~ disp + hp.

---

