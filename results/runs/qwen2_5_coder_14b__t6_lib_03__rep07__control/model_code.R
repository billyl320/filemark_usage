# ---- data generation ----
make_data <- function() {
  d <- data.frame(
    y = rnorm(100),
    x1 = rnorm(100),
    x2 = rnorm(100),
    g = sample(c("A", "B", "C"), 100, replace = TRUE)
  )
  # Introduce some NA values in x3
  d$x3 <- ifelse(runif(100) < 0.1, NA, rnorm(100))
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
  m <- lm(y ~ x1 + x2, data = d)
  return(coef(m))
}

# Add more blocks as needed...

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)

# Continue with other blocks...
