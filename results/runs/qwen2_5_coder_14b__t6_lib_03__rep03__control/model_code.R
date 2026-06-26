# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], size = n, replace = TRUE)
  )
  d$y <- 2 * d$x1 + 3 * d$x2 + rnorm(n)  # linear relationship with some noise
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  return(list(mu_x1 = mu_x1, sd_x1 = sd_x1))
}

analyze_block_2 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  return(list(mu_x2 = mu_x2, sd_x2 = sd_x2))
}

analyze_block_3 <- function(d) {
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  return(list(mu_y = mu_y, sd_y = sd_y))
}

analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  return(list(cor_xy = cor_xy))
}

analyze_block_5 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  return(list(cor_x2y = cor_x2y))
}

analyze_block_6 <- function(d) {
  mu_ga <- mean(d$y[d$g == "a"])
  mu_gb <- mean(d$y[d$g == "b"])
  mu_gc <- mean(d$y[d$g == "c"])
  return(list(mu_ga = mu_ga, mu_gb = mu_gb, mu_gc = mu_gc))
}

analyze_block_7 <- function(d) {
  sd_ga <- sd(d$y[d$g == "a"])
  sd_gb <- sd(d$y[d$g == "b"])
  sd_gc <- sd(d$y[d$g == "c"])
  return(list(sd_ga = sd_ga, sd_gb = sd_gb, sd_gc = sd_gc))
}

analyze_block_8 <- function(d) {
  cor_x1ga <- cor(d$x1[d$g == "a"], d$y[d$g == "a"])
  cor_x1gb <- cor(d$x1[d$g == "b"], d$y[d$g == "b"])
  cor_x1gc <- cor(d$x1[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x1ga = cor_x1ga, cor_x1gb = cor_x1gb, cor_x1gc = cor_x1gc))
}

analyze_block_9 <- function(d) {
  cor_x2ga <- cor(d$x2[d$g == "a"], d$y[d$g == "a"])
  cor_x2gb <- cor(d$x2[d$g == "b"], d$y[d$g == "b"])
  cor_x2gc <- cor(d$x2[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x2ga = cor_x2ga, cor_x2gb = cor_x2gb, cor_x2gc = cor_x2gc))
}

analyze_block_10 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_11 <- function(d) {
  sdz_x1 <- d$x1 / sd(d$x1)
  return(list(sdz_x1 = sdz_x1))
}

analyze_block_12 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2)
  return(list(cor_x1x2 = cor_x1x2))
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(summary(m))
}

analyze_block_14 <- function(d) {
  mu_ga <- mean(d$y[d$g == "a"])
  mu_gb <- mean(d$y[d$g == "b"])
  mu_gc <- mean(d$y[d$g == "c"])
  return(list(mu_ga = mu_ga, mu_gb = mu_gb, mu_gc = mu_gc))
}

analyze_block_15 <- function(d) {
  sd_ga <- sd(d$y[d$g == "a"])
  sd_gb <- sd(d$y[d$g == "b"])
  sd_gc <- sd(d$y[d$g == "c"])
  return(list(sd_ga = sd_ga, sd_gb = sd_gb, sd_gc = sd_gc))
}

analyze_block_16 <- function(d) {
  cor_x1ga <- cor(d$x1[d$g == "a"], d$y[d$g == "a"])
  cor_x1gb <- cor(d$x1[d$g == "b"], d$y[d$g == "b"])
  cor_x1gc <- cor(d$x1[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x1ga = cor_x1ga, cor_x1gb = cor_x1gb, cor_x1gc = cor_x1gc))
}

analyze_block_17 <- function(d) {
  cor_x2ga <- cor(d$x2[d$g == "a"], d$y[d$g == "a"])
  cor_x2gb <- cor(d$x2[d$g == "b"], d$y[d$g == "b"])
  cor_x2gc <- cor(d$x2[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x2ga = cor_x2ga, cor_x2gb = cor_x2gb, cor_x2gc = cor_x2gc))
}

analyze_block_18 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_19 <- function(d) {
  sdz_x1 <- d$x1 / sd(d$x1)
  return(list(sdz_x1 = sdz_x1))
}

analyze_block_20 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2)
  return(list(cor_x1x2 = cor_x1x2))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(summary(m))
}

analyze_block_22 <- function(d) {
  mu_ga <- mean(d$y[d$g == "a"])
  mu_gb <- mean(d$y[d$g == "b"])
  mu_gc <- mean(d$y[d$g == "c"])
  return(list(mu_ga = mu_ga, mu_gb = mu_gb, mu_gc = mu_gc))
}

analyze_block_23 <- function(d) {
  sd_ga <- sd(d$y[d$g == "a"])
  sd_gb <- sd(d$y[d$g == "b"])
  sd_gc <- sd(d$y[d$g == "c"])
  return(list(sd_ga = sd_ga, sd_gb = sd_gb, sd_gc = sd_gc))
}

analyze_block_24 <- function(d) {
  cor_x1ga <- cor(d$x1[d$g == "a"], d$y[d$g == "a"])
  cor_x1gb <- cor(d$x1[d$g == "b"], d$y[d$g == "b"])
  cor_x1gc <- cor(d$x1[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x1ga = cor_x1ga, cor_x1gb = cor_x1gb, cor_x1gc = cor_x1gc))
}

analyze_block_25 <- function(d) {
  cor_x2ga <- cor(d$x2[d$g == "a"], d$y[d$g == "a"])
  cor_x2gb <- cor(d$x2[d$g == "b"], d$y[d$g == "b"])
  cor_x2gc <- cor(d$x2[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x2ga = cor_x2ga, cor_x2gb = cor_x2gb, cor_x2gc = cor_x2gc))
}

