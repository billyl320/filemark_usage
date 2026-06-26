# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  y[sample(1:n, 10)] <- NA
  data.frame(x1, x2, x3, x4, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x2)
}

analyze_block_4 <- function(d) {
  table(d$x4)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y, use = "complete.obs")
}

analyze_block_6 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_7 <- function(d) {
  sum(is.na(d$y))
}

analyze_block_8 <- function(d) {
  hist(d$x1)
}

analyze_block_9 <- function(d) {
  boxplot(d$y ~ d$x4)
}

analyze_block_10 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_11 <- function(d) {
  d$x1_sq <- d$x1^2
  lm(y ~ x1 + x1_sq, data = d)
}

analyze_block_12 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  lm(y ~ x1 + x2 + x1_x2, data = d)
}

analyze_block_13 <- function(d) {
  library(dplyr)
  d %>%
    group_by(x4) %>%
    summarize(mean_x1 = mean(x1))
}

analyze_block_14 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) +
    geom_point() +
    geom_smooth(method = "lm")
}

analyze_block_15 <- function(d) {
  library(MASS)
  m <- rlm(y ~ x1, data = d)
  summary(m)
}

analyze_block_16 <- function(d) {
  d$x1_centered <- d$x1 - mean(d$x1)
  sd(d$x1_centered)
}

analyze_block_17 <- function(d) {
  library(car)
  vif(lm(y ~ x1 + x2, data = d))
}

analyze_block_18 <- function(d) {
  library(lmtest)
  dwtest(lm(y ~ x1, data = d))
}

analyze_block_19 <- function(d) {
  library(sandwich)
  coeftest(lm(y ~ x1, data = d), vcov = vcovHC)
}

analyze_block_20 <- function(d) {
  library(boot)
  boot.ci(lm(y ~ x1, data = d), type = "bca")
}

analyze_block_21 <- function(d) {
  library(caret)
  train_control <- trainControl(method = "cv", number = 10)
  model <- train(y ~ x1, data = d, trControl = train_control)
  model$results
}

analyze_block_22 <- function(d) {
  library(randomForest)
  model <- randomForest(y ~ x1, data = d, na.action = na.omit)
  print(model)
}

analyze_block_23 <- function(d) {
  library(e1071)
  svm_model <- svm(y ~ x1, data = d, na.action = na.omit)
  print(svm_model)
}

analyze_block_24 <- function(d) {
  library(gbm)
  gbm_model <- gbm(y ~ x1, data = d, n.trees = 100, shrinkage = 0.1)
  print(gbm_model)
}

analyze_block_25 <- function(d) {
  library(xgboost)
  model <- xgboost(data = as.matrix(d[, "x1"]), label = d$y, nrounds = 100)
  print(model)
}

analyze_block_26 <- function(d) {
  library(neuralnet)
  nn <- neuralnet(y ~ x1, data = d, hidden = 3)
  plot(nn)
}

analyze_block_27 <- function(d) {
  library(pls)
  pls_model <- plsr(y ~ x1, data = d, scale = TRUE)
  summary(pls_model)
}

analyze_block_28 <- function(d) {
  library(ridge)
  ridge_model <- linearRidge(y ~ x1, data = d)
  print(ridge_model)
}

analyze_block_29 <- function(d) {
  library(lassopack)
  lasso_model <- lasso(y ~ x1, data = d)
  print(lasso_model)
}

analyze_block_30 <- function(d) {
  library(glmnet)
  x <- as.matrix(d$x1)
  y <- d$y
  cv_model <- cv.glmnet(x, y, alpha = 1)
  print(cv_model)
}

analyze_block_31 <- function(d) {
  library(caret)
  preProcValues <- preProcess(d[, c("x1", "x2")], method = c("center", "scale"))
  d_processed <- predict(preProcValues, d[, c("x1", "x2")])
  head(d_processed)
}

analyze_block_32 <- function(d) {
  library(recipes)
  recipe <- recipe(y ~ x1 + x2, data = d) %>%
    step_center(all_predictors()) %>%
    step_scale(all_predictors())
  prep_data <- prep(recipe)
  baked_data <- bake(prep_data, new_data = d)
  head(baked_data)
}

analyze_block_33 <- function(d) {
  library(data.table)
  dt <- as.data.table(d)
  dt[, .(mean_x1 = mean(x1)), by = x4]
}

analyze_block_34 <- function(d) {
  library(dplyr)
  d %>%
    group_by(x4) %>%
    summarize(sd_x1 = sd(x1))
}

analyze_block_35 <- function(d) {
  library(tidyr)
  d %>%
    pivot_longer(cols = c(x1, x2), names_to = "variable", values_to = "value")
}

analyze_block_36 <- function(d) {
  library(stringr)
  d$x4 <- str_to_upper(d$x4)
  table(d$x4)
}

analyze_block_37 <- function(d) {
  library(lubridate)
  d$date <- Sys.Date() + d$x1
  head(d)
}

analyze_block_38 <- function(d) {
  library(purrr)
  map(1:5, ~ rnorm(10))
}

analyze_block_39 <- function(d) {
  library(rvest)
  url <- "https://en.wikipedia.org/wiki/List_of_countries_by_GDP_(nominal)"
  webpage <- read_html(url)
  table_data <- html_table(html_nodes(webpage, "table.wikitable")[1])
  head(table_data)
}

