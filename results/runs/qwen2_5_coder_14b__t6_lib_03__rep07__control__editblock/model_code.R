# ---- data generation ----
make_data <- function() {
  set.seed(42)
  
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  y <- 3 * x1 + 2 * x2 + rnorm(n, mean = 0, sd = 10)
  
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  d <- data.frame(x1, x2, y, g)
  
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  cor_xy <- cor(d$x1, d$y)
  
  return(list(mu_x1 = mu_x1, sd_x1 = sd_x1, mu_y = mu_y, sd_y = sd_y, cor_xy = cor_xy))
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
  mu_gA <- mean(d$y[d$g == "A"])
  mu_gB <- mean(d$y[d$g == "B"])
  sd_gA <- sd(d$y[d$g == "A"])
  sd_gB <- sd(d$y[d$g == "B"])
  
  return(list(mu_gA = mu_gA, mu_gB = mu_gB, sd_gA = sd_gA, sd_gB = sd_gB))
}

analyze_block_5 <- function(d) {
  cor_x1_y <- cor(d$x1, d$y)
  cor_x2_y <- cor(d$x2, d$y)
  
  return(list(cor_x1_y = cor_x1_y, cor_x2_y = cor_x2_y))
}

analyze_block_6 <- function(d) {
  sdz_x1 <- scale(d$x1)[,1]
  
  return(list(sdz_x1 = sdz_x1))
}

analyze_block_7 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_8 <- function(d) {
  mu_y_given_gA <- mean(d$y[d$g == "A"])
  mu_y_given_gB <- mean(d$y[d$g == "B"])
  
  return(list(mu_y_given_gA = mu_y_given_gA, mu_y_given_gB = mu_y_given_gB))
}

analyze_block_9 <- function(d) {
  sd_y_given_gA <- sd(d$y[d$g == "A"])
  sd_y_given_gB <- sd(d$y[d$g == "B"])
  
  return(list(sd_y_given_gA = sd_y_given_gA, sd_y_given_gB = sd_y_given_gB))
}

analyze_block_10 <- function(d) {
  cor_x1_x2 <- cor(d$x1, d$x2)
  
  return(list(cor_x1_x2 = cor_x1_x2))
}

analyze_block_11 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_12 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
  
  return(summary(lm_model))
}

analyze_block_13 <- function(d) {
  mu_y_given_gA <- mean(d$y[d$g == "A"])
  mu_y_given_gB <- mean(d$y[d$g == "B"])
  
  return(list(mu_y_given_gA = mu_y_given_gA, mu_y_given_gB = mu_y_given_gB))
}

analyze_block_14 <- function(d) {
  sd_y_given_gA <- sd(d$y[d$g == "A"])
  sd_y_given_gB <- sd(d$y[d$g == "B"])
  
  return(list(sd_y_given_gA = sd_y_given_gA, sd_y_given_gB = sd_y_given_gB))
}

analyze_block_15 <- function(d) {
  cor_x1_x2 <- cor(d$x1, d$x2)
  
  return(list(cor_x1_x2 = cor_x1_x2))
}

analyze_block_16 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_17 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
  
  return(summary(lm_model))
}

analyze_block_18 <- function(d) {
  mu_y_given_gA <- mean(d$y[d$g == "A"])
  mu_y_given_gB <- mean(d$y[d$g == "B"])
  
  return(list(mu_y_given_gA = mu_y_given_gA, mu_y_given_gB = mu_y_given_gB))
}

analyze_block_19 <- function(d) {
  sd_y_given_gA <- sd(d$y[d$g == "A"])
  sd_y_given_gB <- sd(d$y[d$g == "B"])
  
  return(list(sd_y_given_gA = sd_y_given_gA, sd_y_given_gB = sd_y_given_gB))
}

analyze_block_20 <- function(d) {
  cor_x1_x2 <- cor(d$x1, d$x2)
  
  return(list(cor_x1_x2 = cor_x1_x2))
}

analyze_block_21 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_22 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
  
  return(summary(lm_model))
}

analyze_block_23 <- function(d) {
  mu_y_given_gA <- mean(d$y[d$g == "A"])
  mu_y_given_gB <- mean(d$y[d$g == "B"])
  
  return(list(mu_y_given_gA = mu_y_given_gA, mu_y_given_gB = mu_y_given_gB))
}

analyze_block_24 <- function(d) {
  sd_y_given_gA <- sd(d$y[d$g == "A"])
  sd_y_given_gB <- sd(d$y[d$g == "B"])
  
  return(list(sd_y_given_gA = sd_y_given_gA, sd_y_given_gB = sd_y_given_gB))
}

analyze_block_25 <- function(d) {
  cor_x1_x2 <- cor(d$x1, d$x2)
  
  return(list(cor_x1_x2 = cor_x1_x2))
}

analyze_block_26 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, rng_x3 = rng_x3))
}

analyze_block_27 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
  
  return(summary(lm_model))
}

analyze_block_28 <- function(d) {
  mu_y_given_gA <- mean(d$y[d$g == "A"])
  mu_y_given_gB <- mean(d$y[d$g == "B"])
  
  return(list(mu_y_given_gA = mu_y_given_gA, mu_y_given_gB = mu_y_given_gB))
}

analyze_block_29 <- function(d) {
  sd_y_given_gA <- sd(d$y[d$g == "A"])
  sd_y_given_gB <- sd(d$y[d$g == "B"])
  
  return(list(sd_y_given_gA = sd_y_given_gA, sd_y_given_gB = sd_y_given_gB))
}

analyze_block_30 <- function(d) {
  cor_x1_x2 <- cor(d$x1, d$x2)
  
  return(list(cor_x1_x2 = cor_x1_x2))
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
  analyze_block_30(d)
)

# Print the results
print(res_list)