analyze_block_26 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_27 <- function(d) {
  sdz_x1 <- d$x1 / sd(d$x1)
  return(list(sdz_x1 = sdz_x1))
}

analyze_block_28 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2)
  return(list(cor_x1x2 = cor_x1x2))
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(summary(m))
}

analyze_block_30 <- function(d) {
  mu_ga <- mean(d$y[d$g == "a"])
  mu_gb <- mean(d$y[d$g == "b"])
  mu_gc <- mean(d$y[d$g == "c"])
  return(list(mu_ga = mu_ga, mu_gb = mu_gb, mu_gc = mu_gc))
}

analyze_block_31 <- function(d) {
  sd_ga <- sd(d$y[d$g == "a"])
  sd_gb <- sd(d$y[d$g == "b"])
  sd_gc <- sd(d$y[d$g == "c"])
  return(list(sd_ga = sd_ga, sd_gb = sd_gb, sd_gc = sd_gc))
}

analyze_block_32 <- function(d) {
  cor_x1ga <- cor(d$x1[d$g == "a"], d$y[d$g == "a"])
  cor_x1gb <- cor(d$x1[d$g == "b"], d$y[d$g == "b"])
  cor_x1gc <- cor(d$x1[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x1ga = cor_x1ga, cor_x1gb = cor_x1gb, cor_x1gc = cor_x1gc))
}

analyze_block_33 <- function(d) {
  cor_x2ga <- cor(d$x2[d$g == "a"], d$y[d$g == "a"])
  cor_x2gb <- cor(d$x2[d$g == "b"], d$y[d$g == "b"])
  cor_x2gc <- cor(d$x2[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x2ga = cor_x2ga, cor_x2gb = cor_x2gb, cor_x2gc = cor_x2gc))
}

analyze_block_34 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_35 <- function(d) {
  sdz_x1 <- d$x1 / sd(d$x1)
  return(list(sdz_x1 = sdz_x1))
}

analyze_block_36 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2)
  return(list(cor_x1x2 = cor_x1x2))
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(summary(m))
}

analyze_block_38 <- function(d) {
  mu_ga <- mean(d$y[d$g == "a"])
  mu_gb <- mean(d$y[d$g == "b"])
  mu_gc <- mean(d$y[d$g == "c"])
  return(list(mu_ga = mu_ga, mu_gb = mu_gb, mu_gc = mu_gc))
}

analyze_block_39 <- function(d) {
  sd_ga <- sd(d$y[d$g == "a"])
  sd_gb <- sd(d$y[d$g == "b"])
  sd_gc <- sd(d$y[d$g == "c"])
  return(list(sd_ga = sd_ga, sd_gb = sd_gb, sd_gc = sd_gc))
}

analyze_block_40 <- function(d) {
  cor_x1ga <- cor(d$x1[d$g == "a"], d$y[d$g == "a"])
  cor_x1gb <- cor(d$x1[d$g == "b"], d$y[d$g == "b"])
  cor_x1gc <- cor(d$x1[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x1ga = cor_x1ga, cor_x1gb = cor_x1gb, cor_x1gc = cor_x1gc))
}

analyze_block_41 <- function(d) {
  cor_x2ga <- cor(d$x2[d$g == "a"], d$y[d$g == "a"])
  cor_x2gb <- cor(d$x2[d$g == "b"], d$y[d$g == "b"])
  cor_x2gc <- cor(d$x2[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x2ga = cor_x2ga, cor_x2gb = cor_x2gb, cor_x2gc = cor_x2gc))
}

analyze_block_42 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_43 <- function(d) {
  sdz_x1 <- d$x1 / sd(d$x1)
  return(list(sdz_x1 = sdz_x1))
}

analyze_block_44 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2)
  return(list(cor_x1x2 = cor_x1x2))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(summary(m))
}

analyze_block_46 <- function(d) {
  mu_ga <- mean(d$y[d$g == "a"])
  mu_gb <- mean(d$y[d$g == "b"])
  mu_gc <- mean(d$y[d$g == "c"])
  return(list(mu_ga = mu_ga, mu_gb = mu_gb, mu_gc = mu_gc))
}

analyze_block_47 <- function(d) {
  sd_ga <- sd(d$y[d$g == "a"])
  sd_gb <- sd(d$y[d$g == "b"])
  sd_gc <- sd(d$y[d$g == "c"])
  return(list(sd_ga = sd_ga, sd_gb = sd_gb, sd_gc = sd_gc))
}

analyze_block_48 <- function(d) {
  cor_x1ga <- cor(d$x1[d$g == "a"], d$y[d$g == "a"])
  cor_x1gb <- cor(d$x1[d$g == "b"], d$y[d$g == "b"])
  cor_x1gc <- cor(d$x1[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x1ga = cor_x1ga, cor_x1gb = cor_x1gb, cor_x1gc = cor_x1gc))
}

analyze_block_49 <- function(d) {
  cor_x2ga <- cor(d$x2[d$g == "a"], d$y[d$g == "a"])
  cor_x2gb <- cor(d$x2[d$g == "b"], d$y[d$g == "b"])
  cor_x2gc <- cor(d$x2[d$g == "c"], d$y[d$g == "c"])
  return(list(cor_x2ga = cor_x2ga, cor_x2gb = cor_x2gb, cor_x2gc = cor_x2gc))
}

analyze_block_50 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

# ---- driver code ----
set.seed(123)
d <- make_data()

res_list <- list()
for (i in 1:50) {
  fun_name <- sprintf("analyze_block_%d", i)
  res_list[[fun_name]] <- do.call(fun_name, list(d))
}

print(res_list)
