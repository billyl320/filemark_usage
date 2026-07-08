# ---- make_data ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  
  data.frame(x1, x2, g, y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  mu_x2 <- mean(d$x2)
  mu_y <- mean(d$y)
  list(mu_x1 = mu_x1, mu_x2 = mu_x2, mu_y = mu_y)
}

analyze_block_2 <- function(d) {
  sd_x1 <- sd(d$x1)
  sd_x2 <- sd(d$x2)
  sd_y <- sd(d$y)
  list(sd_x1 = sd_x1, sd_x2 = sd_x2, sd_y = sd_y)
}

analyze_block_3 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  cor_x1x2 <- cor(d$x1, d$x2)
  list(cor_xy = cor_xy, cor_x1x2 = cor_x1x2)
}

analyze_block_4 <- function(d) {
  summary_stats <- summary(d)
  list(summary_stats = summary_stats)
}

analyze_block_5 <- function(d) {
  mu_gA <- mean(d$y[d$g == "A"])
  mu_gB <- mean(d$y[d$g == "B"])
  list(mu_gA = mu_gA, mu_gB = mu_gB)
}

analyze_block_6 <- function(d) {
  sd_gA <- sd(d$y[d$g == "A"])
  sd_gB <- sd(d$y[d$g == "B"])
  list(sd_gA = sd_gA, sd_gB = sd_gB)
}

analyze_block_7 <- function(d) {
  cor_x1ygA <- cor(d$x1[d$g == "A"], d$y[d$g == "A"])
  cor_x1ygB <- cor(d$x1[d$g == "B"], d$y[d$g == "B"])
  list(cor_x1ygA = cor_x1ygA, cor_x1ygB = cor_x1ygB)
}

analyze_block_8 <- function(d) {
  lm_gA <- lm(y ~ x1 + x2, data = subset(d, g == "A"))
  lm_gB <- lm(y ~ x1 + x2, data = subset(d, g == "B"))
  list(lm_gA = summary(lm_gA), lm_gB = summary(lm_gB))
}

analyze_block_9 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3, range_x3 = range_x3)
}

analyze_block_10 <- function(d) {
  lm_full <- lm(y ~ x1 + x2, data = d)
  summary(lm_full)
}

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

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
