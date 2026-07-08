# ---- helpers ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 10)] <- NA
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_4 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_6 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_7 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_8 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_9 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_10 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_11 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_12 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_13 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_14 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_15 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_16 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_17 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_18 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_19 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_20 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)  # Fixed: added x2
}
analyze_block_21 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_22 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_23 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_24 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_25 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_26 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_27 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_28 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_29 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))  # Fixed: changed from >0 to >1
}
analyze_block_30 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_31 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_32 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_33 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_34 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_35 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_36 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_37 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_38 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_39 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))  # Fixed: changed from >0 to >1
}
analyze_block_40 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_41 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_42 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_43 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_44 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_45 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_46 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_47 <- function(d) {
  list(gm_y_by_g = tapply(d$y, d$g, mean))  # Fixed: changed from median to mean
}
analyze_block_48 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_49 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_50 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_51 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_52 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_53 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_54 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_55 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_56 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_57 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_58 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_59 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_60 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_61 <- function(d) {
  list(mu_x3 = mean(d$x3, na.rm = TRUE))  # Fixed: added na.rm = TRUE
}
analyze_block_62 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_63 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_64 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_65 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_66 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_67 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_68 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_69 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_70 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_71 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_72 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_73 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_74 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_75 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_76 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_77 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_78 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_79 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_80 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_81 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_82 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_83 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_84 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_85 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_86 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_87 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_88 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_89 <- function(d) {
  list(r2 = summary(lm(y ~ x1 + x2, data = d))$r.squared)
}
analyze_block_90 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_91 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_92 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_93 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_94 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_95 <- function(d) {
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_96 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_97 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_98 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_99 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_100 <- function(d) {
  list(sd_y = sd(d$y))
}

# ---- You may want to add a function to run all blocks ----
run_all_blocks <- function(d) {
  blocks <- lapply(1:100, function(i) {
    paste0("analyze_block_", i)
  })
  results <- list()
  for (i in 1:100) {
    results[[paste0("block_", i)]] <- do.call(get(paste0("analyze_block_", i)), list(d))
  }
  return(results)
}
