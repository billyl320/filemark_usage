# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t1_diag_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 5)

**Selected text:**
```
# add diagnostics below
```

**Feedback:** Store the residual standard error (the model's sigma) in a variable named 'rse'.

---

## Comment 2 (line 5)

**Selected text:**
```
# add diagnostics below
```

**Feedback:** Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'.

---

## Comment 3 (line 5)

**Selected text:**
```
# add diagnostics below
```

**Feedback:** Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'.

---

## Comment 4 (line 5)

**Selected text:**
```
# add diagnostics below
```

**Feedback:** Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'.

---

## Comment 5 (line 5)

**Selected text:**
```
# add diagnostics below
```

**Feedback:** Create a residuals-vs-fitted plot using base graphics and save it to plot.png.

---

