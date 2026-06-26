# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_y = mean(d$y), sd_x1 = sd(d$x1), count_x1 = sum(d$x1 > 1))
}

analyze_block_2 <- function(d) {
  list(mean_y = mean(d$y), sd_x1 = sd(d$x1), count_x1 = sum(d$x1 > 1))
}

analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_x1 = sd(d$x1), count_x1 = sum(d$x1 > 1))
}

# ... (similar pattern for all blocks)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... continue for all blocks
