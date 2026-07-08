# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- sample(c(1:10, NA), n, replace = TRUE)
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, g, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  table(d$g)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  mean(d$x2)
}

analyze_block_5 <- function(d) {
  sd(d$y)
}

analyze_block_6 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_7 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_8 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_11 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  sd(d$x1)
}

analyze_block_13 <- function(d) {
  summary(d$x2)
}

analyze_block_14 <- function(d) {
  table(d$g)
}

analyze_block_15 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_16 <- function(d) {
  mean(d$y)
}

analyze_block_17 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_19 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_20 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_21 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_22 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_23 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_24 <- function(d) {
  sd(d$x1)
}

analyze_block_25 <- function(d) {
  summary(d$x1)
}

analyze_block_26 <- function(d) {
  table(d$g)
}

analyze_block_27 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_28 <- function(d) {
  mean(d$x2)
}

analyze_block_29 <- function(d) {
  sd(d$y)
}

analyze_block_30 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_31 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_32 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_33 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_34 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_35 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_36 <- function(d) {
  sd(d$x1)
}

analyze_block_37 <- function(d) {
  summary(d$x2)
}

analyze_block_38 <- function(d) {
  table(d$g)
}

analyze_block_39 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_40 <- function(d) {
  mean(d$y)
}

analyze_block_41 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_43 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_44 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_45 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_46 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_47 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_48 <- function(d) {
  sd(d$x1)
}

analyze_block_49 <- function(d) {
  summary(d$x1)
}

analyze_block_50 <- function(d) {
  table(d$g)
}

analyze_block_51 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_52 <- function(d) {
  mean(d$x2)
}

analyze_block_53 <- function(d) {
  sd(d$y)
}

analyze_block_54 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_55 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_56 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_57 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_58 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_59 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
  sd(d$x1)
}

analyze_block_61 <- function(d) {
  summary(d$x2)
}

analyze_block_62 <- function(d) {
  table(d$g)
}

analyze_block_63 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_64 <- function(d) {
  mean(d$y)
}

analyze_block_65 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_67 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_68 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_69 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_70 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_71 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_72 <- function(d) {
  sd(d$x1)
}

analyze_block_73 <- function(d) {
  summary(d$x1)
}

analyze_block_74 <- function(d) {
  table(d$g)
}

analyze_block_75 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_76 <- function(d) {
  mean(d$x2)
}

analyze_block_77 <- function(d) {
  sd(d$y)
}

analyze_block_78 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_79 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_80 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_81 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_82 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_83 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_84 <- function(d) {
  sd(d$x1)
}

analyze_block_85 <- function(d) {
  summary(d$x2)
}

analyze_block_86 <- function(d) {
  table(d$g)
}

analyze_block_87 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_88 <- function(d) {
  mean(d$y)
}

analyze_block_89 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_90 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_91 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_92 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_93 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_94 <- function(d) {
  length(which(d$x1 > 1))
}

analyze_block_95 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_96 <- function(d) {
  sd(d$x1)
}

analyze_block_97 <- function(d) {
  summary(d$x1)
}

analyze_block_98 <- function(d) {
  table(d$g)
}

analyze_block_99 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_100 <- function(d) {
  mean(d$x2)
}

# ---- main ----
d <- make_data()

# Standardize x1
d$x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)

# Run all analyses
results <- list()
for (i in 1:100) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}
