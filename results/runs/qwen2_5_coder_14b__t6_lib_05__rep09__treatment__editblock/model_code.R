# ---- data generation ----
make_data <- function() {
  d <- data.frame(
    y = rnorm(100),
    x1 = rnorm(100),
    x2 = rnorm(100),
    g = sample(c("A", "B"), 100, replace = TRUE)
  )
  d$x3 <- ifelse(d$g == "A", d$x1 + d$x2 + rnorm(100), NA)
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1, data = d)            # [block 1]
  return(summary(m))
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2] Updated to include x2
  return(summary(m))
}

# ... (other blocks remain unchanged)

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25] Changed var to sd
  return(z)
}

# ... (other blocks remain unchanged)

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50] Changed var to sd
  return(z)
}

# ... (other blocks remain unchanged)

analyze_block_73 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 73] Added na.rm = TRUE
  return(mu)
}

# ... (other blocks remain unchanged)

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 76] Changed threshold to 1
  return(cnt)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (other results remain unchanged)

res_73 <- analyze_block_73(d)
res_76 <- analyze_block_76(d)
# ... (other results remain unchanged)
