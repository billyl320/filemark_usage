# ---- seed.R ----

make_data <- function() {
  set.seed(42)
  n <- 500
  d <- data.frame(
    x1 = rnorm(n, mean = 10, sd = 2),
    x2 = rpois(n, lambda = 3),
    y = rnorm(n, mean = 20, sd = 4),
    g = sample(c("A", "B", "C"), n, replace = TRUE)
  )
  d$x3 <- ifelse(runif(n) < 0.1, NA, d$x1 * d$x2 + rnorm(n, sd = 5))
  return(d)
}

# ---- analyze functions ----

analyze_block_1 <- function(d) {
  # [block 1]
  summary_stats <- list(
    mean_x1 = mean(d$x1),
    median_x2 = median(d$x2),
    sd_y = sd(d$y)
  )
  return(summary_stats)
}

analyze_block_2 <- function(d) {
  # [block 2]
  group_means <- tapply(d$y, d$g, mean)
  return(group_means)
}

analyze_block_3 <- function(d) {
  # [block 3]
  correlation_xy <- cor(d$x1, d$y)
  return(correlation_xy)
}

# ... (other analyze functions remain unchanged)

analyze_block_29 <- function(d) {
  # [block 29]
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (other analyze functions remain unchanged)

analyze_block_41 <- function(d) {
  # [block 41]
  mu <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(list(mu = mu, sd = sd_x3))
}

# ... (other analyze functions remain unchanged)

analyze_block_44 <- function(d) {
  # [block 44]
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (other analyze functions remain unchanged)

analyze_block_47 <- function(d) {
  # [block 47]
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (other analyze functions remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged)
