# ---- seed.R ----

make_data <- function() {
  # Generate some sample data
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- factor(sample(letters[1:3], n, replace = TRUE))
  
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
  list(z = z)
}

analyze_block_2 <- function(d) {
  # Calculate the mean of y
  mu_y <- mean(d$y) # [block 2]
  list(mu_y = mu_y)
}

analyze_block_3 <- function(d) {
  # Calculate the variance of x1
  var_x1 <- var(d$x1) # [block 3]
  list(var_x1 = var_x1)
}

analyze_block_4 <- function(d) {
  # Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y) # [block 4]
  list(cor_xy = cor_xy)
}

analyze_block_5 <- function(d) {
  # Fit a simple linear model with x1 as predictor
  m <- lm(y ~ x1 + x2, data = d) # [block 5]
  summary(m)
}

analyze_block_6 <- function(d) {
  # Calculate the coefficient of determination for the model in block 5
  r_squared <- summary(analyze_block_5(d))$r.squared # [block 6]
  list(r_squared = r_squared)
}

analyze_block_7 <- function(d) {
  # Predict y values using the model from block 5
  predictions <- predict(analyze_block_5(d), newdata = d) # [block 7]
  list(predictions = predictions)
}

analyze_block_8 <- function(d) {
  # Calculate residuals for the model in block 5
  residuals <- resid(analyze_block_5(d)) # [block 8]
  list(residuals = residuals)
}

analyze_block_9 <- function(d) {
  # Standardize x2
  z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2) # [block 9]
  list(z_x2 = z_x2)
}

analyze_block_10 <- function(d) {
  # Calculate the mean of x2
  mu_x2 <- mean(d$x2) # [block 10]
  list(mu_x2 = mu_x2)
}

analyze_block_11 <- function(d) {
  # Fit a multiple linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 11]
  summary(m)
}

analyze_block_12 <- function(d) {
  # Calculate the coefficient of determination for the model in block 11
  r_squared <- summary(analyze_block_11(d))$r.squared # [block 12]
  list(r_squared = r_squared)
}

analyze_block_13 <- function(d) {
  # Predict y values using the model from block 11
  predictions <- predict(analyze_block_11(d), newdata = d) # [block 13]
  list(predictions = predictions)
}

analyze_block_14 <- function(d) {
  # Calculate residuals for the model in block 11
  residuals <- resid(analyze_block_11(d)) # [block 14]
  list(residuals = residuals)
}

analyze_block_15 <- function(d) {
  # Standardize y
  z_y <- (d$y - mean(d$y)) / sd(d$y) # [block 15]
  list(z_y = z_y)
}

analyze_block_16 <- function(d) {
  # Calculate the variance of y
  var_y <- var(d$y) # [block 16]
  list(var_y = var_y)
}

analyze_block_17 <- function(d) {
  # Count how many observations have x1 > 1
  cnt <- sum(d$x1 > 1) # [block 17]
  list(cnt = cnt)
}

analyze_block_18 <- function(d) {
  # Fit a multiple linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 18]
  summary(m)
}

analyze_block_19 <- function(d) {
  # Calculate the coefficient of determination for the model in block 18
  r_squared <- summary(analyze_block_18(d))$r.squared # [block 19]
  list(r_squared = r_squared)
}

analyze_block_20 <- function(d) {
  # Group-wise mean of y by g
  gm_y <- tapply(d$y, d$g, mean) # [block 20]
  list(gm_y = gm_y)
}

analyze_block_21 <- function(d) {
  # Standardize x1 within each group
  z_x1_grouped <- ave(d$x1, d$g, FUN = function(x) (x - mean(x)) / sd(x)) # [block 21]
  list(z_x1_grouped = z_x1_grouped)
}

analyze_block_22 <- function(d) {
  # Count how many observations have x1 > 1
  cnt <- sum(d$x1 > 1) # [block 22]
  list(cnt = cnt)
}

analyze_block_23 <- function(d) {
  # Fit a multiple linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 23]
  summary(m)
}

analyze_block_24 <- function(d) {
  # Calculate the coefficient of determination for the model in block 23
  r_squared <- summary(analyze_block_23(d))$r.squared # [block 24]
  list(r_squared = r_squared)
}

analyze_block_25 <- function(d) {
  # Group-wise mean of y by g
  gm_y <- tapply(d$y, d$g, mean) # [block 25]
  list(gm_y = gm_y)
}

analyze_block_26 <- function(d) {
  # Standardize x1 within each group
  z_x1_grouped <- ave(d$x1, d$g, FUN = function(x) (x - mean(x)) / sd(x)) # [block 26]
  list(z_x1_grouped = z_x1_grouped)
}

analyze_block_27 <- function(d) {
  # Count how many observations have x1 > 1
  cnt <- sum(d$x1 > 1) # [block 27]
  list(cnt = cnt)
}

analyze_block_28 <- function(d) {
  # Fit a multiple linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 28]
  summary(m)
}

analyze_block_29 <- function(d) {
  # Calculate the coefficient of determination for the model in block 28
  r_squared <- summary(analyze_block_28(d))$r.squared # [block 29]
  list(r_squared = r_squared)
}

analyze_block_30 <- function(d) {
  # Group-wise mean of y by g
  gm_y <- tapply(d$y, d$g, mean) # [block 30]
  list(gm_y = gm_y)
}

analyze_block_31 <- function(d) {
  # Standardize x1 within each group
  z_x1_grouped <- ave(d$x1, d$g, FUN = function(x) (x - mean(x)) / sd(x)) # [block 31]
  list(z_x1_grouped = z_x1_grouped)
}

analyze_block_32 <- function(d) {
  # Count how many observations have x1 > 1
  cnt <- sum(d$x1 > 1) # [block 32]
  list(cnt = cnt)
}

analyze_block_33 <- function(d) {
  # Fit a multiple linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 33]
  summary(m)
}

analyze_block_34 <- function(d) {
  # Calculate the coefficient of determination for the model in block 33
  r_squared <- summary(analyze_block_33(d))$r.squared # [block 34]
  list(r_squared = r_squared)
}

analyze_block_35 <- function(d) {
  # Group-wise mean of y by g
  gm_y <- tapply(d$y, d$g, mean) # [block 35]
  list(gm_y = gm_y)
}

analyze_block_36 <- function(d) {
  # Standardize x1 within each group
  z_x1_grouped <- ave(d$x1, d$g, FUN = function(x) (x - mean(x)) / sd(x)) # [block 36]
  list(z_x1_grouped = z_x1_grouped)
}

analyze_block_37 <- function(d) {
  # Count how many observations have x1 > 1
  cnt <- sum(d$x1 > 1) # [block 37]
  list(cnt = cnt)
}

analyze_block_38 <- function(d) {
  # Fit a multiple linear model with both x1 and x2 as predictors
  m <- lm(y ~ x1 + x2, data = d) # [block 38]
  summary(m)
}

analyze_block_39 <- function(d) {
  # Calculate the coefficient of determination for the model in block 38
  r_squared <- summary(analyze_block_38(d))$r.squared # [block 39]
  list(r_squared = r_squared)
}

analyze_block_40 <- function(d) {
  # Group-wise mean of y by g
  gm_y <- tapply(d$y, d$g, mean) # [block 40]
  list(gm_y = gm_y)
}

# ---- driver code ----

set.seed(123)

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
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
print(res_29)
print(res_30)
print(res_31)
print(res_32)
print(res_33)
print(res_34)
print(res_35)
print(res_36)
print(res_37)
print(res_38)
print(res_39)
print(res_40)
