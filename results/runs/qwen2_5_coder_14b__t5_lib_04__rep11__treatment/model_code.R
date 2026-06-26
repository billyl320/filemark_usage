# ---- make_data.R ----
make_data <- function() {
  n <- sample(50:100, size=1)
  x1 <- rnorm(n, mean=50, sd=10)
  x2 <- rnorm(n, mean=30, sd=5)
  y <- 2*x1 + 3*x2 + rnorm(n, mean=0, sd=10)
  data.frame(x1=x1, x2=x2, y=y)
}

# ---- analyze_blocks.R ----
analyze_block_1 <- function(d) {
  # Calculate the mean of x1 and x2
  list(mean_x1=mean(d$x1), mean_x2=mean(d$x2))
}

analyze_block_2 <- function(d) {
  # Calculate the standard deviation of y
  list(sd_y=sd(d$y))
}

analyze_block_3 <- function(d) {
  # Calculate the correlation between x1 and x2
  list(correlation=cor(d$x1, d$x2))
}

analyze_block_4 <- function(d) {
  # Fit a linear model with both predictors
  m <- lm(y ~ x1 + x2, data=d)
  summary(m)
}

analyze_block_5 <- function(d) {
  # Calculate the residuals of the linear model
  m <- lm(y ~ x1 + x2, data=d)
  list(residuals=resid(m))
}

analyze_block_6 <- function(d) {
  # Predict y values using the linear model
  m <- lm(y ~ x1 + x2, data=d)
  list(predictions=predict(m))
}

analyze_block_7 <- function(d) {
  # Calculate the R-squared value of the linear model
  m <- lm(y ~ x1 + x2, data=d)
  list(r_squared=summary(m)$r.squared)
}

analyze_block_8 <- function(d) {
  # Calculate the coefficient of determination (R-squared)
  m <- lm(y ~ x1 + x2, data=d)
  list(coef_determination=summary(m)$adj.r.squared)
}

analyze_block_9 <- function(d) {
  # Fit a linear model with both predictors and calculate residuals
  m <- lm(y ~ x1 + x2, data=d)
  list(residuals=resid(m))
}

analyze_block_10 <- function(d) {
  # Calculate the mean squared error of the predictions
  m <- lm(y ~ x1 + x2, data=d)
  predictions <- predict(m)
  mse <- mean((d$y - predictions)^2)
  list(mean_squared_error=mse)
}

analyze_block_11 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1=z_x1)
}

# ---- driver.R ----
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
res_11 <- analyze_block_11(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
