# ---- data generation ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 1 + 2 * x1 + 3 * x2 + rnorm(n) # Linear relationship with noise
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  res <- list()
  res$mean_y_by_g <- tapply(d$y, d$g, mean)
  return(res)
}

analyze_block_2 <- function(d) {
  res <- list()
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res$sdz <- sd(z)
  res$mnz <- mean(z)
  return(res)
}

analyze_block_3 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  res$residuals <- residuals(m)
  return(res)
}

analyze_block_4 <- function(d) {
  res <- list()
  cnt <- sum(d$x1 > 1)
  res$cnt_x1_gt_1 <- cnt
  return(res)
}

analyze_block_5 <- function(d) {
  res <- list()
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res$sdz <- sd(z)
  res$mnz <- mean(z)
  return(res)
}

# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results for verification
print(res_1$mean_y_by_g)
print(res_2$sdz)
print(res_3$residuals[1:10]) # Display first 10 residuals
print(res_4$cnt_x1_gt_1)
print(res_5$sdz)
