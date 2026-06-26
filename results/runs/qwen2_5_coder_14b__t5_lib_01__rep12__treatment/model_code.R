# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rbinom(n, size = 1, prob = 0.6)
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 3 + 0.5 * x1 + 2 * x2 + ifelse(g == "A", 1, -1) + rnorm(n, sd = 1)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  # [block 1]
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
  # [block 2]
  list(sd_x1 = sd(d$x1), var_x1 = var(d$x1))
}

analyze_block_3 <- function(d) {
  # [block 3]
  list(range_x1 = range(d$x1))
}

analyze_block_4 <- function(d) {
  # [block 4]
  list(mean_y = mean(d$y), median_y = median(d$y))
}

analyze_block_5 <- function(d) {
  # [block 5]
  list(sd_y = sd(d$y), var_y = var(d$y))
}

analyze_block_6 <- function(d) {
  # [block 6]
  list(range_y = range(d$y))
}

analyze_block_7 <- function(d) {
  # [block 7]
  list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_8 <- function(d) {
  # [block 8]
  list(sd_x2 = sd(d$x2), var_x2 = var(d$x2))
}

analyze_block_9 <- function(d) {
  # [block 9]
  list(range_x2 = range(d$x2))
}

analyze_block_10 <- function(d) {
  # [block 10]
  list(prop_A = mean(d$g == "A"), prop_B = mean(d$g == "B"))
}

analyze_block_11 <- function(d) {
  # [block 11]
  list(mean_y_given_A = mean(d$y[d$g == "A"]), mean_y_given_B = mean(d$y[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  # [block 12]
  list(sd_y_given_A = sd(d$y[d$g == "A"]), sd_y_given_B = sd(d$y[d$g == "B"]))
}

analyze_block_13 <- function(d) {
  # [block 13]
  list(var_y_given_A = var(d$y[d$g == "A"]), var_y_given_B = var(d$y[d$g == "B"]))
}

analyze_block_14 <- function(d) {
  # [block 14]
  list(range_y_given_A = range(d$y[d$g == "A"]), range_y_given_B = range(d$y[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  # [block 15]
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_16 <- function(d) {
  # [block 16]
  list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0]), mean_y_given_x2_1 = mean(d$y[d$x2 == 1]))
}

analyze_block_17 <- function(d) {
  # [block 17]
  mu_x3 <- mean(d$x1)
  sigma_x3 <- sd(d$x1)
  list(mu_x3 = mu_x3, sigma_x3 = sigma_x3)
}

analyze_block_18 <- function(d) {
  # [block 18]
  gm <- tapply(d$y, d$g, mean)
  list(mean_y_by_group = gm)
}

analyze_block_19 <- function(d) {
  # [block 19]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_scores_x1 = z)
}

analyze_block_20 <- function(d) {
  # [block 20]
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_21 <- function(d) {
  # [block 21]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_22 <- function(d) {
  # [block 22]
  mu_x3 <- mean(d$x1)
  sigma_x3 <- sd(d$x1)
  list(mu_x3 = mu_x3, sigma_x3 = sigma_x3)
}

analyze_block_23 <- function(d) {
  # [block 23]
  gm <- tapply(d$y, d$g, mean)
  list(mean_y_by_group = gm)
}

analyze_block_24 <- function(d) {
  # [block 24]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_scores_x1 = z)
}

analyze_block_25 <- function(d) {
  # [block 25]
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_26 <- function(d) {
  # [block 26]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_27 <- function(d) {
  # [block 27]
  mu_x3 <- mean(d$x1)
  sigma_x3 <- sd(d$x1)
  list(mu_x3 = mu_x3, sigma_x3 = sigma_x3)
}

analyze_block_28 <- function(d) {
  # [block 28]
  gm <- tapply(d$y, d$g, mean)
  list(mean_y_by_group = gm)
}

analyze_block_29 <- function(d) {
  # [block 29]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_scores_x1 = z)
}

analyze_block_30 <- function(d) {
  # [block 30]
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_31 <- function(d) {
  # [block 31]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_32 <- function(d) {
  # [block 32]
  mu_x3 <- mean(d$x1)
  sigma_x3 <- sd(d$x1)
  list(mu_x3 = mu_x3, sigma_x3 = sigma_x3)
}

analyze_block_33 <- function(d) {
  # [block 33]
  gm <- tapply(d$y, d$g, mean)
  list(mean_y_by_group = gm)
}

analyze_block_34 <- function(d) {
  # [block 34]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_scores_x1 = z)
}

analyze_block_35 <- function(d) {
  # [block 35]
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

analyze_block_36 <- function(d) {
  # [block 36]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_37 <- function(d) {
  # [block 37]
  mu_x3 <- mean(d$x1)
  sigma_x3 <- sd(d$x1)
  list(mu_x3 = mu_x3, sigma_x3 = sigma_x3)
}

analyze_block_38 <- function(d) {
  # [block 38]
  gm <- tapply(d$y, d$g, mean)
  list(mean_y_by_group = gm)
}

analyze_block_39 <- function(d) {
  # [block 39]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_scores_x1 = z)
}

analyze_block_40 <- function(d) {
  # [block 40]
  cnt <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = cnt)
}

# ---- driver code ----
d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d)
)

# Print results
for (i in seq_along(res_list)) {
  cat("Block", i, ":\n")
  print(res_list[[i]])
  cat("\n")
}
