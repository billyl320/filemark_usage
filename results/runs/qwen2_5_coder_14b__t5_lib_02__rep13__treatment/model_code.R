# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n, min=0, max=1),
    y = rnorm(n),
    g = sample(letters[1:3], size=n, replace=TRUE)
  )
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_2 <- function(d) {
  list(correlation_xy = cor(d$x1, d$y))
}

analyze_block_3 <- function(d) {
  list(summary_y = summary(d$y))
}

analyze_block_4 <- function(d) {
  list(mean_g_a = mean(d$y[d$g == "a"]))
}

analyze_block_5 <- function(d) {
  list(table_g = table(d$g))
}

analyze_block_6 <- function(d) {
  list(var_x1 = var(d$x1), sd_y = sd(d$y))
}

analyze_block_7 <- function(d) {
  list(min_x2 = min(d$x2), max_y = max(d$y))
}

analyze_block_8 <- function(d) {
  list(range_g = range(table(d$g)))
}

analyze_block_9 <- function(d) {
  list(mean_x1_g_a = mean(d$x1[d$g == "a"]))
}

analyze_block_10 <- function(d) {
  list(sd_x2_g_b = sd(d$x2[d$g == "b"]))
}

analyze_block_11 <- function(d) {
  list(correlation_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_12 <- function(d) {
  list(mean_y_g_c = mean(d$y[d$g == "c"]))
}

analyze_block_13 <- function(d) {
  list(sd_y_g_a = sd(d$y[d$g == "a"]))
}

analyze_block_14 <- function(d) {
  list(min_x1_g_b = min(d$x1[d$g == "b"]))
}

analyze_block_15 <- function(d) {
  list(max_y_g_c = max(d$y[d$g == "c"]))
}

analyze_block_16 <- function(d) {
  list(range_x2_g_a = range(d$x2[d$g == "a"]))
}

analyze_block_17 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd_z <- sd(z)
  mn_z <- mean(z)
  list(sdz = sd_z, mnz = mn_z)
}

analyze_block_19 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_21 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_22 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd_z <- sd(z)
  mn_z <- mean(z)
  list(sdz = sd_z, mnz = mn_z)
}

analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_26 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_27 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd_z <- sd(z)
  mn_z <- mean(z)
  list(sdz = sd_z, mnz = mn_z)
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_31 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_32 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd_z <- sd(z)
  mn_z <- mean(z)
  list(sdz = sd_z, mnz = mn_z)
}

analyze_block_34 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_36 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_37 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd_z <- sd(z)
  mn_z <- mean(z)
  list(sdz = sd_z, mnz = mn_z)
}

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_41 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_42 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd_z <- sd(z)
  mn_z <- mean(z)
  list(sdz = sd_z, mnz = mn_z)
}

analyze_block_44 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

analyze_block_46 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd_z <- sd(z)
  mn_z <- mean(z)
  list(sdz = sd_z, mnz = mn_z)
}

analyze_block_49 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2)
}

# ---- driver code ----
set.seed(123)  # for reproducibility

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
print(res_list)
