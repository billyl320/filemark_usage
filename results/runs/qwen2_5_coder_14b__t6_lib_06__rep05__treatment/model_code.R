# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- sample(50:100, 1)
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rexp(n)
  g <- factor(sample(c("A", "B"), n, replace = TRUE))
  data.frame(x1, x2, x3, g)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # [block 1]
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  # [block 2]
  var(d$x2)
}

analyze_block_3 <- function(d) {
  # [block 3]
  sd(d$x3)
}

analyze_block_4 <- function(d) {
  # [block 4]
  table(d$g)
}

analyze_block_5 <- function(d) {
  # [block 5]
  mean(d$x1[d$g == "A"])
}

analyze_block_6 <- function(d) {
  # [block 6]
  median(d$x2[d$g == "B"])
}

analyze_block_7 <- function(d) {
  # [block 7]
  sd(d$x3[d$g == "A"])
}

analyze_block_8 <- function(d) {
  # [block 8]
  cor(d$x1, d$x2)
}

analyze_block_9 <- function(d) {
  # [block 9]
  cov(d$x1, d$x3)
}

analyze_block_10 <- function(d) {
  # [block 10]
  t.test(d$x1 ~ d$g)$p.value
}

analyze_block_11 <- function(d) {
  # [block 11]
  wilcox.test(d$x2 ~ d$g)$p.value
}

analyze_block_12 <- function(d) {
  # [block 12]
  lm(x3 ~ x1 + x2, data = d)$coefficients
}

analyze_block_13 <- function(d) {
  # [block 13]
  anova(lm(x3 ~ g, data = d))$p.value
}

analyze_block_14 <- function(d) {
  # [block 14]
  mean(d$x1[d$x1 > 0])
}

analyze_block_15 <- function(d) {
  # [block 15]
  median(d$x2[d$x2 < 0.5])
}

analyze_block_16 <- function(d) {
  # [block 16]
  sd(d$x3[d$x3 > mean(d$x3)])
}

analyze_block_17 <- function(d) {
  # [block 17]
  cor(d$x1, d$x2, method = "spearman")
}

analyze_block_18 <- function(d) {
  # [block 18]
  cov(d$x1, d$x3, use = "complete.obs")
}

analyze_block_19 <- function(d) {
  # [block 19]
  t.test(d$x1[d$g == "A"], mu = mean(d$x1[d$g == "B"]))$p.value
}

analyze_block_20 <- function(d) {
  # [block 20]
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_21 <- function(d) {
  # [block 21]
  mu <- mean(d$x3, na.rm = TRUE)
  mu
}

analyze_block_22 <- function(d) {
  # [block 22]
  sd(d$x1[d$g == "A"])
}

analyze_block_23 <- function(d) {
  # [block 23]
  var(d$x2[d$g == "B"])
}

analyze_block_24 <- function(d) {
  # [block 24]
  cor(d$x1, d$x3)
}

analyze_block_25 <- function(d) {
  # [block 25]
  cov(d$x1, d$x2)
}

analyze_block_26 <- function(d) {
  # [block 26]
  lm(x3 ~ x1 + g, data = d)$coefficients
}

analyze_block_27 <- function(d) {
  # [block 27]
  anova(lm(x2 ~ g, data = d))$p.value
}

analyze_block_28 <- function(d) {
  # [block 28]
  mean(d$x1[d$x1 > mean(d$x1)])
}

analyze_block_29 <- function(d) {
  # [block 29]
  median(d$x2[d$x2 < median(d$x2)])
}

analyze_block_30 <- function(d) {
  # [block 30]
  sd(d$x3[d$x3 > sd(d$x3)])
}

analyze_block_31 <- function(d) {
  # [block 31]
  cor(d$x1, d$x2, method = "kendall")
}

analyze_block_32 <- function(d) {
  # [block 32]
  cov(d$x1, d$x3, use = "pairwise.complete.obs")
}

analyze_block_33 <- function(d) {
  # [block 33]
  t.test(d$x1[d$g == "A"], mu = mean(d$x1[d$g == "B"]), var.equal = TRUE)$p.value
}

analyze_block_34 <- function(d) {
  # [block 34]
  cnt <- sum(d$x1 > 0)
  cnt
}

analyze_block_35 <- function(d) {
  # [block 35]
  mu <- mean(d$x3, na.rm = TRUE)
  mu
}

analyze_block_36 <- function(d) {
  # [block 36]
  sd(d$x1[d$g == "A"])
}

analyze_block_37 <- function(d) {
  # [block 37]
  var(d$x2[d$g == "B"])
}

analyze_block_38 <- function(d) {
  # [block 38]
  cor(d$x1, d$x3)
}

analyze_block_39 <- function(d) {
  # [block 39]
  cov(d$x1, d$x2)
}

analyze_block_40 <- function(d) {
  # [block 40]
  lm(x3 ~ x1 + g, data = d)$coefficients
}

analyze_block_41 <- function(d) {
  # [block 41]
  anova(lm(x2 ~ g, data = d))$p.value
}

analyze_block_42 <- function(d) {
  # [block 42]
  mean(d$x1[d$x1 > mean(d$x1)])
}

analyze_block_43 <- function(d) {
  # [block 43]
  median(d$x2[d$x2 < median(d$x2)])
}

analyze_block_44 <- function(d) {
  # [block 44]
  sd(d$x3[d$x3 > sd(d$x3)])
}

analyze_block_45 <- function(d) {
  # [block 45]
  cor(d$x1, d$x2, method = "pearson")
}

analyze_block_46 <- function(d) {
  # [block 46]
  cov(d$x1, d$x3)
}

analyze_block_47 <- function(d) {
  # [block 47]
  lm(x3 ~ x1 + g, data = d)$coefficients
}

analyze_block_48 <- function(d) {
  # [block 48]
  anova(lm(x2 ~ g, data = d))$p.value
}

analyze_block_49 <- function(d) {
  # [block 49]
  mean(d$x1[d$x1 > mean(d$x1)])
}

analyze_block_50 <- function(d) {
  # [block 50]
  median(d$x2[d$x2 < median(d$x2)])
}

analyze_block_51 <- function(d) {
  # [block 51]
  sd(d$x3[d$x3 > sd(d$x3)])
}

analyze_block_52 <- function(d) {
  # [block 52]
  cor(d$x1, d$x2, method = "spearman")
}

analyze_block_53 <- function(d) {
  # [block 53]
  cov(d$x1, d$x3, use = "complete.obs")
}

analyze_block_54 <- function(d) {
  # [block 54]
  t.test(d$x1[d$g == "A"], mu = mean(d$x1[d$g == "B"]))$p.value
}

analyze_block_55 <- function(d) {
  # [block 55]
  cnt <- sum(d$x1 > 0)
  cnt
}

analyze_block_56 <- function(d) {
  # [block 56]
  mu <- mean(d$x3, na.rm = TRUE)
  mu
}

analyze_block_57 <- function(d) {
  # [block 57]
  sd(d$x1[d$g == "A"])
}

analyze_block_58 <- function(d) {
  # [block 58]
  var(d$x2[d$g == "B"])
}

analyze_block_59 <- function(d) {
  # [block 59]
  z_score <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mean(z_score)
}

analyze_block_60 <- function(d) {
  # [block 60]
  cnt <- sum(d$x1 > 0)
  cnt
}

# ---- driver code ----

set.seed(42)
d <- make_data()

res <- list()
for (i in 1:60) {
  fun_name <- paste0("analyze_block_", i)
  res[[fun_name]] <- do.call(fun_name, list(d))
}

print(res)
