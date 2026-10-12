<<<<<<< make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1, x2, x3, x4, g)
}

analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 15]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_23 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_25 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 25]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_27 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 27]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> 
