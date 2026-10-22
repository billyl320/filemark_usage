#!/usr/bin/env Rscript
# damage_map.R: which original local runs the 4,096-token context window damaged, by model
# and tier (revision R1; documented in docs/REVISION_R1.md, Section 2). A run is damaged if
# its prompt was cut (prompt_tokens reached 4,096) or, with the whole prompt read, if the
# answer pushed the exchange to the window (prompt_tokens + out_tokens >= 4,096), which cut
# the answer. Main experiment (local rows) and the function-patch wave (T4-T6).
#
#   Rscript R/damage_map.R      # writes results/truncation_damage_by_tier.csv
setwd(normalizePath("."))
m <- read.csv("results/results_main_agentic.csv", stringsAsFactors = FALSE)
p <- read.csv("results/results_local.csv", stringsAsFactors = FALSE)
d <- rbind(m[m$provider == "ollama", ], p[p$tier %in% c("T4", "T5", "T6"), ])
d$input_cut <- d$prompt_tokens >= 4096
d$answer_cut <- !d$input_cut & (d$prompt_tokens + d$out_tokens) >= 4096
a <- aggregate(cbind(runs = 1, input_cut, answer_cut) ~ model + tier, d, sum)
a$damaged <- a$input_cut + a$answer_cut
write.csv(a[order(a$tier, a$model), ], "results/truncation_damage_by_tier.csv", row.names = FALSE)
cat(sprintf("local runs %d, damaged %d (prompt cut %d, answer cut %d)\n", sum(a$runs), sum(a$damaged),
            sum(a$input_cut), sum(a$answer_cut)))
