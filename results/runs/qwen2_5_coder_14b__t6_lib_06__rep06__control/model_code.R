# ---- functions ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- runif(n, min = 0, max = 10)
  x3 <- rnorm(n, mean = 0, sd = 1)
  g <- sample(c("A", "B"), n, replace = TRUE)
  
  data.frame(x1 = x1, x2 = x2, x3 = x3, g = g)
}

analyze_block_60 <- function(d) {
  cnt <- sum(d$x1 > 1)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sdz <- sd(d$x1) / sd(d$x1)
  
  list(count_x1_gt_1 = cnt, mean_x3 = mean_x3, sdz = sdz)
}

analyze_block_62 <- function(d) {
  cnt <- sum(d$x1 > 1)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sdz <- sd(d$x1) / sd(d$x1)
  
  list(count_x1_gt_1 = cnt, mean_x3 = mean_x3, sdz = sdz)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_60 <- analyze_block_60(d)
res_62 <- analyze_block_62(d)

print(res_60)
print(res_62)
