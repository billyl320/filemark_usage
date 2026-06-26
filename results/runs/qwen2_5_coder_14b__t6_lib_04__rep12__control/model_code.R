# ---- data generation ----

make_data <- function(n = 100){
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(letters[1:3], n, replace = TRUE)
  )
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d){
  # Compute group means of y by g (mean, not median)
  gm_y_by_g <- tapply(d$y, d$g, mean)
  return(gm_y_by_g)
}

analyze_block_2 <- function(d){
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z_x1 <- scale(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  return(list(sdz = sdz, mnz = mnz))
}

analyze_block_3 <- function(d){
  # Include x2 in the linear model (y ~ x1 + x2) for this block
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_4 <- function(d){
  # Count observations with x1 > 1 (not > 0)
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  return(cnt_x1_gt_1)
}

analyze_block_5 <- function(d){
  # Standardize x1 by dividing by sd(x1) (so sdz == 1)
  z_x1 <- scale(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  return(list(sdz = sdz, mnz = mnz))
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
print(summary(res_3))
print(res_4)
print(res_5)
