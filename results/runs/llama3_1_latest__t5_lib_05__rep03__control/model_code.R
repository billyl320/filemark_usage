analyze_block_12 <- function(d) {
  # linear model
  m <- lm(y ~ x1 + x2, data = d)
  # summary of linear model
  summary(m)
}

analyze_block_13 <- function(d) {
  # mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  # standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  # compute the variance of z
  var_z <- var(z)
  # check if var_z is close to 1
  assertThat(var_z, close_to(1))
}

analyze_block_14 <- function(d) {
  # group-wise summary of y by factor g
  gm_y_g <- tapply(d$y, d$g, mean)
  # table of counts for each level of g
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

analyze_block_15 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  # compute the variance of z
  var_z <- var(z)
  # check if var_z is close to 1
  assertThat(var_z, close_to(1))
}

analyze_block_16 <- function(d) {
  # count of observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  # proportion of observations with x1 > 1
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}
