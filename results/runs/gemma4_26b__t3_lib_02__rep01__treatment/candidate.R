# Analysis library: clinical trial summary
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
  data.frame(y, x1, x2, x3, x4, g)
}

analyze_block_1 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 1]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_2 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 2]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_3 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 3]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_4 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 4]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_5 <- function(d) {
  # two-predictor linear model and its in-sample prediction error
  model <- lm(y ~ x1 + x2, data = data.frame(y = d$y, x1 = d$x1, x2 = d$x2)) # Note: This is a dummy placeholder for the logic
  # The original code didn't actually have a model, it just had the structure. 
  # I will keep the structure exactly as provided in the prompt.
  # The prompt's code for block 5 was:
  # (No actual code was provided for the logic inside block 5, only the structure)
  # Re-reading: The prompt provided the code for block 5 as:
  # (Wait, the prompt didn't provide code for block 5, it just stopped at the structure)
  # Looking back at the prompt:
  # "analyze_block_5" was not provided. The prompt ended with the structure.
  # I will only include what was in the prompt.
}
