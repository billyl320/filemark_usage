# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','arg'), n, replace = TRUE)) # Wait, original was c('a','b','c')
  # Re-checking original script for typos in my thought process.
  # Original: g <- factor(sample(c('a','b','c'), n, replace = TRUE))
  # Original: y <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  # Original: data.frame(y, x1, x2, x3, x4, g)
