#!/usr/bin/env Rscript
# var_probe.R — estimate within-cell variance of OUTPUT tokens (and score) to
# size the full run. Runs a few reps of given (model,task) under both arms,
# pairs by rep, and reports the SD of the paired log-output-token ratio +
# the N (pairs/cell) needed across a grid of (power, target effect).
# Writes nothing to results/results.csv (uses a scratch dir).

setwd(normalizePath("."))
source("R/json_min.R"); source("R/config.R"); source("R/apply_patch.R"); source("R/run_model.R")

args <- commandArgs(trailingOnly = TRUE)
model_name <- if (length(args) >= 1) args[1] else "claude-opus"
tasks <- if (length(args) >= 2) strsplit(args[2], ",")[[1]] else c("t4_lib_01", "t6_lib_01")
reps  <- if (length(args) >= 3) as.numeric(args[3]) else 6

model <- Filter(function(m) m$name == model_name, MODELS)[[1]]
scratch <- file.path(tempdir(), paste0("varprobe_", as.integer(runif(1,1,1e6))))
dir.create(scratch, recursive = TRUE, showWarnings = FALSE)

rows <- list()
for (tk in tasks) {
  td <- file.path("tasks", tk)
  for (rp in seq_len(reps)) for (arm in ARMS) {
    rd <- file.path(scratch, paste(tk, rp, arm, sep = "_"))
    cm <- tryCatch(call_model(model, td, arm, rp, rd), error = function(e) NULL)
    ot <- if (!is.null(cm)) cm$out_tokens else NA
    rows[[length(rows)+1L]] <- data.frame(task=tk, rep=rp, arm=arm,
      out_tokens=as.numeric(ot %||% NA), stringsAsFactors=FALSE)
    cat(sprintf("  %s rep%d %-9s out_tokens=%s\n", tk, rp, arm, ot %||% "NA"))
  }
}
df <- do.call(rbind, rows)
unlink(scratch, recursive = TRUE)

# pair control vs treatment by (task, rep); log-ratio of output tokens
w <- reshape(df, idvar=c("task","rep"), timevar="arm", direction="wide")
w <- w[is.finite(w$out_tokens.control) & is.finite(w$out_tokens.treatment) &
       w$out_tokens.control > 0 & w$out_tokens.treatment > 0, ]
w$logratio <- log(w$out_tokens.treatment / w$out_tokens.control)

cat("\n=== output tokens (control vs treatment) ===\n")
cat(sprintf("control:   mean=%.0f sd=%.0f cv=%.2f\n",
            mean(w$out_tokens.control), sd(w$out_tokens.control),
            sd(w$out_tokens.control)/mean(w$out_tokens.control)))
cat(sprintf("treatment: mean=%.0f sd=%.0f cv=%.2f\n",
            mean(w$out_tokens.treatment), sd(w$out_tokens.treatment),
            sd(w$out_tokens.treatment)/mean(w$out_tokens.treatment)))
sd_lr <- sd(w$logratio)
cat(sprintf("paired log-ratio: mean=%.3f (=> %.1f%% change), sd=%.3f, n=%d\n",
            mean(w$logratio), 100*(exp(mean(w$logratio))-1), sd_lr, nrow(w)))

# N (pairs per cell) needed across grid; delta on log scale = |log(1-effect)|
cat("\n=== required PAIRS per cell (paired t) using measured sd_logratio =", round(sd_lr,3), "===\n")
effects <- c(0.05, 0.10, 0.15); powers <- c(0.80, 0.90, 0.95)
tab <- sapply(powers, function(pw) sapply(effects, function(ef) {
  delta <- abs(log(1 - ef))
  ceiling(tryCatch(power.t.test(delta=delta, sd=sd_lr, sig.level=0.05, power=pw,
                                type="one.sample")$n, error=function(e) NA))
}))
dimnames(tab) <- list(effect=paste0(effects*100,"%"), power=powers)
print(tab)
cat("\n(With 6 tasks/tier, reps_needed = ceil(N / 6). Full run also gives reps x tasks pairs per cell.)\n")
