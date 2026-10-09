# ---- block 5 ----
res_5 <- analyze_block_5(d)
# ...
# ---- block 25 ----
res_25 <- analyze_block_25(d)
# ...
# ---- block 38 ----
res_38 <- analyze_block_38(d)
# ...
# ---- block 53 ----
res_53 <- analyze_block_53(d)
# ---- block 5 ----
analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 5]
  # ... rest of function
}

# ---- block 25 ----
analyze_block_25 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 25]
  # ... rest of function
}

# ---- block 38 ----
analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 38]
  # ... rest of function
}

# ---- block 53 ----
analyze_block_53 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 53]
  # ... rest of function
}
