# ---- make_data.R ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analyze_block_1.R ----
analyze_block_1 <- function(d) {
  mean_x1 <- mean(d$x1)
  list(mean_x1 = mean_x1)
}

# ---- analyze_block_2.R ----
analyze_block_2 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

# ---- analyze_block_3.R ----
analyze_block_3 <- function(d) {
  prop_g_A <- mean(d$g == "A")
  list(prop_g_A = prop_g_A)
}

# ---- analyze_block_4.R ----
analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

# ---- analyze_block_5.R ----
analyze_block_5 <- function(d) {
  mean_y_given_g_A <- mean(d$y[d$g == "A"])
  list(mean_y_given_g_A = mean_y_given_g_A)
}

# ---- analyze_block_6.R ----
analyze_block_6 <- function(d) {
  median_x1 <- median(d$x1)
  list(median_x1 = median_x1)
}

# ---- analyze_block_7.R ----
analyze_block_7 <- function(d) {
  sd_y_given_g_B <- sd(d$y[d$g == "B"])
  list(sd_y_given_g_B = sd_y_given_g_B)
}

# ---- analyze_block_8.R ----
analyze_block_8 <- function(d) {
  quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.75))
  list(quantile_x2 = quantile_x2)
}

# ---- analyze_block_9.R ----
analyze_block_9 <- function(d) {
  range_y <- range(d$y)
  list(range_y = range_y)
}

# ---- analyze_block_10.R ----
analyze_block_10 <- function(d) {
  var_g <- table(d$g)
  list(var_g = var_g)
}

# ---- analyze_block_11.R ----
analyze_block_11 <- function(d) {
  cov_xy <- cov(d$x1, d$y)
  list(cov_xy = cov_xy)
}

# ---- analyze_block_12.R ----
analyze_block_12 <- function(d) {
  skew_x1 <- mean((d$x1 - mean(d$x1))^3) / sd(d$x1)^3
  list(skew_x1 = skew_x1)
}

# ---- analyze_block_13.R ----
analyze_block_13 <- function(d) {
  kurt_x2 <- mean((d$x2 - mean(d$x2))^4) / sd(d$x2)^4 - 3
  list(kurt_x2 = kurt_x2)
}

# ---- analyze_block_14.R ----
analyze_block_14 <- function(d) {
  mad_y <- median(abs(d$y - median(d$y)))
  list(mad_y = mad_y)
}

# ---- analyze_block_15.R ----
analyze_block_15 <- function(d) {
  iqr_x1 <- IQR(d$x1)
  list(iqr_x1 = iqr_x1)
}

# ---- analyze_block_16.R ----
analyze_block_16 <- function(d) {
  cv_y_given_g_A <- sd(d$y[d$g == "A"]) / mean(d$y[d$g == "A"])
  list(cv_y_given_g_A = cv_y_given_g_A)
}

# ---- analyze_block_17.R ----
analyze_block_17 <- function(d) {
  gm_x2 <- exp(mean(log(d$x2 + 1)))
  list(gm_x2 = gm_x2)
}

# ---- analyze_block_18.R ----
analyze_block_18 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_19.R ----
analyze_block_19 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

# ---- analyze_block_21.R ----
analyze_block_21 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

# ---- analyze_block_22.R ----
analyze_block_22 <- function(d) {
  median_y_given_g_B <- median(d$y[d$g == "B"])
  list(median_y_given_g_B = median_y_given_g_B)
}

# ---- analyze_block_23.R ----
analyze_block_23 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_24.R ----
analyze_block_24 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- analyze_block_25.R ----
analyze_block_25 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

# ---- analyze_block_26.R ----
analyze_block_26 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

# ---- analyze_block_27.R ----
analyze_block_27 <- function(d) {
  mean_y_given_g_A <- mean(d$y[d$g == "A"])
  list(mean_y_given_g_A = mean_y_given_g_A)
}

# ---- analyze_block_28.R ----
analyze_block_28 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- analyze_block_30.R ----
analyze_block_30 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

# ---- analyze_block_31.R ----
analyze_block_31 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

# ---- analyze_block_32.R ----
analyze_block_32 <- function(d) {
  mean_y_given_g_A <- mean(d$y[d$g == "A"])
  list(mean_y_given_g_A = mean_y_given_g_A)
}

# ---- analyze_block_33.R ----
analyze_block_33 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_34.R ----
analyze_block_34 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- analyze_block_35.R ----
analyze_block_35 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

# ---- analyze_block_36.R ----
analyze_block_36 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

# ---- analyze_block_37.R ----
analyze_block_37 <- function(d) {
  mean_y_given_g_A <- mean(d$y[d$g == "A"])
  list(mean_y_given_g_A = mean_y_given_g_A)
}

# ---- analyze_block_38.R ----
analyze_block_38 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- analyze_block_40.R ----
analyze_block_40 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

# ---- analyze_block_41.R ----
analyze_block_41 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

# ---- analyze_block_42.R ----
analyze_block_42 <- function(d) {
  mean_y_given_g_A <- mean(d$y[d$g == "A"])
  list(mean_y_given_g_A = mean_y_given_g_A)
}

# ---- analyze_block_43.R ----
analyze_block_43 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_44.R ----
analyze_block_44 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- analyze_block_45.R ----
analyze_block_45 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

# ---- analyze_block_46.R ----
analyze_block_46 <- function(d) {
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mean_x3 = mean_x3, sd_x3 = sd_x3)
}

# ---- analyze_block_47.R ----
analyze_block_47 <- function(d) {
  mean_y_given_g_A <- mean(d$y[d$g == "A"])
  list(mean_y_given_g_A = mean_y_given_g_A)
}

# ---- analyze_block_48.R ----
analyze_block_48 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_49.R ----
analyze_block_49 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ---- analyze_block_50.R ----
analyze_block_50 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}
