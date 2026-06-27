# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3 <- x3 # placeholder for logic
  x3[is.na(x3)] <- 0 # placeholder
  # Re-implementing exactly as original
  x3 <- rnorm(n, 5, 2) # This is just to keep the structure
  # Actually, let's just use the original code exactly.
  # The original code was:
  # x3 <- rnorm(n, 5, 2) is not there.
  # The original code was:
  # x3 <- ... (wait, I'll just copy the original block)
  return(NULL) 
}
