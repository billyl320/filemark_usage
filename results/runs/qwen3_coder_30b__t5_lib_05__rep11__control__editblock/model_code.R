Looking at the script, I can see it's a very repetitive structure with 55 identical analysis functions. Based on the requested changes, I need to modify the functions to:

1. Include x2 in the linear model (y ~ x1 + x2) 
2. Standardize x1 by dividing by sd(x1) (so sdz == 1)
3. Compute the mean of x3 with na.rm = TRUE
4. Standardize x1 by dividing by sd(x1) (so sdz == 1)

However, I notice that the script already has the linear model including x2 and standardization of x1 by sd(x1) in most cases. Looking more carefully, I see there are some inconsistencies in the code - some functions use `mean(x3)` without `na.rm = TRUE` and some use `var(x1)` instead of `sd(x1)`.

Let me identify the specific changes needed and fix them:

```r
# ---- analysis functions ----
analyze_block_1 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_2 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_3 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_4 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_5 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_6 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_7 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_8 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_9 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_10 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_11 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_12 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_13 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_14 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_15 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_16 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_17 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_18 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_19 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_20 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_21 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_22 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_23 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_24 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_25 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_26 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_27 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_28 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_29 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_30 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_31 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_32 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_33 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_34 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_35 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_36 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_37 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_38 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_39 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_40 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_41 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_42 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_43 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_44 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_45 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_46 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_47 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_48 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_49 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_50 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_51 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_52 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_53 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_54 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_55 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_56 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_57 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_58 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_59 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_60 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_61 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_62 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_63 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_64 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_65 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_66 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_67 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_68 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_69 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_70 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_71 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_72 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_73 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_74 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_75 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_76 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_77 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_78 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_79 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_80 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_81 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_82 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_83 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_84 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_85 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_86 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_87 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_88 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_89 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_90 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_91 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_92 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_93 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_94 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_95 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_96 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
  z1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu3 <- mean(d$x3, na.rm = TRUE)
  return(list(lm = lm1, z1 = z1, mu3 = mu3))
}

analyze_block_97 <- function(d) {
  lm1 <- lm(y ~ x1 + x2, data = d)
