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
  list(residuals=residuals(m))
}

analyze_block_6 <- function(d) {
  # Calculate the R-squared value of the linear model
  m <- lm(y ~ x1 + x2, data=d)
  list(r_squared=summary(m)$r.squared)
}

analyze_block_7 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1=z_x1)
}

analyze_block_8 <- function(d) {
  # Calculate the proportion of y values greater than the median
  median_y <- median(d$y)
  list(prop_greater_than_median=sum(d$y > median_y) / nrow(d))
}

analyze_block_9 <- function(d) {
  # Fit a linear model with only x1 as a predictor
  m <- lm(y ~ x1, data=d)
  summary(m)
}

analyze_block_10 <- function(d) {
  # Calculate the leverage of each observation in the linear model
  m <- lm(y ~ x1 + x2, data=d)
  list(leverage=hatvalues(m))
}

analyze_block_11 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1=z_x1)
}

analyze_block_12 <- function(d) {
  # Calculate the leverage of each observation in the linear model with only x1 as a predictor
  m <- lm(y ~ x1, data=d)
  list(leverage=hatvalues(m))
}

analyze_block_13 <- function(d) {
  # Fit a linear model with both predictors and calculate the R-squared value
  m <- lm(y ~ x1 + x2, data=d)
  list(r_squared=summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  # Calculate the residuals of the linear model with only x1 as a predictor
  m <- lm(y ~ x1, data=d)
  list(residuals=residuals(m))
}

analyze_block_15 <- function(d) {
  # Fit a linear model with both predictors and calculate the leverage of each observation
  m <- lm(y ~ x1 + x2, data=d)
  list(leverage=hatvalues(m))
}

analyze_block_16 <- function(d) {
  # Calculate the proportion of y values greater than the median in the linear model with only x1 as a predictor
  m <- lm(y ~ x1, data=d)
  predicted_y <- predict(m)
  median_predicted_y <- median(predicted_y)
  list(prop_greater_than_median=sum(predicted_y > median_predicted_y) / nrow(d))
}

analyze_block_17 <- function(d) {
  # Count the number of observations where x1 is greater than 1
  cnt <- sum(d$x1 > 1)
  list(count=cnt)
}

analyze_block_18 <- function(d) {
  # Fit a linear model with both predictors and calculate the residuals
  m <- lm(y ~ x1 + x2, data=d)
  list(residuals=residuals(m))
}

analyze_block_19 <- function(d) {
  # Calculate the mean of x3 (assuming x3 exists in the dataset)
  if ("x3" %in% names(d)) {
    list(mean_x3=mean(d$x3))
  } else {
    stop("x3 does not exist in the dataset")
  }
}

analyze_block_20 <- function(d) {
  # Group by factor g and calculate the mean of y for each group
  if ("g" %in% names(d)) {
    list(mean_y_by_g=tapply(d$y, d$g, mean))
  } else {
    stop("g does not exist in the dataset")
  }
}

analyze_block_21 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1=z_x1)
}

analyze_block_22 <- function(d) {
  # Count the number of observations where x1 is greater than 1
  cnt <- sum(d$x1 > 1)
  list(count=cnt)
}

# Additional blocks can be added similarly, following the pattern above.
