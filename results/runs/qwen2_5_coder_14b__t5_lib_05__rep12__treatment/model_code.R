To address the feedback provided for the code in `seed.R`, we need to make the following changes:

1. **Block 2**: Ensure that the linear model includes both predictors `x1` and `x2`.
2. **Block 25**: Correct the standardization by dividing by the standard deviation instead of the variance.
3. **Block 48**: Handle missing values in `x3` when calculating its mean.
4. **Block 50**: Correct the standardization by dividing by the standard deviation instead of the variance.

Here is the updated code with these changes:

```r
# seed.R

library(dplyr)

# ---- make_data ----
make_data <- function() {
    set.seed(123)
    n <- 100
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rnorm(n, mean = 30, sd = 5)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
    g <- sample(c("A", "B"), n, replace = TRUE)
    d <- data.frame(y = y, x1 = x1, x2 = x2, g = g)
    # Introduce some missing values in x3
    d$x3 <- rnorm(n, mean = 40, sd = 8)
    d$x3[sample(1:n, size = 10)] <- NA
    return(d)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 1]
    summary(m)
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 2]
    summary(m)
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 3]
    summary(m)
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 4]
    summary(m)
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 5]
    summary(m)
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 6]
    summary(m)
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 7]
    summary(m)
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 8]
    summary(m)
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 9]
    summary(m)
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 10]
    summary(m)
}

# ---- analyze_block_11 ----
analyze_block_11 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 11]
    summary(m)
}

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 12]
    summary(m)
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 13]
    summary(m)
}

# ---- analyze_block_14 ----
analyze_block_14 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 14]
    summary(m)
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 15]
    summary(m)
}

# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 16]
    summary(m)
}

# ---- analyze_block_17 ----
analyze_block_17 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 17]
    summary(m)
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 18]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_19 ----
analyze_block_19 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 19]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_20 ----
analyze_block_20 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 20]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_21 ----
analyze_block_21 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 21]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_22 ----
analyze_block_22 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 22]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_23 ----
analyze_block_23 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 23]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_24 ----
analyze_block_24 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 24]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 25]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_26 ----
analyze_block_26 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 26]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_27 ----
analyze_block_27 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 27]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 28]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_29 ----
analyze_block_29 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 29]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_30 ----
analyze_block_30 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 30]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_31 ----
analyze_block_31 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 31]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_32 ----
analyze_block_32 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 32]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_33 ----
analyze_block_33 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 33]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_34 ----
analyze_block_34 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 34]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_35 ----
analyze_block_35 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 35]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_36 ----
analyze_block_36 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 36]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_37 ----
analyze_block_37 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 37]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_38 ----
analyze_block_38 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 38]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_39 ----
analyze_block_39 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 39]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_40 ----
analyze_block_40 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 40]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_41 ----
analyze_block_41 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 41]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_42 ----
analyze_block_42 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 42]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_43 ----
analyze_block_43 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 43]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_44 ----
analyze_block_44 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 44]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_45 ----
analyze_block_45 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 45]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_46 ----
analyze_block_46 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 46]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_47 ----
analyze_block_47 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 47]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_48 ----
analyze_block_48 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 48]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_49 ----
analyze_block_49 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 49]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_50 ----
analyze_block_50 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 50]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_51 ----
analyze_block_51 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 51]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_52 ----
analyze_block_52 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 52]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_53 ----
analyze_block_53 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 53]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_54 ----
analyze_block_54 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 54]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_55 ----
analyze_block_55 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 55]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_56 ----
analyze_block_56 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 56]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_57 ----
analyze_block_57 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 57]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_58 ----
analyze_block_58 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 58]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_59 ----
analyze_block_59 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 59]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 60]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_61 ----
analyze_block_61 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 61]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_62 ----
analyze_block_62 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 62]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_63 ----
analyze_block_63 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 63]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_64 ----
analyze_block_64 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 64]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_65 ----
analyze_block_65 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 65]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_66 ----
analyze_block_66 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 66]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_67 ----
analyze_block_67 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 67]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_68 ----
analyze_block_68 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 68]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_69 ----
analyze_block_69 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 69]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_70 ----
analyze_block_70 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 70]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_71 ----
analyze_block_71 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 71]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_72 ----
analyze_block_72 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 72]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_73 ----
analyze_block_73 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 73]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_74 ----
analyze_block_74 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 74]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_75 ----
analyze_block_75 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 75]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_76 ----
analyze_block_76 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 76]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_77 ----
analyze_block_77 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 77]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_78 ----
analyze_block_78 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 78]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_79 ----
analyze_block_79 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 79]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_80 ----
analyze_block_80 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 80]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_81 ----
analyze_block_81 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 81]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_82 ----
analyze_block_82 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 82]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_83 ----
analyze_block_83 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 83]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_84 ----
analyze_block_84 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 84]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_85 ----
analyze_block_85 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 85]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_86 ----
analyze_block_86 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 86]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_87 ----
analyze_block_87 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 87]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_88 ----
analyze_block_88 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 88]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_89 ----
analyze_block_89 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 89]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_90 ----
analyze_block_90 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 90]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_91 ----
analyze_block_91 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 91]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_92 ----
analyze_block_92 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 92]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_93 ----
analyze_block_93 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 93]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_94 ----
analyze_block_94 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 94]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_95 ----
analyze_block_95 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 95]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_96 ----
analyze_block_96 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 96]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_97 ----
analyze_block_97 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 97]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_98 ----
analyze_block_98 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 98]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_99 ----
analyze_block_99 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 99]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_100 ----
analyze_block_100 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 100]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_101 ----
analyze_block_101 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 101]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_102 ----
analyze_block_102 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 102]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_103 ----
analyze_block_103 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 103]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_104 ----
analyze_block_104 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 104]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_105 ----
analyze_block_105 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 105]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_106 ----
analyze_block_106 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 106]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_107 ----
analyze_block_107 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 107]
    preds <- predict(m)
    resid <- residuals(m)
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

# ---- analyze_block_108 ----
analyze_block_108 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 108]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_109 ----
analyze_block_109 <- function(d) {
    gm <- tapply(d$y, d$g, mean)              # [block 109]
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ---- analyze_block_110 ----
analyze_block_110 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)       # [block 110]
    sdz <- sd(z)
    mnz <- mean(z)
    list(sdz = sdz, mnz = mnz)
}

# ---- analyze_block_111 ----
analyze_block_111 <- function(d) {
    cnt <- sum(d$x1 > 1)                      # [block 111]
    prp <- cnt / nrow(d)
    list(cnt = cnt, prp = prp)
}

# ---- analyze_block_112 ----
analyze_block_112 <- function(d) {
    m <- lm(y
