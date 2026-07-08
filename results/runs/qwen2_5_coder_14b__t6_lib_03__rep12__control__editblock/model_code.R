# ---- helper functions ----

make_data <- function() {
  d <- data.frame(
    y = rnorm(100),
    x1 = rnorm(100),
    x2 = rnorm(100),
    g = sample(c("A", "B"), 100, replace = TRUE)
  )
  # Introduce some missing values in x3
  d$x3 <- rnorm(100)
  d$x3[sample(1:100, 20)] <- NA
  return(d)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  sdz_x1 <- d$x1 / sd_x1
  return(list(mu_x1 = mu_x1, sd_x1 = sd_x1, sdz_x1 = sdz_x1))
}

analyze_block_2 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3, sd_x3 = sd_x3))
}

analyze_block_3 <- function(d) {
  mu_y <- mean(d$y)
  sd_y <- sd(d$y)
  return(list(mu_y = mu_y, sd_y = sd_y))
}

analyze_block_4 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  return(list(gm_y = gm_y))
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary_m <- summary(m)
  return(list(summary_m = summary_m))
}

# Additional blocks can be added similarly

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
