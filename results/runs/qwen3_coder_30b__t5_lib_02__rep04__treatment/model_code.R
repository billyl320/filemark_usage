# ---- functions ----
analyze_block_1 <- function(d) {
  # ... existing code ...
}

# ... other functions ...

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... other functions ...

analyze_block_41 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 41]
  list(mu = mu)
}

# ... other functions ...

analyze_block_44 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 44]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ... other functions ...

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)          # [block 47]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ... other functions ...
