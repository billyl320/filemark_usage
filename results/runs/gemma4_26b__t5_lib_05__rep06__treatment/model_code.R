# Updated R script with requested fixes

# ... (previous code remains the same)

# [Block 2 updated to include x2]
# ...
res_2 <- lm(y ~ x1 + x2, data = d) 
# ...

# [Block 25 updated to use sd() instead of var()]
analyze_block_25 <- function(d) {
  # ...
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  # ...
}

# [Block 48 updated to include na.rm = TRUE]
analyze_block_48 <- function(d) {
  # ...
  mu <- mean(d$x3, na.rm = TRUE)
  # ...
}

# [Block 50 updated to use sd() instead of var()]
analyze_block_50 <- function(d) {
  # ...
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  # ...
}

# ... (rest of the script remains the same)
