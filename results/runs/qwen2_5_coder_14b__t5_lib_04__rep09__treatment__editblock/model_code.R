# ---- helper ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  data.frame(x1 = x1, x2 = x2, y = y)
}

# ---- analyze blocks ----

analyze_block_1 <- function(d) {
  # Standardize x1 to have unit SD
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
  list(z = z)
}

analyze_block_2 <- function(d) {
  # Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y) # [block 2]
  list(cor_xy = cor_xy)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_11 <- function(d) {
  # Standardize x1 to have unit SD
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  list(z = z)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_22 <- function(d) {
  # Count x1 > 1
  cnt <- sum(d$x1 > 1)                 # [block 22]
  list(cnt = cnt)
}

# ... (other blocks remain unchanged for brevity)

analyze_block_33 <- function(d) {
  # Fit linear model with both predictors
  m <- lm(y ~ x1 + x2, data = d)            # [block 33]
  list(m = m)
}

# ... (other blocks remain unchanged for brevity)

# ---- driver ----

set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged for brevity)
res_55 <- analyze_block_55(d)
