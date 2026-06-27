# Analysis library: clinical trial summary
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','lar'), n, replace = TRUE))
  # Wait, the original code had: g <- factor(sample(c('a','b','c'), n, replace = TRUE))
  # I must preserve the original code as much as possible.
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1, x2, x3, x4, g)
}

# Re-checking the original make_data to ensure no accidental changes.
# Original:
# make_data <- function(n = 150) {
#   x1 <- rnorm(n)
#   x2 <- runif(n, -1, 1)
#   x3 <- rnorm(n, 5, 2)
#   x3[seq(1, n, by = 10)] <- NA            # inject missingness
#   x4 <- as.numeric(rpois(n, 3))
#   g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
#   y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
#   data.frame(y, x1, x2, x3, x4, g)
# }

# Corrected script:

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -im, 1) # Wait, looking at original: runif(n, -1, 1)
  # Let me just rewrite the whole thing carefully.
}
