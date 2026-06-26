# ---- data generation ----
make_data <- function() {
  set.seed(42)
  
  # Generate x1 from a normal distribution
  x1 <- rnorm(100, mean = 50, sd = 10)
  
  # Generate x2 as a categorical variable with levels A, B, C
  x2 <- sample(c("A", "B", "C"), size = 100, replace = TRUE)
  
  # Generate y based on x1 and x2 with some noise
  y <- 2 * x1 + ifelse(x2 == "A", 5, ifelse(x2 == "B", -3, 0)) + rnorm(100, sd = 5)
  
  # Introduce missing values in x3
  x3 <- rnorm(100)
  x3[sample(1:100, 10)] <- NA
  
  data.frame(x1 = x1, x2 = x2, y = y, x3 = x3)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Calculate mean of x1
  mu_x1 <- mean(d$x1)
  
  list(mu_x1 = mu_x1)
}

analyze_block_2 <- function(d) {
  # Calculate median of y
  med_y <- median(d$y)
  
  list(med_y = med_y)
}

analyze_block_3 <- function(d) {
  # Calculate standard deviation of x2 (treated as numeric for simplicity)
  sd_x2 <- sd(as.numeric(d$x2))
  
  list(sd_x2 = sd_x2)
}

analyze_block_4 <- function(d) {
  # Calculate correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  
  list(cor_xy = cor_xy)
}

analyze_block_5 <- function(d) {
  # Calculate mean of x3 with handling NA values
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  list(mu_x3 = mu_x3)
}

analyze_block_6 <- function(d) {
  # Calculate sum of y for each level of x2
  sum_y_by_x2 <- tapply(d$y, d$x2, sum)
  
  list(sum_y_by_x2 = sum_y_by_x2)
}

analyze_block_7 <- function(d) {
  # Calculate variance of x1
  var_x1 <- var(d$x1)
  
  list(var_x1 = var_x1)
}

analyze_block_8 <- function(d) {
  # Calculate range of y
  range_y <- range(d$y)
  
  list(range_y = range_y)
}

analyze_block_9 <- function(d) {
  # Calculate quantile of x3 at 0.25, 0.5, and 0.75 with handling NA values
  quant_x3 <- quantile(d$x3, probs = c(0.25, 0.5, 0.75), na.rm = TRUE)
  
  list(quant_x3 = quant_x3)
}

analyze_block_10 <- function(d) {
  # Calculate mean of x1 for each level of x2
  mu_x1_by_x2 <- tapply(d$x1, d$x2, mean)
  
  list(mu_x1_by_x2 = mu_x1_by_x2)
}

# Additional blocks would follow the same pattern

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# Continue for all blocks up to 55
