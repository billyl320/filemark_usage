# ---- analysis functions ----

analyze_block_1 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_2 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_3 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_4 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_5 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_6 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_7 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_8 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_9 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_10 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_11 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_12 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_13 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_14 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_15 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_16 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_17 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_18 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_19 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_20 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_21 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_22 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_23 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_24 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_25 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_26 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_27 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_28 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_29 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_30 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_31 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_32 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_33 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_34 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_35 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_36 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_37 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_38 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_39 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_40 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_41 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_42 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_43 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_44 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_45 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_46 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_47 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_48 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_49 <- function(d) {
    # group-wise summary of y by factor g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

analyze_block_50 <- function(d) {
    # standardize x1 by dividing by sd(x1)
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    list(sdz = sd(z), mnz = mean(z))
}

analyze_block_51 <- function(d) {
    # how many observations have x1 > 1
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

analyze_block_52 <- function(d) {
    # two-predictor linear model and its in-sample RMSE
    m <- lm(y ~ x1 + x2, data = d)
    preds <- predict(m)
    resid <- d$y - preds
    rmse <- sqrt(mean(resid^2))
    r2 <- summary(m)$r.squared
    list(rmse = rmse, r2 = r2)
}

analyze_block_53 <- function(d) {
    # average of x3 with na.rm = TRUE
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- driver code ----

driver_code <- function() {
    # load data
    d <- read.csv("data.csv")
    
    # run analysis functions
    res1 <- analyze_block_1(d)
    res2 <- analyze_block_2(d)
    res3 <- analyze_block_3(d)
    res4 <- analyze_block_4(d)
    res5 <- analyze_block_5(d)
    res6 <- analyze_block_6(d)
    res7 <- analyze_block_7(d)
    res8 <- analyze_block_8(d)
    res9 <- analyze_block_9(d)
    res10 <- analyze_block_10(d)
    res11 <- analyze_block_11(d)
    res12 <- analyze_block_12(d)
    res13 <- analyze_block_13(d)
    res14 <- analyze_block_14(d)
    res15 <- analyze_block_15(d)
    res16 <- analyze_block_16(d)
    res17 <- analyze_block_17(d)
    res18 <- analyze_block_18(d)
    res19 <- analyze_block_19(d)
    res20 <- analyze_block_20(d)
    res21 <- analyze_block_21(d)
    res22 <- analyze_block_22(d)
    res23 <- analyze_block_23(d)
    res24 <- analyze_block_24(d)
    res25 <- analyze_block_25(d)
    res26 <- analyze_block_26(d)
    res27 <- analyze_block_27(d)
    res28 <- analyze_block_28(d)
    res29 <- analyze_block_29(d)
    res30 <- analyze_block_30(d)
    res31 <- analyze_block_31(d)
    res32 <- analyze_block_32(d)
    res33 <- analyze_block_33(d)
    res34 <- analyze_block_34(d)
    res35 <- analyze_block_35(d)
    res36 <- analyze_block_36(d)
    res37 <- analyze_block_37(d)
    res38 <- analyze_block_38(d)
    res39 <- analyze_block_39(d)
    res40 <- analyze_block_40(d)
    res41 <- analyze_block_41(d)
    res42 <- analyze_block_42(d)
    res43 <- analyze_block_43(d)
    res44 <- analyze_block_44(d)
    res45 <- analyze_block_45(d)
    res46 <- analyze_block_46(d)
    res47 <- analyze_block_47(d)
    res48 <- analyze_block_48(d)
    res49 <- analyze_block_49(d)
    res50 <- analyze_block_50(d)
    res51 <- analyze_block_51(d)
    res52 <- analyze_block_52(d)
    res53 <- analyze_block_53(d)
    
    # print results
    cat("Results of block 1:\n")
    print(res1)
    cat("\nResults of block 2:\n")
    print(res2)
    cat("\nResults of block 3:\n")
    print(res3)
    cat("\nResults of block 4:\n")
    print(res4)
    cat("\nResults of block 5:\n")
    print(res5)
    cat("\nResults of block 6:\n")
    print(res6)
    cat("\nResults of block 7:\n")
    print(res7)
    cat("\nResults of block 8:\n")
    print(res8)
    cat("\nResults of block 9:\n")
    print(res9)
    cat("\nResults of block 10:\n")
    print(res10)
    cat("\nResults of block 11:\n")
    print(res11)
    cat("\nResults of block 12:\n")
    print(res12)
    cat("\nResults of block 13:\n")
    print(res13)
    cat("\nResults of block 14:\n")
    print(res14)
    cat("\nResults of block 15:\n")
    print(res15)
    cat("\nResults of block 16:\n")
    print(res16)
    cat("\nResults of block 17:\n")
    print(res17)
    cat("\nResults of block 18:\n")
    print(res18)
    cat("\nResults of block 19:\n")
    print(res19)
    cat("\nResults of block 20:\n")
    print(res20)
    cat("\nResults of block 21:\n")
    print(res21)
    cat("\nResults of block 22:\n")
    print(res22)
    cat("\nResults of block 23:\n")
    print(res23)
    cat("\nResults of block 24:\n")
    print(res24)
    cat("\nResults of block 25:\n")
    print(res25)
    cat("\nResults of block 26:\n")
    print(res26)
    cat("\nResults of block 27:\n")
    print(res27)
    cat("\nResults of block 28:\n")
    print(res28)
    cat("\nResults of block 29:\n")
    print(res29)
    cat("\nResults of block 30:\n")
    print(res30)
    cat("\nResults of block 31:\n")
    print(res31)
    cat("\nResults of block 32:\n")
    print(res32)
    cat("\nResults of block 33:\n")
    print(res33)
    cat("\nResults of block 34:\n")
    print(res34)
    cat("\nResults of block 35:\n")
    print(res35)
    cat("\nResults of block 36:\n")
    print(res36)
    cat("\nResults of block 37:\n")
    print(res37)
    cat("\nResults of block 38:\n")
    print(res38)
    cat("\nResults of block 39:\n")
    print(res39)
    cat("\nResults of block 40:\n")
    print(res40)
    cat("\nResults of block 41:\n")
    print(res41)
    cat("\nResults of block 42:\n")
    print(res42)
    cat("\nResults of block 43:\n")
    print(res43)
    cat("\nResults of block 44:\n")
    print(res44)
    cat("\nResults of block 45:\n")
    print(res45)
    cat("\nResults of block 46:\n")
    print(res46)
    cat("\nResults of block 47:\n")
    print(res47)
    cat("\nResults of block 48:\n")
    print(res48)
    cat("\nResults of block 49:\n")
    print(res49)
    cat("\nResults of block 50:\n")
    print(res50)
    cat("\nResults of block 51:\n")
    print(res51)
    cat("\nResults of block 52:\n")
    print(res52)
    cat("\nResults of block 53:\n")
    print(res53)
}

# run driver code
driver_code()
