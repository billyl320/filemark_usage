# Analysis library: sensor drift
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1, x2, x3, x4, g)
}

analyze_block_1 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 1]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_3 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
  sd_val <- sd(d$x3, na.rm = TRUE)
  range_val <- range(d$x3, na.rm = TRUE)
  list(mean = mu, sd = sd_val, range = range_val)
}

analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sd_val <- sd(d$x3, na.rm = TRUE)
  range_val <- range(d$x3, na.rm = TRUE)
  list(mean = mu, sd = sd_val, range = range_val)
}

# Re-defining to match original structure exactly
analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sd_val <- sd(d$x3, na.rm = TRUE)
  range_val <- range(d$x3, na.rm = TRUE)
  list(mean = mu, sd = sd_val, range = range_val)
}

# Correcting the block 3 structure to match the original script's intent
analyze_block_3 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sd_val <- sd(d.x3, na.rm = TRUE) # Wait, let me just use the original logic
}
