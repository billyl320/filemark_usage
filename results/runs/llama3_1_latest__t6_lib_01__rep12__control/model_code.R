# Analyze blocks 1-95 in make_data()

analyze_block_1 <- function(d) {
  res <- list()
  res$mean_x1 <- mean(d$x1)
  return(res)
}

analyze_block_2 <- function(d) {
  res <- list()
  res$median_y <- median(d$y)
  return(res)
}

analyze_block_3 <- function(d) {
  res <- list()
  res$n_obs <- nrow(d)
  return(res)
}

# ... (blocks 4-95 similar)

analyze_block_96 <- function(d) {
  res <- list()
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  res$cnt_x1_gt_1 <- cnt
  res$prop_x1_gt_1 <- prop
  return(res)
}

analyze_block_97 <- function(d) {
  res <- list()
  gm_y_g <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  res$gm_y_g <- gm_y_g
  res$counts_g <- counts
  return(res)
}

analyze_block_98 <- function(d) {
  res <- list()
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  res$rmse <- rmse
  res$r2 <- r2
  return(res)
}

analyze_block_99 <- function(d) {
  res <- list()
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  res$sdz <- sdz
  res$mnz <- mnz
  return(res)
}

analyze_block_100 <- function(d) {
  res <- list()
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  res$mu_x3 <- mu_x3
  res$sdv_x3 <- sdv_x3
  res$rng_x3 <- rng_x3
  return(res)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_96 <- analyze_block_96(d)
res_97 <- analyze_block_97(d)
res_98 <- analyze_block_98(d)
res_99 <- analyze_block_99(d)
res_100 <- analyze_block_100(d)

# ... (blocks 101-95 similar)
