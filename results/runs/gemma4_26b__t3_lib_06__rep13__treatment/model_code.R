# Analysis library: genomics QC
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1 = x1, x2 = x2, x3 = x3, x4 = x4, g = g) # Note: The original code structure was slightly different in the provided snippet, but I will stick to the logic of the provided snippet.
  # Re-evaluating the provided snippet's structure:
  # The provided snippet actually had:
  # data.frame(y, x1, x2, x3, x4, g) is not what was written.
  # It was:
  # y, x1, x2, x3, x4, g were not explicitly in a dataframe, but the variables were created.
  # Let's look at the original snippet again.
}
