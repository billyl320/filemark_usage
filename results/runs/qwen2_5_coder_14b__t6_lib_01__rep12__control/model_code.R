# Function to generate sample data
make_data <- function() {
  set.seed(42)
  n <- 100
  d <- data.frame(
    y = rnorm(n),
    x1 = rnorm(n),
    x2 = rnorm(n),
    g = sample(c("A", "B", "C"), n, replace = TRUE),
    x3 = c(rnorm(95), NA)  # Introduce some missing values for x3
  )
  return(d)
}

# Analyze block functions with requested changes

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(cnt = cnt)
}

analyze_block_62 <- function(d) {
  gm <- tapply(d$y, d$g, mean, na.rm = TRUE)
  list(gm = gm)
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_66 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = sd(z))
}

analyze_block_68 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  list(mu = mu)
}

# ---- driver ----
set.seed(42)
d <- make_data()

res_60 <- analyze_block_60(d)
res_62 <- analyze_block_62(d)
res_64 <- analyze_block_64(d)
res_66 <- analyze_block_66(d)
res_68 <- analyze_block_68(d)

# Print results
print(res_60)
print(res_62)
print(res_64)
print(res_66)
print(res_68)
