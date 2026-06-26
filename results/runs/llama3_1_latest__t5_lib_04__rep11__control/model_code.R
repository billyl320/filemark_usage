analyze_block_16 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  
  res <- list(
    y_mean = mean(d$y),
    x1_mean = mean(d$x1_std),
    x2_mean = mean(d$x2),
    n = nrow(d)
  )
  return(res)
}

analyze_block_18 <- function(d) {
  # linear model with x2
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    y_mean = mean(d$y),
    x1_mean = mean(d$x1_std),
    x2_mean = mean(d$x2),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}

analyze_block_17 <- function(d) {
  # count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  
  res <- list(
    cnt = cnt,
    prop = cnt / nrow(d),
    y_mean = mean(d$y),
    x1_mean = mean(d$x1_std),
    x2_mean = mean(d$x2),
    n = nrow(d)
  )
  return(res)
}

analyze_block_19 <- function(d) {
  # linear model with x2
  m <- lm(y ~ x1 + x2, data = d)
  
  res <- list(
    y_mean = mean(d$y),
    x1_mean = mean(d$x1_std),
    x2_mean = mean(d$x2),
    r2 = summary(m)$r.squared,
    n = nrow(d)
  )
  return(res)
}
