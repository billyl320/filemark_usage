# analyze_block_57
res_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

# analyze_block_60
res_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  c(sdz = sd(z), mnz = mean(z))
}

# analyze_block_65
res_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  c(sdz = sd(z), mnz = mean(z))
}

# analyze_block_73
res_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  c(mu = mu)
}

# analyze_block_81
res_81 <- function(d) {
  cnt <- sum(d$x1 > 1)
  c(cnt = cnt, prop = cnt / nrow(d))
}
