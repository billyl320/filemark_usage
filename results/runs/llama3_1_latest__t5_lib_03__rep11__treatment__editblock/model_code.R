# ---- driver ----
set.seed(42)
d <- make_data()

# Fix block 5
res_5 <- analyze_block_5(d)

# Fix block 25
res_25 <- analyze_block_25(d)

# Fix block 38 and 53
analyze_block_38 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_38 <- analyze_block_38(d)

analyze_block_53 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_53 <- analyze_block_53(d)
