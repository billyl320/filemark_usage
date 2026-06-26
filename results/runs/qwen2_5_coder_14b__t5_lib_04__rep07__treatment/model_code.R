# ---- library ----
library(dplyr)
library(tidyr)

# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rnorm(n, mean = 30, sd = 5)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
  g <- sample(letters[1:4], size = n, replace = TRUE)
  
  data.frame(x1, x2, y, g)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_2 <- function(d) {
  median_y <- median(d$y)
  IQR_y <- IQR(d$y)
  list(median_y = median_y, IQR_y = IQR_y)
}

analyze_block_3 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_4 <- function(d) {
  sum_g_a <- sum(d$g == "a")
  list(sum_g_a = sum_g_a)
}

analyze_block_5 <- function(d) {
  mean_x2_by_g <- d %>%
    group_by(g) %>%
    summarise(mean_x2 = mean(x2))
  list(mean_x2_by_g = mean_x2_by_g)
}

analyze_block_6 <- function(d) {
  sd_y_by_g <- d %>%
    group_by(g) %>%
    summarise(sd_y = sd(y))
  list(sd_y_by_g = sd_y_by_g)
}

analyze_block_7 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 7]
  list(z_x1 = z_x1)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 8]
  summary(m)
}

analyze_block_9 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 9]
  list(cnt = cnt)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d) # [block 10]
  summary(m)
}

# Additional blocks follow the same pattern as above, with necessary changes applied.

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)

# Additional results follow the same pattern as above.
