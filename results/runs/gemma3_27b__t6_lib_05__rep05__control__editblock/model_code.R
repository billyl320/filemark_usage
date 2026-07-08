# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_6 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_7 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_13 <- function(d) {
  hist(d$y)
}

analyze_block_14 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_15 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_16 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_17 <- function(d) {
  boxplot(d$y ~ d$x1)
}

analyze_block_18 <- function(d) {
  boxplot(d$y ~ d$x2)
}

analyze_block_19 <- function(d) {
  boxplot(d$y ~ d$x3, na.rm = TRUE)
}

analyze_block_20 <- function(d) {
  pairs(d)
}

analyze_block_21 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point()
}

analyze_block_22 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y)) + geom_point()
}

analyze_block_23 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y)) + geom_point(na.rm = TRUE)
}

analyze_block_24 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_smooth(method = "lm")
}

analyze_block_25 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y)) + geom_smooth(method = "lm")
}

analyze_block_26 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y)) + geom_smooth(method = "lm", na.rm = TRUE)
}

analyze_block_27 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 0) %>% summarize(mean(y))
}

analyze_block_28 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0) %>% summarize(mean(y))
}

analyze_block_29 <- function(d) {
  library(dplyr)
  d %>% filter(x3 > 0, !is.na(x3)) %>% summarize(mean(y))
}

analyze_block_30 <- function(d) {
  library(dplyr)
  d %>% group_by(x1) %>% summarize(mean(y))
}

analyze_block_31 <- function(d) {
  library(dplyr)
  d %>% group_by(x2) %>% summarize(mean(y))
}

analyze_block_32 <- function(d) {
  library(dplyr)
  d %>% group_by(x3) %>% summarize(mean(y, na.rm = TRUE))
}

analyze_block_33 <- function(d) {
  library(tidyr)
  d %>% pivot_longer(cols = c(x1, x2, x3), names_to = "x", values_to = "value")
}

analyze_block_34 <- function(d) {
  library(tidyr)
  d %>% pivot_longer(cols = c(x1, x2, x3), names_to = "x", values_to = "value") %>%
    ggplot(aes(x = x, y = value)) + geom_boxplot()
}

analyze_block_35 <- function(d) {
  library(tidyr)
  d %>% mutate(x1_squared = x1^2)
}

analyze_block_36 <- function(d) {
  library(tidyr)
  d %>% mutate(x2_squared = x2^2)
}

analyze_block_37 <- function(d) {
  library(tidyr)
  d %>% mutate(x3_squared = x3^2)
}

analyze_block_38 <- function(d) {
  library(tidyr)
  d %>% mutate(x1_x2 = x1 * x2)
}

analyze_block_39 <- function(d) {
  library(tidyr)
  d %>% mutate(x1_x3 = x1 * x3)
}

analyze_block_40 <- function(d) {
  library(tidyr)
  d %>% mutate(x2_x3 = x2 * x3)
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1^2, data = d, na.action = na.omit))
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x2^2, data = d, na.action = na.omit))
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x3^2, data = d, na.action = na.omit))
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1_x2, data = d, na.action = na.omit))
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x1_x3, data = d, na.action = na.omit))
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x2_x3, data = d, na.action = na.omit))
}

analyze_block_47 <- function(d) {
  library(caret)
  train_index <- createDataPartition(d$y, p = 0.8, list = FALSE)
  train_data <- d[train_index, ]
  test_data <- d[-train_index, ]
  model <- lm(y ~ x1 + x2 + x3, data = train_data, na.action = na.omit)
  predictions <- predict(model, newdata = test_data)
  mean((predictions - test_data$y)^2)
}

analyze_block_48 <- function(d) {
  library(caret)
  train_index <- createDataPartition(d$y, p = 0.8, list = FALSE)
  train_data <- d[train_index, ]
  test_data <- d[-train_index, ]
  model <- lm(y ~ x1 + x2 + x3 + x1^2, data = train_data, na.action = na.omit)
  predictions <- predict(model, newdata = test_data)
  mean((predictions - test_data$y)^2)
}

analyze_block_49 <- function(d) {
  library(caret)
  train_index <- createDataPartition(d$y, p = 0.8, list = FALSE)
  train_data <- d[train_index, ]
  test_data <- d[-train_index, ]
  model <- lm(y ~ x1 + x2 + x3 + x2^2, data = train_data, na.action = na.omit)
  predictions <- predict(model, newdata = test_data)
  mean((predictions - test_data$y)^2)
}

analyze_block_50 <- function(d) {
  library(caret)
  train_index <- createDataPartition(d$y, p = 0.8, list = FALSE)
  train_data <- d[train_index, ]
  test_data <- d[-train_index, ]
  model <- lm(y ~ x1 + x2 + x3 + x3^2, data = train_data, na.action = na.omit)
  predictions <- predict(model, newdata = test_data)
  mean((predictions - test_data$y)^2)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Modified analyze_block_50 to meet the requirements
analyze_block_50_modified <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Count the number of observations where x1_std > 1
  sum(d$x1_std > 1)
}

# Run the modified analyze_block_50
result <- analyze_block_50_modified(d)
print(result)

# Run all analyze functions
# for (i in 1:50) {
#   if (exists("analyze_block_50_modified") && i == 50) {
#     result <- analyze_block_50_modified(d)
#     print(paste("Block", i, "Result:", result))
#   } else if (exists(paste0("analyze_block_", i))) {
#     result <- get(paste0("analyze_block_", i))(d)
#     print(paste("Block", i, "Result:", result))
#   }
# }
