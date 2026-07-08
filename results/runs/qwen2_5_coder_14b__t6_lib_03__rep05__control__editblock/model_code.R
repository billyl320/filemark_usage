# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n),
    g = gl(3, n/3)
  )
  d$y <- with(d, 1 + 2*x1 - 3*x2 + rnorm(n))
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  mu_y <- mean(d$y)
  res <- list(mu_x1 = mu_x1, sd_x1 = sd_x1, mu_y = mu_y)
  return(res)
}

analyze_block_2 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  res <- list(mu_x2 = mu_x2, sd_x2 = sd_x2)
  return(res)
}

analyze_block_3 <- function(d) {
  mu_g1 <- mean(d$y[d$g == "1"])
  mu_g2 <- mean(d$y[d$g == "2"])
  mu_g3 <- mean(d$y[d$g == "3"])
  res <- list(mu_g1 = mu_g1, mu_g2 = mu_g2, mu_g3 = mu_g3)
  return(res)
}

analyze_block_4 <- function(d) {
  sd_g1 <- sd(d$y[d$g == "1"])
  sd_g2 <- sd(d$y[d$g == "2"])
  sd_g3 <- sd(d$y[d$g == "3"])
  res <- list(sd_g1 = sd_g1, sd_g2 = sd_g2, sd_g3 = sd_g3)
  return(res)
}

analyze_block_5 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  res <- list(cor_xy = cor_xy)
  return(res)
}

analyze_block_6 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_7 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  mu_zx1 <- mean(z_x1)
  res <- list(mu_zx1 = mu_zx1, sd_x1 = sd_x1)
  return(res)
}

analyze_block_8 <- function(d) {
  mu_x3 <- mean(d$y[d$g == "1"])
  sd_x3 <- sd(d$y[d$g == "1"])
  res <- list(mu_x3 = mu_x3, sd_x3 = sd_x3)
  return(res)
}

analyze_block_9 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_10 <- function(d) {
  mu_x4 <- mean(d$y[d$g == "2"])
  sd_x4 <- sd(d$y[d$g == "2"])
  res <- list(mu_x4 = mu_x4, sd_x4 = sd_x4)
  return(res)
}

analyze_block_11 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_12 <- function(d) {
  mu_x5 <- mean(d$y[d$g == "3"])
  sd_x5 <- sd(d$y[d$g == "3"])
  res <- list(mu_x5 = mu_x5, sd_x5 = sd_x5)
  return(res)
}

analyze_block_13 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_14 <- function(d) {
  mu_x6 <- mean(d$y[d$g == "1"])
  sd_x6 <- sd(d$y[d$g == "1"])
  res <- list(mu_x6 = mu_x6, sd_x6 = sd_x6)
  return(res)
}

analyze_block_15 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_16 <- function(d) {
  mu_x7 <- mean(d$y[d$g == "2"])
  sd_x7 <- sd(d$y[d$g == "2"])
  res <- list(mu_x7 = mu_x7, sd_x7 = sd_x7)
  return(res)
}

analyze_block_17 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_18 <- function(d) {
  mu_x8 <- mean(d$y[d$g == "3"])
  sd_x8 <- sd(d$y[d$g == "3"])
  res <- list(mu_x8 = mu_x8, sd_x8 = sd_x8)
  return(res)
}

analyze_block_19 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_20 <- function(d) {
  mu_x9 <- mean(d$y[d$g == "1"])
  sd_x9 <- sd(d$y[d$g == "1"])
  res <- list(mu_x9 = mu_x9, sd_x9 = sd_x9)
  return(res)
}

analyze_block_21 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_22 <- function(d) {
  mu_x10 <- mean(d$y[d$g == "2"])
  sd_x10 <- sd(d$y[d$g == "2"])
  res <- list(mu_x10 = mu_x10, sd_x10 = sd_x10)
  return(res)
}

analyze_block_23 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_24 <- function(d) {
  mu_x11 <- mean(d$y[d$g == "3"])
  sd_x11 <- sd(d$y[d$g == "3"])
  res <- list(mu_x11 = mu_x11, sd_x11 = sd_x11)
  return(res)
}

analyze_block_25 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_26 <- function(d) {
  mu_x12 <- mean(d$y[d$g == "1"])
  sd_x12 <- sd(d$y[d$g == "1"])
  res <- list(mu_x12 = mu_x12, sd_x12 = sd_x12)
  return(res)
}

analyze_block_27 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_28 <- function(d) {
  mu_x13 <- mean(d$y[d$g == "2"])
  sd_x13 <- sd(d$y[d$g == "2"])
  res <- list(mu_x13 = mu_x13, sd_x13 = sd_x13)
  return(res)
}

analyze_block_29 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_30 <- function(d) {
  mu_x14 <- mean(d$y[d$g == "3"])
  sd_x14 <- sd(d$y[d$g == "3"])
  res <- list(mu_x14 = mu_x14, sd_x14 = sd_x14)
  return(res)
}

analyze_block_31 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_32 <- function(d) {
  mu_x15 <- mean(d$y[d$g == "1"])
  sd_x15 <- sd(d$y[d$g == "1"])
  res <- list(mu_x15 = mu_x15, sd_x15 = sd_x15)
  return(res)
}

analyze_block_33 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_34 <- function(d) {
  mu_x16 <- mean(d$y[d$g == "2"])
  sd_x16 <- sd(d$y[d$g == "2"])
  res <- list(mu_x16 = mu_x16, sd_x16 = sd_x16)
  return(res)
}

analyze_block_35 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_36 <- function(d) {
  mu_x17 <- mean(d$y[d$g == "3"])
  sd_x17 <- sd(d$y[d$g == "3"])
  res <- list(mu_x17 = mu_x17, sd_x17 = sd_x17)
  return(res)
}

analyze_block_37 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_38 <- function(d) {
  mu_x18 <- mean(d$y[d$g == "1"])
  sd_x18 <- sd(d$y[d$g == "1"])
  res <- list(mu_x18 = mu_x18, sd_x18 = sd_x18)
  return(res)
}

analyze_block_39 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_40 <- function(d) {
  mu_x19 <- mean(d$y[d$g == "2"])
  sd_x19 <- sd(d$y[d$g == "2"])
  res <- list(mu_x19 = mu_x19, sd_x19 = sd_x19)
  return(res)
}

analyze_block_41 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

analyze_block_42 <- function(d) {
  mu_x20 <- mean(d$y[d$g == "3"])
  sd_x20 <- sd(d$y[d$g == "3"])
  res <- list(mu_x20 = mu_x20, sd_x20 = sd_x20)
  return(res)
}

analyze_block_43 <- function(d) {
  lm_fit <- lm(y ~ x1 + x2, data = d)
  res <- summary(lm_fit)$coefficients
  return(res)
}

# ---- driver code ----
d <- make_data()

res_list <- list()
for (i in 1:43) {
  fun_name <- paste0("analyze_block_", i)
  res_list[[fun_name]] <- do.call(fun_name, list(d))
}

print(res_list)
