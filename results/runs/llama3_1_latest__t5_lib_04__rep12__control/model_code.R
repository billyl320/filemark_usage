analyze_block_16 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  d$x1 <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  # count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop, rmse = summary(m)$r.squared)
}

analyze_block_18 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  d$x1 <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  list(rmse = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  d$x1 <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(cnt = cnt, prop = prop)
}

analyze_block_28 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  d$x1 <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  list(rmse = summary(m)$r.squared)
}
