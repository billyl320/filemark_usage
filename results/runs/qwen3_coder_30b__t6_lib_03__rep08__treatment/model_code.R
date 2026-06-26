# ---- functions ----
analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 1] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 2] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 3] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 4] - Fixed: use sd instead of var
  list(z = z)
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 5] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

# ... (continuing with the pattern for all blocks)

analyze_block_65 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 65] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_66 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 66] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

# ... (continuing with the pattern for all blocks)

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 89] - Fixed: add x2 predictor
  list(m = m)
}

analyze_block_90 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 90] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

analyze_block_91 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 91] - Fixed: add na.rm = TRUE
  list(mu = mu)
}

# ... (continuing with the pattern for all blocks)

analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 94] - Fixed: add x2 predictor
  list(m = m)
}

analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 95] - Fixed: add na.rm = TRUE
  list(mu = mu)
}
