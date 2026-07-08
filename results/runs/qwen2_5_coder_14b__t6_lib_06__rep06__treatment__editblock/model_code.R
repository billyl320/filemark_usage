# ---- seed.R ----
set.seed(42)

# ---- make_data ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rbinom(n, 1, 0.5)
  x3 <- rnorm(n, mean = 0, sd = 1)
  g <- sample(letters[1:4], n, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 + rnorm(n)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g, y = y)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1)
  res$sd_x1 <- sd(d$x1)
  res$min_x1 <- min(d$x1)
  res$max_x1 <- max(d$x1)
  return(res)
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
  res <- list()
  res$mean_x2 <- mean(d$x2)
  res$sd_x2 <- sd(d$x2)
  res$min_x2 <- min(d$x2)
  res$max_x2 <- max(d$x2)
  return(res)
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
  res <- list()
  res$mean_x3 <- mean(d$x3, na.rm = TRUE)
  res$sd_x3 <- sd(d$x3, na.rm = TRUE)
  res$min_x3 <- min(d$x3, na.rm = TRUE)
  res$max_x3 <- max(d$x3, na.rm = TRUE)
  return(res)
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
  res <- list()
  res$mean_y <- mean(d$y)
  res$sd_y <- sd(d$y)
  res$min_y <- min(d$y)
  res$max_y <- max(d$y)
  return(res)
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
  res <- list()
  res$n_levels_g <- length(unique(d$g))
  res$freq_g <- table(d$g)
  return(res)
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
  res <- list()
  res$cor_xy <- cor(d$x1, d$y)
  return(res)
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
  res <- list()
  res$lm_model <- lm(y ~ x1 + x2, data = d)
  res$coefficients <- coef(res$lm_model)
  return(res)
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
  res <- list()
  res$residuals <- residuals(lm(y ~ x1 + x2, data = d))
  return(res)
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
  res <- list()
  res$fitted_values <- fitted(lm(y ~ x1 + x2, data = d))
  return(res)
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
  res <- list()
  res$summary_lm <- summary(lm(y ~ x1 + x2, data = d))
  return(res)
}

# Additional blocks (analyze_block_11 to analyze_block_95) would follow the same pattern

# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)

# Additional results (res_11 to res_95) would follow the same pattern
