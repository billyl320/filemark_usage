# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 480)

**Selected text:**
```
res_15 <- analyze_block_15(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 488)

**Selected text:**
```
res_23 <- analyze_block_23(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 500)

**Selected text:**
```
res_35 <- analyze_block_35(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 513)

**Selected text:**
```
res_48 <- analyze_block_48(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

