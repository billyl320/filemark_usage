# ---- make_data.R ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  d <- data.frame(x1, x2, y, g)
  return(d)
}

# ---- analyze_block_*.R ----

analyze_block_1 <- function(d) {
  # Block 1: Calculate the mean of x1
  mean_x1 <- mean(d$x1)
  return(mean_x1)
}

analyze_block_2 <- function(d) {
  # Block 2: Calculate the median of y
  median_y <- median(d$y)
  return(median_y)
}

analyze_block_3 <- function(d) {
  # Block 3: Calculate the standard deviation of x2
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

analyze_block_4 <- function(d) {
  # Block 4: Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  return(cor_xy)
}

analyze_block_5 <- function(d) {
  # Block 5: Calculate the proportion of observations where g is "A"
  prop_A <- sum(d$g == "A") / nrow(d)
  return(prop_A)
}

analyze_block_6 <- function(d) {
  # Block 6: Fit a linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_7 <- function(d) {
  # Block 7: Calculate the mean of y for group "A"
  mean_y_A <- mean(d$y[d$g == "A"])
  return(mean_y_A)
}

analyze_block_8 <- function(d) {
  # Block 8: Calculate the standard deviation of x1 for group "B"
  sd_x1_B <- sd(d$x1[d$g == "B"])
  return(sd_x1_B)
}

analyze_block_9 <- function(d) {
  # Block 9: Calculate the correlation between x2 and y for group "A"
  cor_xy_A <- cor(d$x2[d$g == "A"], d$y[d$g == "A"])
  return(cor_xy_A)
}

analyze_block_10 <- function(d) {
  # Block 10: Fit a linear model with y as response and x1, x2 as predictors for group "B"
  m_B <- lm(y ~ x1 + x2, data = d[d$g == "B", ])
  summary(m_B)
}

analyze_block_11 <- function(d) {
  # Block 11: Calculate the mean of y for each group
  mean_y_by_group <- tapply(d$y, d$g, mean)
  return(mean_y_by_group)
}

analyze_block_12 <- function(d) {
  # Block 12: Calculate the standard deviation of x1 for each group
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  return(sd_x1_by_group)
}

analyze_block_13 <- function(d) {
  # Block 13: Calculate the correlation between x2 and y for each group
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  return(cor_xy_by_group)
}

analyze_block_14 <- function(d) {
  # Block 14: Fit a linear model with y as response and x1, x2 as predictors for each group
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  return(m_by_group)
}

analyze_block_15 <- function(d) {
  # Block 15: Calculate the mean of y for each group and print it
  mean_y_by_group <- tapply(d$y, d$g, mean)
  cat("Mean of y by group:\n")
  print(mean_y_by_group)
}

analyze_block_16 <- function(d) {
  # Block 16: Calculate the standard deviation of x1 for each group and print it
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  cat("Standard deviation of x1 by group:\n")
  print(sd_x1_by_group)
}

analyze_block_17 <- function(d) {
  # Block 17: Calculate the correlation between x2 and y for each group and print it
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  cat("Correlation between x2 and y by group:\n")
  print(cor_xy_by_group)
}

analyze_block_18 <- function(d) {
  # Block 18: Fit a linear model with y as response and x1, x2 as predictors for each group and print the summary
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  cat("Linear model summaries by group:\n")
  lapply(m_by_group, summary)
}

analyze_block_19 <- function(d) {
  # Block 19: Calculate the mean of y for each group and return it as a named vector
  mean_y_by_group <- tapply(d$y, d$g, mean)
  names(mean_y_by_group) <- levels(d$g)
  return(mean_y_by_group)
}

analyze_block_20 <- function(d) {
  # Block 20: Calculate the standard deviation of x1 for each group and return it as a named vector
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  names(sd_x1_by_group) <- levels(d$g)
  return(sd_x1_by_group)
}

analyze_block_21 <- function(d) {
  # Block 21: Calculate the correlation between x2 and y for each group and return it as a named vector
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  names(cor_xy_by_group) <- levels(d$g)
  return(cor_xy_by_group)
}

analyze_block_22 <- function(d) {
  # Block 22: Fit a linear model with y as response and x1, x2 as predictors for each group and return the summaries
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  names(m_by_group) <- levels(d$g)
  return(lapply(m_by_group, summary))
}

analyze_block_23 <- function(d) {
  # Block 23: Calculate the mean of y for each group and print it with a custom message
  mean_y_by_group <- tapply(d$y, d$g, mean)
  cat("Custom message:\n")
  cat("Mean of y by group:\n")
  print(mean_y_by_group)
}

analyze_block_24 <- function(d) {
  # Block 24: Calculate the standard deviation of x1 for each group and print it with a custom message
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  cat("Custom message:\n")
  cat("Standard deviation of x1 by group:\n")
  print(sd_x1_by_group)
}

analyze_block_25 <- function(d) {
  # Block 25: Calculate the correlation between x2 and y for each group and print it with a custom message
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  cat("Custom message:\n")
  cat("Correlation between x2 and y by group:\n")
  print(cor_xy_by_group)
}

analyze_block_26 <- function(d) {
  # Block 26: Fit a linear model with y as response and x1, x2 as predictors for each group and print the summaries with a custom message
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  cat("Custom message:\n")
  cat("Linear model summaries by group:\n")
  lapply(m_by_group, summary)
}

analyze_block_27 <- function(d) {
  # Block 27: Calculate the mean of y for each group and return it as a named vector with a custom name
  mean_y_by_group <- tapply(d$y, d$g, mean)
  names(mean_y_by_group) <- paste("Mean_y_", levels(d$g), sep = "")
  return(mean_y_by_group)
}

analyze_block_28 <- function(d) {
  # Block 28: Calculate the standard deviation of x1 for each group and return it as a named vector with a custom name
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  names(sd_x1_by_group) <- paste("SD_x1_", levels(d$g), sep = "")
  return(sd_x1_by_group)
}

analyze_block_29 <- function(d) {
  # Block 29: Calculate the correlation between x2 and y for each group and return it as a named vector with a custom name
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  names(cor_xy_by_group) <- paste("Cor_xy_", levels(d$g), sep = "")
  return(cor_xy_by_group)
}

analyze_block_30 <- function(d) {
  # Block 30: Fit a linear model with y as response and x1, x2 as predictors for each group and return the summaries with custom names
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  names(m_by_group) <- paste("Model_", levels(d$g), sep = "")
  return(lapply(m_by_group, summary))
}

# ---- seed.R ----

set.seed(42)

# ---- seed_set.R ----

seed_value <- 42
set.seed(seed_value)

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
  # Block 1: Calculate the mean of x1
  mean_x1 <- mean(d$x1)
  return(mean_x1)
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
  # Block 2: Calculate the median of y
  median_y <- median(d$y)
  return(median_y)
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
  # Block 3: Calculate the standard deviation of x2
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
  # Block 4: Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  return(cor_xy)
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
  # Block 5: Calculate the proportion of observations where g is "A"
  prop_A <- sum(d$g == "A") / nrow(d)
  return(prop_A)
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
  # Block 6: Fit a linear model with y as response and x1, x2 as predictors
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
  # Block 7: Calculate the mean of y for group "A"
  mean_y_A <- mean(d$y[d$g == "A"])
  return(mean_y_A)
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
  # Block 8: Calculate the standard deviation of x1 for group "B"
  sd_x1_B <- sd(d$x1[d$g == "B"])
  return(sd_x1_B)
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
  # Block 9: Calculate the correlation between x2 and y for group "A"
  cor_xy_A <- cor(d$x2[d$g == "A"], d$y[d$g == "A"])
  return(cor_xy_A)
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
  # Block 10: Fit a linear model with y as response and x1, x2 as predictors for group "B"
  m_B <- lm(y ~ x1 + x2, data = d[d$g == "B", ])
  summary(m_B)
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
  # Block 11: Calculate the mean of y for each group
  mean_y_by_group <- tapply(d$y, d$g, mean)
  return(mean_y_by_group)
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
  # Block 12: Calculate the standard deviation of x1 for each group
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  return(sd_x1_by_group)
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
  # Block 13: Calculate the correlation between x2 and y for each group
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  return(cor_xy_by_group)
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
  # Block 14: Fit a linear model with y as response and x1, x2 as predictors for each group
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  return(m_by_group)
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
  # Block 15: Calculate the mean of y for each group and print it
  mean_y_by_group <- tapply(d$y, d$g, mean)
  cat("Mean of y by group:\n")
  print(mean_y_by_group)
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
  # Block 16: Calculate the standard deviation of x1 for each group and print it
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  cat("Standard deviation of x1 by group:\n")
  print(sd_x1_by_group)
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
  # Block 17: Calculate the correlation between x2 and y for each group and print it
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  cat("Correlation between x2 and y by group:\n")
  print(cor_xy_by_group)
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
  # Block 18: Fit a linear model with y as response and x1, x2 as predictors for each group and print the summary
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  cat("Linear model summaries by group:\n")
  lapply(m_by_group, summary)
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
  # Block 19: Calculate the mean of y for each group and return it as a named vector
  mean_y_by_group <- tapply(d$y, d$g, mean)
  names(mean_y_by_group) <- levels(d$g)
  return(mean_y_by_group)
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
  # Block 20: Calculate the standard deviation of x1 for each group and return it as a named vector
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  names(sd_x1_by_group) <- levels(d$g)
  return(sd_x1_by_group)
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
  # Block 21: Calculate the correlation between x2 and y for each group and return it as a named vector
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  names(cor_xy_by_group) <- levels(d$g)
  return(cor_xy_by_group)
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
  # Block 22: Fit a linear model with y as response and x1, x2 as predictors for each group and return the summaries
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  names(m_by_group) <- levels(d$g)
  return(lapply(m_by_group, summary))
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
  # Block 23: Calculate the mean of y for each group and print it with a custom message
  mean_y_by_group <- tapply(d$y, d$g, mean)
  cat("Custom message:\n")
  cat("Mean of y by group:\n")
  print(mean_y_by_group)
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
  # Block 24: Calculate the standard deviation of x1 for each group and print it with a custom message
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  cat("Custom message:\n")
  cat("Standard deviation of x1 by group:\n")
  print(sd_x1_by_group)
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
  # Block 25: Calculate the correlation between x2 and y for each group and print it with a custom message
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  cat("Custom message:\n")
  cat("Correlation between x2 and y by group:\n")
  print(cor_xy_by_group)
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
  # Block 26: Fit a linear model with y as response and x1, x2 as predictors for each group and print the summaries with custom messages
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  cat("Custom message:\n")
  cat("Linear model summaries by group:\n")
  lapply(m_by_group, summary)
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
  # Block 27: Calculate the mean of y for each group and return it as a named vector with custom names
  mean_y_by_group <- tapply(d$y, d$g, mean)
  names(mean_y_by_group) <- paste("Mean_", levels(d$g), sep = "")
  return(mean_y_by_group)
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
  # Block 28: Calculate the standard deviation of x1 for each group and return it as a named vector with custom names
  sd_x1_by_group <- tapply(d$x1, d$g, sd)
  names(sd_x1_by_group) <- paste("SD_", levels(d$g), sep = "")
  return(sd_x1_by_group)
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
  # Block 29: Calculate the correlation between x2 and y for each group and return it as a named vector with custom names
  cor_xy_by_group <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  names(cor_xy_by_group) <- paste("Cor_", levels(d$g), sep = "")
  return(cor_xy_by_group)
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
  # Block 30: Fit a linear model with y as response and x1, x2 as predictors for each group and return the summaries with custom names
  m_by_group <- tapply(1:nrow(d), d$g, function(i) lm(y ~ x1 + x2, data = d[i, ]))
  names(m_by_group) <- paste("Model_", levels(d$g), sep = "")
  return(lapply(m_by_group, summary))
}
