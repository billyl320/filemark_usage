# ---- data generation ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  g <- sample(letters[1:3], size = n, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 + rnorm(n, mean = 0, sd = 5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), median_x1 = median(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), var_x1 = var(d$x1))
}

analyze_block_3 <- function(d) {
  list(min_x1 = min(d$x1), max_x1 = max(d$x1))
}

analyze_block_4 <- function(d) {
  list(range_x2 = range(d$x2))
}

analyze_block_5 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_6 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_7 <- function(d) {
  list(sum_x2 = sum(d$x2))
}

analyze_block_8 <- function(d) {
  list(prod_x1 = prod(d$x1))
}

analyze_block_9 <- function(d) {
  list(quantile_x1 = quantile(d$x1, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_10 <- function(d) {
  list(table_g = table(d$g))
}

analyze_block_11 <- function(d) {
  list(sum_x1_by_g = tapply(d$x1, d$g, sum))
}

analyze_block_12 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_13 <- function(d) {
  list(sd_y_by_g = tapply(d$y, d$g, sd))
}

analyze_block_14 <- function(d) {
  list(min_x2_by_g = tapply(d$x2, d$g, min))
}

analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 15]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_16 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x1)
  sigma <- sd(d$x1)
  z_scores <- (d$x1 - mu) / sigma
  list(z_scores = z_scores)
}

analyze_block_18 <- function(d) {
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_19 <- function(d) {
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 22]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 23]
  list(mean_y_by_g = gm)
}

analyze_block_24 <- function(d) {
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 25]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 27]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 28]
  list(mean_y_by_g = gm)
}

analyze_block_29 <- function(d) {
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 30]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 32]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 33]
  list(mean_y_by_g = gm)
}

analyze_block_34 <- function(d) {
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 37]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 38]
  list(mean_y_by_g = gm)
}

analyze_block_39 <- function(d) {
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 40]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 42]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 43]
  list(mean_y_by_g = gm)
}

analyze_block_44 <- function(d) {
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 45]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 47]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 48]
  list(mean_y_by_g = gm)
}

analyze_block_49 <- function(d) {
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 50]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_52 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 52]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_53 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 53]
  list(mean_y_by_g = gm)
}

# ---- driver code ----

set.seed(42)

d <- make_data()

res <- lapply(seq_len(53), \(i) do.call(paste0("analyze_block_", i), list(d)))

names(res) <- paste0("block_", seq_len(53))

print(res)
