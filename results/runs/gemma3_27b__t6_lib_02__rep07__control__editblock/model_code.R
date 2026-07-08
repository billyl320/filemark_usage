# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  
  # Introduce some missing values
  y[sample(1:n, 10)] <- NA
  
  data.frame(x1, x2, x3, x4, y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(d)) }
analyze_block_2 <- function(d) { list(mean(d$x1, na.rm = TRUE)) }
analyze_block_3 <- function(d) { list(sd(d$x1, na.rm = TRUE)) }
analyze_block_4 <- function(d) { list(table(d$x4)) }
analyze_block_5 <- function(d) { list(cor(d$x1, d$y, use = "complete.obs")) }
analyze_block_6 <- function(d) { list(mean(d$y, na.rm = TRUE)) }
analyze_block_7 <- function(d) { list(sd(d$y, na.rm = TRUE)) }
analyze_block_8 <- function(d) { list(summary(d$x2)) }
analyze_block_9 <- function(d) { list(mean(d$x2, na.rm = TRUE)) }
analyze_block_10 <- function(d) { list(sd(d$x2, na.rm = TRUE)) }
analyze_block_11 <- function(d) { list(cor(d$x2, d$y, use = "complete.obs")) }
analyze_block_12 <- function(d) { list(table(d$x3)) }
analyze_block_13 <- function(d) { list(mean(d$x3, na.rm = TRUE)) }
analyze_block_14 <- function(d) { list(sd(d$x3, na.rm = TRUE)) }
analyze_block_15 <- function(d) { list(cor(d$x3, d$y, use = "complete.obs")) }
analyze_block_16 <- function(d) { list(summary(lm(y ~ x1, data = d))) }
analyze_block_17 <- function(d) { list(summary(lm(y ~ x2, data = d))) }
analyze_block_18 <- function(d) { list(summary(lm(y ~ x3, data = d))) }
analyze_block_19 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_20 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d))) }
analyze_block_21 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d))) }
analyze_block_22 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_23 <- function(d) { list(table(d$x4, d$y)) }
analyze_block_24 <- function(d) { list(mean(d$y[d$x4 == "A"], na.rm = TRUE)) }
analyze_block_25 <- function(d) { list(mean(d$y[d$x4 == "B"], na.rm = TRUE)) }
analyze_block_26 <- function(d) { list(mean(d$y[d$x4 == "C"], na.rm = TRUE)) }
analyze_block_27 <- function(d) { list(sd(d$y[d$x4 == "A"], na.rm = TRUE)) }
analyze_block_28 <- function(d) { list(sd(d$y[d$x4 == "B"], na.rm = TRUE)) }
analyze_block_29 <- function(d) { list(sd(d$y[d$x4 == "C"], na.rm = TRUE)) }
analyze_block_30 <- function(d) { list(cor(d$x1, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_31 <- function(d) { list(cor(d$x2, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_32 <- function(d) { list(cor(d$x3, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_33 <- function(d) { list(summary(lm(y ~ x1, data = d))$coefficients[1,1]) }
analyze_block_34 <- function(d) { list(summary(lm(y ~ x2, data = d))$coefficients[1,1]) }
analyze_block_35 <- function(d) { list(summary(lm(y ~ x3, data = d))$coefficients[1,1]) }
analyze_block_36 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))$coefficients[2,1]) }
analyze_block_37 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d))$coefficients[2,1]) }
analyze_block_38 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d))$coefficients[2,1]) }
analyze_block_39 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2,1]) }
analyze_block_40 <- function(d) { list(length(which(d$x1 > 1))) } # Changed > 0 to > 1
analyze_block_41 <- function(d) { list(length(which(d$x2 > 1))) } # Changed > 0 to > 1
analyze_block_42 <- function(d) { list(length(which(d$x3 > 1))) } # Changed > 0 to > 1
analyze_block_43 <- function(d) { list(mean(d$x1[d$x1 > 1], na.rm = TRUE)) } # Changed > 0 to > 1
analyze_block_44 <- function(d) { list(mean(d$x2[d$x2 > 1], na.rm = TRUE)) } # Changed > 0 to > 1
analyze_block_45 <- function(d) { list(mean(d$x3[d$x3 > 1], na.rm = TRUE)) } # Changed > 0 to > 1
analyze_block_46 <- function(d) { list(aggregate(y ~ x4, data = d, FUN = mean)) } # Changed median to mean
analyze_block_47 <- function(d) { list(aggregate(y ~ x4, data = d, FUN = sd)) } # Changed median to mean
analyze_block_48 <- function(d) { list(mean(d$x3, na.rm = TRUE)) } # Added na.rm = TRUE
analyze_block_49 <- function(d) { list(sd(d$x3, na.rm = TRUE)) } # Added na.rm = TRUE
analyze_block_50 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_51 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d))) }
analyze_block_52 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d))) }
analyze_block_53 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_54 <- function(d) { list(table(d$x4, d$y)) }
analyze_block_55 <- function(d) { list(mean(d$y[d$x4 == "A"], na.rm = TRUE)) }
analyze_block_56 <- function(d) { list(mean(d$y[d$x4 == "B"], na.rm = TRUE)) }
analyze_block_57 <- function(d) { list(mean(d$y[d$x4 == "C"], na.rm = TRUE)) }
analyze_block_58 <- function(d) { list(sd(d$y[d$x4 == "A"], na.rm = TRUE)) }
analyze_block_59 <- function(d) { list(sd(d$y[d$x4 == "B"], na.rm = TRUE)) }
analyze_block_60 <- function(d) { list(sd(d$y[d$x4 == "C"], na.rm = TRUE)) }
analyze_block_61 <- function(d) { list(cor(d$x1, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_62 <- function(d) { list(cor(d$x2, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_63 <- function(d) { list(cor(d$x3, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_64 <- function(d) { list(summary(lm(y ~ x1, data = d))$coefficients[1,1]) }
analyze_block_65 <- function(d) { list(summary(lm(y ~ x2, data = d))$coefficients[1,1]) }
analyze_block_66 <- function(d) { list(summary(lm(y ~ x3, data = d))$coefficients[1,1]) }
analyze_block_67 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))$coefficients[2,1]) }
analyze_block_68 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d))$coefficients[2,1]) }
analyze_block_69 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d))$coefficients[2,1]) }
analyze_block_70 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2,1]) }
analyze_block_71 <- function(d) { list(length(which(d$x1 > 1))) } # Changed > 0 to > 1
analyze_block_72 <- function(d) { list(length(which(d$x2 > 1))) } # Changed > 0 to > 1
analyze_block_73 <- function(d) { list(length(which(d$x3 > 1))) } # Changed > 0 to > 1
analyze_block_74 <- function(d) { list(mean(d$x1[d$x1 > 1], na.rm = TRUE)) } # Changed > 0 to > 1
analyze_block_75 <- function(d) { list(mean(d$x2[d$x2 > 1], na.rm = TRUE)) } # Changed > 0 to > 1
analyze_block_76 <- function(d) { list(mean(d$x3[d$x3 > 1], na.rm = TRUE)) } # Changed > 0 to > 1
analyze_block_77 <- function(d) { list(aggregate(y ~ x4, data = d, FUN = mean)) } # Changed median to mean
analyze_block_78 <- function(d) { list(aggregate(y ~ x4, data = d, FUN = sd)) } # Changed median to mean
analyze_block_79 <- function(d) { list(mean(d$x3, na.rm = TRUE)) } # Added na.rm = TRUE
analyze_block_80 <- function(d) { list(sd(d$x3, na.rm = TRUE)) } # Added na.rm = TRUE
analyze_block_81 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_82 <- function(d) { list(summary(lm(y ~ x1 + x3, data = d))) }
analyze_block_83 <- function(d) { list(summary(lm(y ~ x2 + x3, data = d))) }
analyze_block_84 <- function(d) { list(summary(lm(y ~ x1 + x2 + x3, data = d))) }
analyze_block_85 <- function(d) { list(table(d$x4, d$y)) }
analyze_block_86 <- function(d) { list(mean(d$y[d$x4 == "A"], na.rm = TRUE)) }
analyze_block_87 <- function(d) { list(mean(d$y[d$x4 == "B"], na.rm = TRUE)) }
analyze_block_88 <- function(d) { list(mean(d$y[d$x4 == "C"], na.rm = TRUE)) }
analyze_block_89 <- function(d) { list(sd(d$y[d$x4 == "A"], na.rm = TRUE)) }
analyze_block_90 <- function(d) { list(sd(d$y[d$x4 == "B"], na.rm = TRUE)) }
analyze_block_91 <- function(d) { list(sd(d$y[d$x4 == "C"], na.rm = TRUE)) }
analyze_block_92 <- function(d) { list(cor(d$x1, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_93 <- function(d) { list(cor(d$x2, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_94 <- function(d) { list(cor(d$x3, d$y, method = "spearman", use = "complete.obs")) }
analyze_block_95 <- function(d) { list(summary(lm(y ~ x1, data = d))$coefficients[1,1]) }
