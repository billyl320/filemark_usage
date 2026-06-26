# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- sample(10:20, size=1)
  data.frame(
    x1 = rnorm(n),
    x2 = runif(n),
    x3 = rpois(n, lambda=5),
    g = factor(sample(letters[1:3], size=n, replace=TRUE))
  )
}

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x2 = sd(d$x2))
}

# ... (other analyze_block functions remain unchanged)

analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_92 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ... (other analyze_block functions remain unchanged)

analyze_block_95 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other res assignments remain unchanged)
res_65 <- analyze_block_65(d)
# ... (other res assignments remain unchanged)
res_92 <- analyze_block_92(d)
# ... (other res assignments remain unchanged)
res_95 <- analyze_block_95(d)

# ---- output ----
print(res_1)
print(res_2)
# ... (other print statements remain unchanged)
print(res_65)
print(res_92)
print(res_95)
