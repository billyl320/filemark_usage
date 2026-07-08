# ---- data generation ----
make_data <- function() {
  n <- 100
  g <- sample(letters[1:5], size=n, replace=TRUE)
  x1 <- rnorm(n, mean=10, sd=2)
  x2 <- rnorm(n, mean=5, sd=1)
  y <- 3 + 0.7*x1 - 0.3*x2 + rnorm(n, sd=2)
  
  data.frame(g=g, x1=x1, x2=x2, y=y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_y = sd(d$y), var_y = var(d$y))
}

analyze_block_3 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  list(summary_x1 = summary(d$x1))
}

analyze_block_5 <- function(d) {
  list(mean_g = tapply(d$y, d$g, mean))
}

analyze_block_6 <- function(d) {
  list(sd_g = tapply(d$y, d$g, sd))
}

analyze_block_7 <- function(d) {
  list(summary_y = summary(d$y))
}

analyze_block_8 <- function(d) {
  list(mean_x2 = mean(d$x2), median_x2 = median(d$x2))
}

analyze_block_9 <- function(d) {
  list(sd_x1 = sd(d$x1), var_x1 = var(d$x1))
}

analyze_block_10 <- function(d) {
  list(cor_xyx2 = cor(cbind(d$x1, d$x2, d$y)))
}

analyze_block_11 <- function(d) {
  list(summary_x2 = summary(d$x2))
}

analyze_block_12 <- function(d) {
  list(mean_yg = tapply(d$y, d$g, mean))
}

analyze_block_13 <- function(d) {
  list(sd_yg = tapply(d$y, d$g, sd))
}

analyze_block_14 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  list(coef = coef(m), residuals = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm=TRUE)
  sigma <- sd(d$x3, na.rm=TRUE)
  list(mu_x3 = mu, sigma_x3 = sigma)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm_y_by_g = gm)
}

analyze_block_19 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  list(coef = coef(m), residuals = summary(m)$r.squared)
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm=TRUE)
  sigma <- sd(d$x3, na.rm=TRUE)
  list(mu_x3 = mu, sigma_x3 = sigma)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm_y_by_g = gm)
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  list(coef = coef(m), residuals = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm=TRUE)
  sigma <- sd(d$x3, na.rm=TRUE)
  list(mu_x3 = mu, sigma_x3 = sigma)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm_y_by_g = gm)
}

analyze_block_29 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  list(coef = coef(m), residuals = summary(m)$r.squared)
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm=TRUE)
  sigma <- sd(d$x3, na.rm=TRUE)
  list(mu_x3 = mu, sigma_x3 = sigma)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm_y_by_g = gm)
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  list(coef = coef(m), residuals = summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm=TRUE)
  sigma <- sd(d$x3, na.rm=TRUE)
  list(mu_x3 = mu, sigma_x3 = sigma)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm_y_by_g = gm)
}

analyze_block_39 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  list(coef = coef(m), residuals = summary(m)$r.squared)
}

analyze_block_42 <- function(d) {
  mu <- mean(d$x3, na.rm=TRUE)
  sigma <- sd(d$x3, na.rm=TRUE)
  list(mu_x3 = mu, sigma_x3 = sigma)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm_y_by_g = gm)
}

analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  list(coef = coef(m), residuals = summary(m)$r.squared)
}

analyze_block_47 <- function(d) {
  mu <- mean(d$x3, na.rm=TRUE)
  sigma <- sd(d$x3, na.rm=TRUE)
  list(mu_x3 = mu, sigma_x3 = sigma)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm_y_by_g = gm)
}

analyze_block_49 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 1, na.rm=TRUE)
  list(cnt_x1_gt_1 = cnt)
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
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d)
)

# Print results
for (i in seq_along(res_list)) {
  cat("Block", i, ":\n")
  print(res_list[[i]])
  cat("\n")
}
