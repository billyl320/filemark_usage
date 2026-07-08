# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], size=n, replace=TRUE)
  y <- 2*x1 + 3*x2 + rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, n/4)] <- NA  # Introduce some missing values
  data.frame(x1=x1, x2=x2, g=g, y=y, x3=x3)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data=d)
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count=cnt)
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  list(count=cnt)
}

analyze_block_4 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  list(group_means=gm)
}

analyze_block_5 <- function(d) {
  mx3 <- mean(d$x3, na.rm=TRUE)
  list(mean_x3=mx3)
}

# Additional blocks can be similarly updated if needed

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
