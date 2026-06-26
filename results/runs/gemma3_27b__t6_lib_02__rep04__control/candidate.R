# Analysis library: clinical trial summary
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    x3 <- rnorm(n)
    x4 <- sample(c("A", "B", "C"), n, replace = TRUE)
    y <- 2 * x1 + 0.5 * x2 + rnorm(n)
    y[sample(1:n, 10)] <- NA
    data.frame(x1, x2, x3, x4, y)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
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
    d %>% group_by(x4) %>% summarize(mean_x1 = mean(x1))
}

analyze_block_14 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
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
    model <- xgboost(data = as.matrix(d[, "x1"]), label = d$y, 
        nrounds = 100)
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
    preProcValues <- preProcess(d[, c("x1", "x2")], method = c("center", 
        "scale"))
    d_processed <- predict(preProcValues, d[, c("x1", "x2")])
    head(d_processed)
}

analyze_block_32 <- function(d) {
    library(recipes)
    recipe <- recipe(y ~ x1 + x2, data = d) %>% step_center(all_predictors()) %>% 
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
    d %>% group_by(x4) %>% summarize(sd_x1 = sd(x1))
}

analyze_block_35 <- function(d) {
    library(tidyr)
    d %>% pivot_longer(cols = c(x1, x2), names_to = "variable", 
        values_to = "value")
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
    map(1:5, ~rnorm(10))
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
    json_data <- "[{\"name\": \"Alice\", \"age\": 30}, {\"name\": \"Bob\", \"age\": 25}]"
    data <- fromJSON(json_data)
    print(data)
}

analyze_block_42 <- function(d) {
    library(readxl)
    excel_data <- read_excel("your_excel_file.xlsx")
    head(excel_data)
}

analyze_block_43 <- function(d) {
    library(readr)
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
    d %>% filter(x1 > 0) %>% summarize(mean_y = mean(y))
}

analyze_block_48 <- function(d) {
    library(ggplot2)
    ggplot(d, aes(x = x1, y = y, color = x4)) + geom_point() + 
        facet_wrap(~x4)
}

analyze_block_49 <- function(d) {
    library(plotly)
    plot_ly(d, x = ~x1, y = ~y, color = ~x4, type = "scatter")
}

analyze_block_50 <- function(d) {
    sum(d$x1 > 0)
}

analyze_block_51 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 51]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_52 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 52]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_53 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 53]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_54 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 54]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_55 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 55]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_56 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 56]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_57 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 57]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_58 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 58]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_59 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 59]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_60 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 60]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_61 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 61]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_62 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 62]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_63 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 63]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_64 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 64]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_65 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 65]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_66 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 66]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_67 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 67]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_68 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 68]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_69 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 69]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_70 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 70]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_71 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 71]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_72 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 72]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_73 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 73]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_74 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 74]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_75 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 75]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_76 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 76]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_77 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 77]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_78 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 78]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_79 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 79]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_80 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 80]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_81 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 81]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_82 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 82]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_83 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 83]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_84 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 84]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_85 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 85]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_86 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 86]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_87 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 87]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_88 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 88]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_89 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 89]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_90 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 90]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_91 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 91]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_92 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 92]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

analyze_block_93 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 93]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_94 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 94]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_95 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 95]
  preds <- predict(m)
  resid <- d$y - preds
  rmse  <- sqrt(mean(resid^2))
  r2    <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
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
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
res_56 <- analyze_block_56(d)
res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
res_70 <- analyze_block_70(d)
res_71 <- analyze_block_71(d)
res_72 <- analyze_block_72(d)
res_73 <- analyze_block_73(d)
res_74 <- analyze_block_74(d)
res_75 <- analyze_block_75(d)
res_76 <- analyze_block_76(d)
res_77 <- analyze_block_77(d)
res_78 <- analyze_block_78(d)
res_79 <- analyze_block_79(d)
res_80 <- analyze_block_80(d)
res_81 <- analyze_block_81(d)
res_82 <- analyze_block_82(d)
res_83 <- analyze_block_83(d)
res_84 <- analyze_block_84(d)
res_85 <- analyze_block_85(d)
res_86 <- analyze_block_86(d)
res_87 <- analyze_block_87(d)
res_88 <- analyze_block_88(d)
res_89 <- analyze_block_89(d)
res_90 <- analyze_block_90(d)
res_91 <- analyze_block_91(d)
res_92 <- analyze_block_92(d)
res_93 <- analyze_block_93(d)
res_94 <- analyze_block_94(d)
res_95 <- analyze_block_95(d)
