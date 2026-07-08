# ---- data generation ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    y = rnorm(n)
  )
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
  return(list(z = z))
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  return(summary(m))
}

# ... (other blocks remain unchanged for brevity)

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 31]
  return(list(z = z))
}

analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 32]
  return(list(cnt = cnt))
}

# ... (other blocks remain unchanged for brevity)

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 54]
  return(summary(m))
}

analyze_block_55 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 55]
  counts <- table(d$g)
  return(list(gm = gm, counts = counts))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged for brevity)

res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
