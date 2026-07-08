# ---- seed.R ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 1)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  coef(lm(y ~ x1 + x2, data = d))          # [block 2]
}

analyze_block_3 <- function(d) {
  confint(lm(y ~ x1 + x2, data = d))        # [block 3]
}

# ... (other blocks remain unchanged for brevity)

analyze_block_55 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 55]
  list(count_x1_greater_than_1 = cnt)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged for brevity)
res_55 <- analyze_block_55(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
# ... (other prints remain unchanged for brevity)
print(res_55)
