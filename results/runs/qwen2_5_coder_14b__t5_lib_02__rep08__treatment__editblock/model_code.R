# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- 1000
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- runif(n, min = 0, max = 100)
  g <- sample(c("A", "B", "C"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  # Calculate the median of x2
  list(median_x2 = median(d$x2))
}

analyze_block_3 <- function(d) {
  # Calculate the standard deviation of y
  list(sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  # Calculate the correlation between x1 and y
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_5 <- function(d) {
  # Calculate the proportion of g == "A"
  list(prop_A = mean(d$g == "A"))
}

analyze_block_6 <- function(d) {
  # Calculate the sum of x2 for each group
  list(sum_x2_by_g = tapply(d$x2, d$g, sum))
}

analyze_block_7 <- function(d) {
  # Calculate the mean of y for each group
  list(mean_y_by_g = tapply(d$y, d$g, mean))
}

analyze_block_8 <- function(d) {
  # Calculate the standard deviation of x1 for each group
  list(sd_x1_by_g = tapply(d$x1, d$g, sd))
}

analyze_block_9 <- function(d) {
  # Calculate the correlation between x1 and x2
  list(cor_x1x2 = cor(d$x1, d$x2))
}

analyze_block_10 <- function(d) {
  # Calculate the mean of y for g == "A"
  list(mean_y_A = mean(d$y[d$g == "A"]))
}

analyze_block_11 <- function(d) {
  # Calculate the median of x1 for g == "B"
  list(median_x1_B = median(d$x1[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  # Calculate the standard deviation of y for g == "C"
  list(sd_y_C = sd(d$y[d$g == "C"]))
}

analyze_block_13 <- function(d) {
  # Calculate the correlation between x1 and y for g == "A"
  list(cor_xy_A = cor(d$x1[d$g == "A"], d$y[d$g == "A"]))
}

analyze_block_14 <- function(d) {
  # Calculate the proportion of g == "B" among those with x1 > 50
  list(prop_B_x1_gt_50 = mean(d$g[d$x1 > 50] == "B"))
}

analyze_block_15 <- function(d) {
  # Calculate the sum of x2 for each group where y > 50
  list(sum_x2_by_g_y_gt_50 = tapply(d$x2[d$y > 50], d$g[d$y > 50], sum))
}

analyze_block_16 <- function(d) {
  # Calculate the mean of y for each group where x1 > 50
  list(mean_y_by_g_x1_gt_50 = tapply(d$y[d$x1 > 50], d$g[d$x1 > 50], mean))
}

analyze_block_17 <- function(d) {
  # Calculate the standard deviation of x1 for each group where y > 50
  list(sd_x1_by_g_y_gt_50 = tapply(d$x1[d$y > 50], d$g[d$y > 50], sd))
}

analyze_block_18 <- function(d) {
  # Calculate the correlation between x1 and y for each group where x1 > 50
  list(cor_xy_by_g_x1_gt_50 = tapply(cbind(d$x1, d$y), d$g, function(x) cor(x[,1], x[,2])))
}

analyze_block_19 <- function(d) {
  # Calculate the proportion of g == "A" among those with y > 50
  list(prop_A_y_gt_50 = mean(d$g[d$y > 50] == "A"))
}

analyze_block_20 <- function(d) {
  # Fit a linear model of y ~ x1 + x2 and return the coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_21 <- function(d) {
  # Calculate the mean of x3 (with na.rm = TRUE)
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_22 <- function(d) {
  # Calculate the median of x3 (with na.rm = TRUE)
  list(median_x3 = median(d$x3, na.rm = TRUE))
}

analyze_block_23 <- function(d) {
  # Calculate the standard deviation of x3 (with na.rm = TRUE)
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_24 <- function(d) {
  # Calculate the mean of y for each group where x1 > 1
  list(mean_y_by_g_x1_gt_1 = tapply(d$y[d$x1 > 1], d$g[d$x1 > 1], mean))
}

analyze_block_25 <- function(d) {
  # Fit a linear model of y ~ x1 + x2 and return the summary
  m <- lm(y ~ x1 + x2, data = d)
  list(summary = summary(m))
}

analyze_block_26 <- function(d) {
  # Calculate the mean of x3 (with na.rm = TRUE)
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_27 <- function(d) {
  # Calculate the median of x3 (with na.rm = TRUE)
  list(median_x3 = median(d$x3, na.rm = TRUE))
}

analyze_block_28 <- function(d) {
  # Calculate the standard deviation of x3 (with na.rm = TRUE)
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_29 <- function(d) {
  # Calculate the mean of y for each group where x1 > 1
  list(mean_y_by_g_x1_gt_1 = tapply(d$y[d$x1 > 1], d$g[d$x1 > 1], mean))
}

analyze_block_30 <- function(d) {
  # Fit a linear model of y ~ x1 + x2 and return the coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

analyze_block_31 <- function(d) {
  # Calculate the mean of x3 (with na.rm = TRUE)
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  # Calculate the median of x3 (with na.rm = TRUE)
  list(median_x3 = median(d$x3, na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  # Calculate the standard deviation of x3 (with na.rm = TRUE)
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_34 <- function(d) {
  # Calculate the mean of y for each group where x1 > 1
  list(mean_y_by_g_x1_gt_1 = tapply(d$y[d$x1 > 1], d$g[d$x1 > 1], mean))
}

analyze_block_35 <- function(d) {
  # Fit a linear model of y ~ x1 + x2 and return the summary
  m <- lm(y ~ x1 + x2, data = d)
  list(summary = summary(m))
}

analyze_block_36 <- function(d) {
  # Calculate the mean of x3 (with na.rm = TRUE)
  list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  # Calculate the median of x3 (with na.rm = TRUE)
  list(median_x3 = median(d$x3, na.rm = TRUE))
}

analyze_block_38 <- function(d) {
  # Calculate the standard deviation of x3 (with na.rm = TRUE)
  list(sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_39 <- function(d) {
  # Calculate the mean of y for each group where x1 > 1
  list(mean_y_by_g_x1_gt_1 = tapply(d$y[d$x1 > 1], d$g[d$x1 > 1], mean))
}

analyze_block_40 <- function(d) {
  # Fit a linear model of y ~ x1 + x2 and return the coefficients
  m <- lm(y ~ x1 + x2, data = d)
  list(coefficients = coef(m))
}

# ---- driver code ----

d <- make_data()

res <- lapply(1:40, function(i) {
  do.call(get(paste0("analyze_block_", i)), list(d))
})

names(res) <- paste0("block_", seq_along(res))

print(res)
