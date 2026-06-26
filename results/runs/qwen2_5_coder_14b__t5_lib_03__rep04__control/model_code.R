# ---- make_data ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = x1 + x2, sd = 0.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  
  # Introduce some missing values in x3
  x3[sample(1:n, size = 10)] <- NA
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g)
}

# ---- analyze blocks ----

analyze_block_1 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_2 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# ... (other blocks remain unchanged)

analyze_block_15 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# ... (other blocks remain unchanged)

analyze_block_25 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# ... (other blocks remain unchanged)

analyze_block_35 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# ... (other blocks remain unchanged)

analyze_block_45 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# ... (other blocks remain unchanged)

analyze_block_18 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ... (other blocks remain unchanged)

analyze_block_28 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  list(cnt_x1_gt_1 = cnt_x1_gt_1)
}

# ... (other blocks remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged)
