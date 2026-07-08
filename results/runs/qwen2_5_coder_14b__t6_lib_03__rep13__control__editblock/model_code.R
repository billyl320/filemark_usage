# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  d$y <- with(d, x1 + x2 + ifelse(g == "a", 0.5, 0) + rnorm(n))
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3, range_x3 = range_x3))
}

analyze_block_2 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  range_x1 <- range(d$x1)
  return(list(mu_x1 = mu_x1, sd_x1 = sd_x1, range_x1 = range_x1))
}

analyze_block_3 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  ct_g <- table(d$g)
  return(list(gm_y = gm_y, ct_g = ct_g))
}

analyze_block_4 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  mu_z_x1 <- mean(z_x1)
  sd_z_x1 <- sd(z_x1)
  return(list(mu_z_x1 = mu_z_x1, sd_z_x1 = sd_z_x1))
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary_m <- summary(m)
  return(summary_m)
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
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
