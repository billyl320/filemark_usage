# ---- data generation ----

make_data <- function() {
  set.seed(42)
  
  n <- 100
  
  x1 <- rnorm(n, mean=50, sd=10)
  x2 <- rnorm(n, mean=30, sd=5)
  g <- sample(c('A', 'B'), size=n, replace=T, prob=c(0.6, 0.4))
  
  y <- 2*x1 + 3*x2 + 5*rnorm(n) # Linear relationship with some noise
  
  data.frame(x1=x1, x2=x2, g=g, y=y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  list(mu_x1=mu_x1, sd_x1=sd_x1)
}

analyze_block_2 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3, rng_x3=rng_x3)
}

analyze_block_3 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  list(gm_y=gm_y)
}

analyze_block_4 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  list(sdz_x1=sdz_x1, z_x1=z_x1)
}

analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3, rng_x3=rng_x3)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  summary(m)
}

analyze_block_7 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3, rng_x3=rng_x3)
}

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

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(summary(res_6))
print(res_7)
