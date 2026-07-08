# ---- helpers ----
make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- x1 + x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_4 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_7 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_8 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}
analyze_block_9 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}
analyze_block_10 <- function(d) {
  list(n = nrow(d))
}
analyze_block_11 <- function(d) {
  list(n_A = sum(d$g == "A"))
}
analyze_block_12 <- function(d) {
  list(n_B = sum(d$g == "B"))
}
analyze_block_13 <- function(d) {
  list(n_C = sum(d$g == "C"))
}
analyze_block_14 <- function(d) {
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}
analyze_block_15 <- function(d) {
  list(mean_x1_B = mean(d$x1[d$g == "B"]))
}
analyze_block_16 <- function(d) {
  list(mean_x1_C = mean(d$x1[d$g == "C"]))
}
analyze_block_17 <- function(d) {
  list(mean_x2_A = mean(d$x2[d$g == "A"]))
}
analyze_block_18 <- function(d) {
  list(mean_x2_B = mean(d$x2[d$g == "B"]))
}
analyze_block_19 <- function(d) {
  list(mean_x2_C = mean(d$x2[d$g == "C"]))
}
analyze_block_20 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_21 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_22 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}
analyze_block_23 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_24 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_25 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}
analyze_block_26 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_27 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_28 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_29 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_30 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_31 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_32 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_33 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}
analyze_block_34 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}
analyze_block_35 <- function(d) {
  list(n = nrow(d))
}
analyze_block_36 <- function(d) {
  list(n_A = sum(d$g == "A"))
}
analyze_block_37 <- function(d) {
  list(n_B = sum(d$g == "B"))
}
analyze_block_38 <- function(d) {
  list(n_C = sum(d$g == "C"))
}
analyze_block_39 <- function(d) {
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}
analyze_block_40 <- function(d) {
  list(mean_x1_B = mean(d$x1[d$g == "B"]))
}
analyze_block_41 <- function(d) {
  list(mean_x1_C = mean(d$x1[d$g == "C"]))
}
analyze_block_42 <- function(d) {
  list(mean_x2_A = mean(d$x2[d$g == "A"]))
}
analyze_block_43 <- function(d) {
  list(mean_x2_B = mean(d$x2[d$g == "B"]))
}
analyze_block_44 <- function(d) {
  list(mean_x2_C = mean(d$x2[d$g == "C"]))
}
analyze_block_45 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_46 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_47 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}
analyze_block_48 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_49 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_50 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}
analyze_block_51 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_52 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_53 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_54 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_55 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_56 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_57 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_58 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}
analyze_block_59 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}
analyze_block_60 <- function(d) {
  list(n = nrow(d))
}
analyze_block_61 <- function(d) {
  list(n_A = sum(d$g == "A"))
}
analyze_block_62 <- function(d) {
  list(n_B = sum(d$g == "B"))
}
analyze_block_63 <- function(d) {
  list(n_C = sum(d$g == "C"))
}
analyze_block_64 <- function(d) {
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}
analyze_block_65 <- function(d) {
  list(mean_x1_B = mean(d$x1[d$g == "B"]))
}
analyze_block_66 <- function(d) {
  list(mean_x1_C = mean(d$x1[d$g == "C"]))
}
analyze_block_67 <- function(d) {
  list(mean_x2_A = mean(d$x2[d$g == "A"]))
}
analyze_block_68 <- function(d) {
  list(mean_x2_B = mean(d$x2[d$g == "B"]))
}
analyze_block_69 <- function(d) {
  list(mean_x2_C = mean(d$x2[d$g == "C"]))
}
analyze_block_70 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_71 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_72 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}
analyze_block_73 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_74 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_75 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}
analyze_block_76 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_77 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_78 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_79 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_80 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_81 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_82 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_83 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}
analyze_block_84 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}
analyze_block_85 <- function(d) {
  list(n = nrow(d))
}
analyze_block_86 <- function(d) {
  list(n_A = sum(d$g == "A"))
}
analyze_block_87 <- function(d) {
  list(n_B = sum(d$g == "B"))
}
analyze_block_88 <- function(d) {
  list(n_C = sum(d$g == "C"))
}
analyze_block_89 <- function(d) {
  list(mean_x1_A = mean(d$x1[d$g == "A"]))
}
analyze_block_90 <- function(d) {
  list(mean_x1_B = mean(d$x1[d$g == "B"]))
}
analyze_block_91 <- function(d) {
  list(mean_x1_C = mean(d$x1[d$g == "C"]))
}
analyze_block_92 <- function(d) {
  list(mean_x2_A = mean(d$x2[d$g == "A"]))
}
analyze_block_93 <- function(d) {
  list(mean_x2_B = mean(d$x2[d$g == "B"]))
}
analyze_block_94 <- function(d) {
  list(mean_x2_C = mean(d$x2[d$g == "C"]))
}
analyze_block_95 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_96 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_97 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}
analyze_block_98 <- function(d) {
  list(mean_y_A = mean(d$y[d$g == "A"]))
}
analyze_block_99 <- function(d) {
  list(mean_y_B = mean(d$y[d$g == "B"]))
}
analyze_block_100 <- function(d) {
  list(mean_y_C = mean(d$y[d$g == "C"]))
}

# ---- driver ----
d <- make_data()

# Run all analysis blocks
results <- list()
for (i in 1:100) {
  block_name <- paste0("analyze_block_", i)
  results[[i]] <- do.call(block_name, list(d))
}

# Print results
print(results)
