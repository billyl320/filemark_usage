# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1)
  y <- 2 * x1 + 1.5 * x2 + rnorm(n, sd = 2)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  list(unique_g = unique(d$g))
}

analyze_block_5 <- function(d) {
  list(count_x1_greater_than_0 = sum(d$x1 > 0))
}

analyze_block_6 <- function(d) {
  list(count_x2_greater_than_0 = sum(d$x2 > 0))
}

analyze_block_7 <- function(d) {
  list(count_y_greater_than_0 = sum(d$y > 0))
}

analyze_block_8 <- function(d) {
  list(count_g_a = sum(d$g == "a"))
}

analyze_block_9 <- function(d) {
  list(count_g_b = sum(d$g == "b"))
}

analyze_block_10 <- function(d) {
  list(count_g_c = sum(d$g == "c"))
}

analyze_block_11 <- function(d) {
  list(count_g_d = sum(d$g == "d"))
}

analyze_block_12 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}

analyze_block_13 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}

analyze_block_14 <- function(d) {
  mu <- mean(d$x1)
  sigma <- sd(d$x1)
  z_scores <- (d$x1 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_15 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
}

analyze_block_16 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  z_scores_x1 <- (d$x1 - mu_x1) / sigma_x1
  list(z_scores_x1 = z_scores_x1)
}

analyze_block_17 <- function(d) {
  count_x1_greater_than_1 <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = count_x1_greater_than_1)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals = residuals(m))
}

analyze_block_19 <- function(d) {
  mu <- mean(d$x3)
  sigma <- sd(d$x3)
  z_scores <- (d$x3 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_20 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
}

analyze_block_21 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  z_scores_x1 <- (d$x1 - mu_x1) / sigma_x1
  list(z_scores_x1 = z_scores_x1)
}

analyze_block_22 <- function(d) {
  count_x1_greater_than_0 <- sum(d$x1 > 0)
  list(count_x1_greater_than_0 = count_x1_greater_than_0)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals = residuals(m))
}

analyze_block_24 <- function(d) {
  mu <- mean(d$x3)
  sigma <- sd(d$x3)
  z_scores <- (d$x3 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_25 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
}

analyze_block_26 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  z_scores_x1 <- (d$x1 - mu_x1) / sigma_x1
  list(z_scores_x1 = z_scores_x1)
}

analyze_block_27 <- function(d) {
  count_x1_greater_than_1 <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = count_x1_greater_than_1)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals = residuals(m))
}

analyze_block_29 <- function(d) {
  mu <- mean(d$x3)
  sigma <- sd(d$x3)
  z_scores <- (d$x3 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_30 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
}

analyze_block_31 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  z_scores_x1 <- (d$x1 - mu_x1) / sigma_x1
  list(z_scores_x1 = z_scores_x1)
}

analyze_block_32 <- function(d) {
  count_x1_greater_than_0 <- sum(d$x1 > 0)
  list(count_x1_greater_than_0 = count_x1_greater_than_0)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1, data = d) # Changed to include x2
  list(coefficients = coef(m), residuals = residuals(m))
}

analyze_block_34 <- function(d) {
  mu <- mean(d$x3)
  sigma <- sd(d$x3)
  z_scores <- (d$x3 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_35 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
}

analyze_block_36 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  z_scores_x1 <- (d$x1 - mu_x1) / sigma_x1
  list(z_scores_x1 = z_scores_x1)
}

analyze_block_37 <- function(d) {
  count_x1_greater_than_1 <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = count_x1_greater_than_1)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals = residuals(m))
}

analyze_block_39 <- function(d) {
  mu <- mean(d$x3)
  sigma <- sd(d$x3)
  z_scores <- (d$x3 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_40 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
}

analyze_block_41 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  z_scores_x1 <- (d$x1 - mu_x1) / sigma_x1
  list(z_scores_x1 = z_scores_x1)
}

analyze_block_42 <- function(d) {
  count_x1_greater_than_0 <- sum(d$x1 > 0)
  list(count_x1_greater_than_0 = count_x1_greater_than_0)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals = residuals(m))
}

analyze_block_44 <- function(d) {
  mu <- mean(d$x3)
  sigma <- sd(d$x3)
  z_scores <- (d$x3 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_45 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
}

analyze_block_46 <- function(d) {
  mu_x1 <- mean(d$x1)
  sigma_x1 <- sd(d$x1)
  z_scores_x1 <- (d$x1 - mu_x1) / sigma_x1
  list(z_scores_x1 = z_scores_x1)
}

analyze_block_47 <- function(d) {
  count_x1_greater_than_1 <- sum(d$x1 > 1)
  list(count_x1_greater_than_1 = count_x1_greater_than_1)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m), residuals = residuals(m))
}

analyze_block_49 <- function(d) {
  mu <- mean(d$x3)
  sigma <- sd(d$x3)
  z_scores <- (d$x3 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_50 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  list(group_means_y = gm_y_by_g)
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
  analyze_block_17(d), # Updated to count x1 > 1
  analyze_block_18(d), # Updated to include x2 in the model
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d), # Updated to include x2 in the model
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d), # Updated to count x1 > 1
  analyze_block_28(d), # Updated to include x2 in the model
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d), # Updated to count x1 > 1
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d), # Updated to include x2 in the model
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d), # Updated to include x2 in the model
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d), # Updated to count x1 > 1
  analyze_block_48(d), # Updated to include x2 in the model
  analyze_block_49(d),
  analyze_block_50(d)
)

# Print results for verification
print(res_list)
