# ---- seed.R ----

make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = runif(n, min = 0, max = 1),
    x3 = rnorm(n, mean = 0, sd = 1)
  )
  # Introduce some NA values in x3 for testing
  d$x3[sample(1:n, n/10)] <- NA
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  mu <- mean(d$x1)
  sd <- sd(d$x1)
  return(list(mu = mu, sd = sd))
}

analyze_block_2 <- function(d) {
  median_val <- median(d$x2)
  range_val <- max(d$x2) - min(d$x2)
  return(list(median = median_val, range = range_val))
}

analyze_block_3 <- function(d) {
  cor_val <- cor(d$x1, d$x2)
  return(list(correlation = cor_val))
}

analyze_block_4 <- function(d) {
  quantiles <- quantile(d$x1, probs = c(0.25, 0.5, 0.75))
  return(list(quantiles = quantiles))
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sd <- sd(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd))
}

# ... (continue with the rest of the analyze_block functions)

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_20 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sd <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd, range = rng))
}

analyze_block_21 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  ct <- table(d$g)
  return(list(group_means = gm, counts = ct))
}

# ... (continue with the rest of the analyze_block functions)

analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(count = cnt, proportion = prop))
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}

analyze_block_55 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sd <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd, range = rng))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (continue with the rest of the res assignments)

# ---- end ----
