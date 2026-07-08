# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5, sd = 2)
  y <- 2 * x1 + 3 * x2 + 4 * x3 + rnorm(n, sd = 10)
  g <- sample(letters[1:3], n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mean_x1 <- mean(d$x1)
  list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

analyze_block_3 <- function(d) {
  median_y <- median(d$y)
  list(median_y = median_y)
}

analyze_block_4 <- function(d) {
  range_g <- range(d$g)
  list(range_g = range_g)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_6 <- function(d) {
  sd_y <- sd(d$y)
  list(sd_y = sd_y)
}

analyze_block_7 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_8 <- function(d) {
  var_x2 <- var(d$x2)
  list(var_x2 = var_x2)
}

analyze_block_9 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_10 <- function(d) {
  min_g <- min(d$g)
  list(min_g = min_g)
}

analyze_block_11 <- function(d) {
  sd_x3 <- sd(d$x3)
  list(sd_x3 = sd_x3)
}

analyze_block_12 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x2y = cor_x2y)
}

analyze_block_13 <- function(d) {
  mean_y_given_g <- tapply(d$y, d$g, mean)
  list(mean_y_given_g = mean_y_given_g)
}

analyze_block_14 <- function(d) {
  sd_y_given_g <- tapply(d$y, d$g, sd)
  list(sd_y_given_g = sd_y_given_g)
}

analyze_block_15 <- function(d) {
  var_x1 <- var(d$x1)
  list(var_x1 = var_x1)
}

analyze_block_16 <- function(d) {
  min_x3 <- min(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(min_x3 = min_x3)
}

analyze_block_17 <- function(d) {
  max_x2 <- max(d$x2)
  list(max_x2 = max_x2)
}

analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_20 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_21 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_25 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_26 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_30 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_31 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_35 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_36 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_40 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_41 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_42 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_45 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_46 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_47 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_50 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_51 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(gm = gm)
}

analyze_block_52 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)  # Corrected to handle NA values
  list(mu = mu)
}

analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Corrected threshold
  list(cnt = cnt)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

# ---- driver code ----
set.seed(123)
d <- make_data()

results <- list(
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
  analyze_block_50(d),
  analyze_block_51(d),
  analyze_block_52(d),
  analyze_block_53(d),
  analyze_block_54(d)
)

# Print results
print(results)
