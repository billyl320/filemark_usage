# ---- data generation ----
make_data <- function() {
  set.seed(42)
  
  # Generate random variables
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  
  # Generate y with a linear relationship and some noise
  beta0 <- 10
  beta1 <- 0.5
  beta2 <- -0.3
  epsilon <- rnorm(n, mean = 0, sd = 10)
  y <- beta0 + beta1 * x1 + beta2 * x2 + epsilon
  
  # Introduce missing values in x3
  x3 <- rnorm(n, mean = 50, sd = 10)
  x3[sample(1:n, size = floor(n * 0.2), replace = FALSE)] <- NA
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y, x3 = x3)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1),
       sd_x1 = sd(d$x1),
       mean_x2 = mean(d$x2),
       sd_x2 = sd(d$x2))
}

analyze_block_2 <- function(d) {
  list(count_g_A = sum(d$g == "A"),
       count_g_B = sum(d$g == "B"))
}

analyze_block_3 <- function(d) {
  list(mean_y_given_g_A = mean(d$y[d$g == "A"]),
       mean_y_given_g_B = mean(d$y[d$g == "B"]))
}

analyze_block_4 <- function(d) {
  list(sd_y_given_g_A = sd(d$y[d$g == "A"]),
       sd_y_given_g_B = sd(d$y[d$g == "B"]))
}

analyze_block_5 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y),
       cor_x2_y = cor(d$x2, d$y))
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_7 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE),
       sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_9 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE),
       sd_x3 = sd(d$x3, na.rm = TRUE))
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
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(coef(res_6))
print(res_7)
print(coef(res_8))
print(res_9)
