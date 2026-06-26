# Modify analyze_block_15(d) to count observations with x1 > 1
res_15 <- analyze_block_15_modified(d)

# Modify analyze_block_13(d) to compute group means of y by g (mean, not median)
res_13 <- analyze_block_13_modified(d)

# Modify analyze_block_35(d) to count observations with x1 > 1
res_35 <- analyze_block_35_modified(d)

# Modify analyze_block_53(d) to compute group means of y by g (mean, not median)
res_53 <- analyze_block_53_modified(d)


# Function definitions

analyze_block_15_modified <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_13_modified <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_35_modified <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_53_modified <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
