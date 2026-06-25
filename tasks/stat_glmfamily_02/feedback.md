# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/stat_glmfamily_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 4)

**Selected text:**
```
model <- glm(vs ~ wt, data = d, family = gaussian)
```

**Feedback:** The outcome is binary (0/1), so family = gaussian is wrong. Use family = binomial for logistic regression.

---

