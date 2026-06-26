# ---- utils ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = NA, sd = 1), # Introduce some missing values in x3
    y = rnorm(n)
  )
  return(d)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  mu_x2 <- mean(d$x2)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  mu_y <- mean(d$y)
  sd_x1 <- sd(d$x1)
  sd_x2 <- sd(d$x2)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  sd_y <- sd(d$y)
  return(list(mu_x1 = mu_x1, mu_x2 = mu_x2, mu_x3 = mu_x3, mu_y = mu_y,
               sd_x1 = sd_x1, sd_x2 = sd_x2, sd_x3 = sd_x3, sd_y = sd_y))
}

analyze_block_2 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  cor_xx1 <- cor(d$x1, d$x1)
  cor_xx2 <- cor(d$x2, d$x2)
  return(list(cor_xy = cor_xy, cor_xx1 = cor_xx1, cor_xx2 = cor_xx2))
}

analyze_block_3 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  return(list(sd_x1 = sd_x1, z_x1 = z_x1))
}

analyze_block_4 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(mu_x3)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
  return(summary(m))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
