# Feedback: figures.R
File: `/home/billy/Documents/Projects/research/filemark_usage/R/figures.R`
Exported: 2026-07-11 19:27:50

---

## Comment 1 (lines 86–87)

**Selected text:**
```
text(1.5, 10^(usr[4] - 0.10 * (usr[4] - usr[3])), sig, cex = 1.6, font = 2,
       col = if (sig %in% c("", "n.s.")) "grey40" else "black")
```

**Feedback:** cannot see the n.s. since it overlaps with the boxplots.  perhaps putting it towards the bottom to help visualize would make this better? make it consistent the location of this text (even if it is *) to be consistent across the different models.

---

## Comment 2 (line 159)

**Selected text:**
```
Fig 5: run-status by model
```

**Feedback:** this is no longer figure 5 (if I understand correctly).  do an audit to make sure these comments are correct.

---

## Comment 3 (lines 163–188)

**Selected text:**
```
png(file.path(plotdir, "fig_runstatus.png"), width = 2600, height = 1500,
    res = 150, pointsize = 26)
par(mfrow = c(2, 4), oma = c(0, 0, 3, 0))
bold_par(mar = c(3.2, 4.2, 3, 0.8))
for (mm in models) {
  mat <- sapply(c("control", "treatment"), function(aa) {
    sub <- d[d$model == mm & d$arm == aa, ]
    c(error = mean(sub$run_status == "error"),
      fail  = mean(sub$run_status == "runs_fail"),
      correct = mean(sub$run_status == "correct"))
  })   # 3 statuses x 2 arms
  barplot(t(mat), beside = TRUE, col = rep(cols, 3), ylim = c(0, 1.1),
          names.arg = c("error", "fail", "correct"),
          ylab = "Proportion", main = short(mm), cex.main = 1.25,
          cex.names = 1.05)
}
plot.new()
legend("left", legend = c("Control", "Treatment", "(FileMark)"),
       fill = c(cols, NA), border = c("black", "black", NA),
       bty = "n", cex = 1.0, text.font = 2)
mtext("Run status by model: control vs. treatment within each category",
      outer = TRUE, cex = 1.25, font = 2)
dev.off()

cat("Figures written to", plotdir, "\n")
```

**Feedback:** create this plot also for the appendix experiment to show how patching does.

---

