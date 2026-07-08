# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                     # [block 2]
  list(count_x1_greater_than_0 = cnt)
}

# ... (other analyze_block functions remain unchanged for brevity)

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                    # [block 39]
  list(count_x1_greater_than_1 = cnt)
}

# ... (other analyze_block functions remain unchanged for brevity)

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)             # [block 47]
  list(group_means = gm)
}

# ... (other analyze_block functions remain unchanged for brevity)

analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)          # [block 61]
  list(mean_x3 = mu)
}

# ... (other analyze_block functions remain unchanged for brevity)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other res assignments remain unchanged for brevity)
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
res_70 <- analyze_block_70(d)
# ... (other res assignments remain unchanged for brevity)
res_95 <- analyze_block_95(d)

# Print results to verify
print(res_1)
print(res_2)
print(res_3)
# ... (other print statements remain unchanged for brevity)
print(res_65)
print(res_66)
print(res_67)
print(res_68)
print(res_69)
print(res_70)
# ... (other print statements remain unchanged for brevity)
print(res_95)
