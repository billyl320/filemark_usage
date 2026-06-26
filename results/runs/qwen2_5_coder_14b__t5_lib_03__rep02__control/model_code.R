# ---- data generation ----

make_data <- function() {
  n <- 500
  x1 <- rnorm(n, mean = 10, sd = 2)
  x2 <- rbinom(n, size = 1, prob = 0.6)
  x3 <- rnorm(n, mean = 5, sd = 3)
  x3[sample(1:n, n/10)] <- NA  # Introduce some missing values in x3
  y <- 2 + 3 * x1 - 0.5 * x2 + rnorm(n, mean = 0, sd = 4)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), var_x1 = var(d$x1))
}

analyze_block_3 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_4 <- function(d) {
  list(mean_x2 = mean(d$x2), prop_x2_0 = sum(d$x2 == 0) / nrow(d))
}

analyze_block_5 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_6 <- function(d) {
  list(quantiles_y = quantile(d$y, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_7 <- function(d) {
  list(range_x3 = range(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_9 <- function(d) {
  list(prop_missing_x3 = sum(is.na(d$x3)) / nrow(d))
}

analyze_block_10 <- function(d) {
  list(mean_y_given_x2_0 = mean(d$y[d$x2 == 0], na.rm = TRUE),
       mean_y_given_x2_1 = mean(d$y[d$x2 == 1], na.rm = TRUE))
}

analyze_block_11 <- function(d) {
  list(sd_y_given_x2_0 = sd(d$y[d$x2 == 0], na.rm = TRUE),
       sd_y_given_x2_1 = sd(d$y[d$x2 == 1], na.rm = TRUE))
}

analyze_block_12 <- function(d) {
  list(mean_x3_given_x2_0 = mean(d$x3[d$x2 == 0], na.rm = TRUE),
       mean_x3_given_x2_1 = mean(d$x3[d$x2 == 1], na.rm = TRUE))
}

analyze_block_13 <- function(d) {
  list(sd_x3_given_x2_0 = sd(d$x3[d$x2 == 0], na.rm = TRUE),
       sd_x3_given_x2_1 = sd(d$x3[d$x2 == 1], na.rm = TRUE))
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  list(coef_intercept = coef(m)[1], coef_x1 = coef(m)[2])
}

analyze_block_15 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_16 <- function(d) {
  list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_17 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_18 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d))
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_21 <- function(d) {
  list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_23 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_26 <- function(d) {
  list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_28 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d))
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_31 <- function(d) {
  list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_33 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d))
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_36 <- function(d) {
  list(gm_y_given_g = tapply(d$y, d$x2, mean))
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_38 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = cnt_x1_gt_1 / nrow(d))
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m, newdata = d)
  resid <- d$y - preds
  list(rmse = sqrt(mean(resid^2)), r_squared = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

# ---- driver code ----

set.seed(123)

d <- make_data()

res_list <- vector("list", length = 40)
names(res_list) <- paste0("block_", seq_len(40))

for (i in seq_along(res_list)) {
  res_list[[i]] <- do.call(get(paste0("analyze_block_", i)), list(d))
}

# Print the results
print(res_list)
