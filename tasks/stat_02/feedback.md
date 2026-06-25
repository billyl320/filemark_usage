# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/stat_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 3)

**Selected text:**
```
model <- lm(mpg ~ disp, data = d)
```

**Feedback:** This model omits an important predictor. Add 'hp' so the formula is mpg ~ disp + hp.

---

## Comment 2 (line 4)

**Selected text:**
```
print(coef(model))
```

**Feedback:** Printing only coefficients is insufficient. Replace this with storing summary(model) in a variable named 'model_summary' and printing it.

---

## Comment 3 (line 4)

**Selected text:**
```
print(coef(model))
```

**Feedback:** Also extract the adjusted R-squared and store it in a variable named 'adj_r2'.

---