analyze_block_40 <- function(d) {
  library(httr)
  response <- GET("https://api.github.com/users/hadley/repos")
  content <- jsonlite::fromJSON(content(response, "text"))
  head(content)
}

analyze_block_41 <- function(d) {
  library(jsonlite)
  json_data <- '[{"name": "Alice", "age": 30}, {"name": "Bob", "age": 25}]'
  data <- fromJSON(json_data)
  print(data)
}

analyze_block_42 <- function(d) {
  library(readxl)
  # Replace "your_excel_file.xlsx" with the actual file path
  excel_data <- read_excel("your_excel_file.xlsx")
  head(excel_data)
}

analyze_block_43 <- function(d) {
  library(readr)
  # Replace "your_csv_file.csv" with the actual file path
  csv_data <- read_csv("your_csv_file.csv")
  head(csv_data)
}

analyze_block_44 <- function(d) {
  library(DBI)
  library(RSQLite)
  con <- dbConnect(RSQLite::SQLite(), "my_database.sqlite")
  dbWriteTable(con, "my_table", d, overwrite = TRUE)
  dbListTables(con)
  dbDisconnect(con)
}

analyze_block_45 <- function(d) {
  library(sqldf)
  sqldf("SELECT * FROM d WHERE x1 > 0")
}

analyze_block_46 <- function(d) {
  library(data.table)
  dt <- as.data.table(d)
  dt[x1 > 0, .(mean_y = mean(y))]
}

analyze_block_47 <- function(d) {
  library(dplyr)
  d %>%
    filter(x1 > 0) %>%
    summarize(mean_y = mean(y))
}

analyze_block_48 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y, color = x4)) +
    geom_point() +
    facet_wrap(~x4)
}

analyze_block_49 <- function(d) {
  library(plotly)
  plot_ly(d, x = ~x1, y = ~y, color = ~x4, type = "scatter")
}

analyze_block_50 <- function(d) {
  # Count the number of values in x1 that are greater than 0
  sum(d$x1 > 0)
}

# ---- main ----
d <- make_data()

# Print the results of each analysis block
print("Block 1:")
print(analyze_block_1(d))

print("Block 2:")
print(analyze_block_2(d))

print("Block 3:")
print(analyze_block_3(d))

print("Block 4:")
print(analyze_block_4(d))

print("Block 5:")
print(analyze_block_5(d))

print("Block 6:")
print(analyze_block_6(d))

print("Block 7:")
print(analyze_block_7(d))

print("Block 8:")
analyze_block_8(d) # This is a plot, so it won't print

print("Block 9:")
analyze_block_9(d) # This is a plot, so it won't print

print("Block 10:")
print(analyze_block_10(d))

print("Block 11:")
print(analyze_block_11(d))

print("Block 12:")
print(analyze_block_12(d))

print("Block 13:")
print(analyze_block_13(d))

print("Block 14:")
analyze_block_14(d) # This is a plot, so it won't print

print("Block 15:")
print(analyze_block_15(d))

print("Block 16:")
print(analyze_block_16(d))

print("Block 17:")
print(analyze_block_17(d))

print("Block 18:")
print(analyze_block_18(d))

print("Block 19:")
print(analyze_block_19(d))

print("Block 20:")
print(analyze_block_20(d))

print("Block 21:")
print(analyze_block_21(d))

print("Block 22:")
print(analyze_block_22(d))

print("Block 23:")
print(analyze_block_23(d))

print("Block 24:")
print(analyze_block_24(d))

print("Block 25:")
print(analyze_block_25(d))

print("Block 26:")
analyze_block_26(d) # This is a plot, so it won't print

print("Block 27:")
print(analyze_block_27(d))

print("Block 28:")
print(analyze_block_28(d))

print("Block 29:")
print(analyze_block_29(d))

print("Block 30:")
print(analyze_block_30(d))

print("Block 31:")
print(analyze_block_31(d))

print("Block 32:")
print(analyze_block_32(d))

print("Block 33:")
print(analyze_block_33(d))

print("Block 34:")
print(analyze_block_34(d))

print("Block 35:")
print(analyze_block_35(d))

print("Block 36:")
print(analyze_block_36(d))

print("Block 37:")
print(analyze_block_37(d))

print("Block 38:")
print(analyze_block_38(d))

print("Block 39:")
analyze_block_39(d) # This is a plot, so it won't print

print("Block 40:")
print(analyze_block_40(d))

print("Block 41:")
print(analyze_block_41(d))

print("Block 42:")
# Replace "your_excel_file.xlsx" with the actual file path
# print(analyze_block_42(d))

print("Block 43:")
# Replace "your_csv_file.csv" with the actual file path
# print(analyze_block_43(d))

print("Block 44:")
analyze_block_44(d)

print("Block 45:")
print(analyze_block_45(d))

print("Block 46:")
print(analyze_block_46(d))

print("Block 47:")
print(analyze_block_47(d))

print("Block 48:")
analyze_block_48(d)

print("Block 49:")
analyze_block_49(d)

print("Block 50:")
print(analyze_block_50(d))
