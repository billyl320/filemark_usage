# ---- make_data.R ----

make_data <- function() {
    n <- 500
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        y = rnorm(n)
    )
    d$x3 <- ifelse(runif(n) < 0.1, NA, rnorm(n))  # Introduce some NAs in x3
    return(d)
}

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
    mu_x1 <- mean(d$x1)
    return(mu_x1)
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
    sd_x1 <- sd(d$x1)
    return(sd_x1)
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
    mu_y <- mean(d$y)
    return(mu_y)
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
    sd_y <- sd(d$y)
    return(sd_y)
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    return(mu_x3)
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(sd_x3)
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    return(cor_xy)
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
    cor_xx2 <- cor(d$x1, d$x2)
    return(cor_xx2)
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
    cor_yx2 <- cor(d$y, d$x2)
    return(cor_yx2)
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
    summary_x1 <- summary(d$x1)
    return(summary_x1)
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
    summary_y <- summary(d$y)
    return(summary_y)
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
    summary_x3 <- summary(d$x3, na.rm = TRUE)
    return(summary_x3)
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
    quantile_x1 <- quantile(d$x1, c(0.25, 0.75))
    return(quantile_x1)
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
    quantile_y <- quantile(d$y, c(0.25, 0.75))
    return(quantile_y)
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
    quantile_x3 <- quantile(d$x3, c(0.25, 0.75), na.rm = TRUE)
    return(quantile_x3)
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
    var_x1 <- var(d$x1)
    return(var_x1)
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
    var_y <- var(d$y)
    return(var_y)
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
    var_x3 <- var(d$x3, na.rm = TRUE)
    return(var_x3)
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
    cov_xy <- cov(d$x1, d$y)
    return(cov_xy)
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
    mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
    return(mu_x3_na_rm)
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
    gm_y <- exp(mean(log(d$y)))
    return(gm_y)
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
    gm_x3 <- exp(mean(log(d$x3, na.rm = TRUE)))
    return(gm_x3)
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(summary_m)
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
    mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
    return(mu_x3_na_rm)
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
    gm_y <- exp(mean(log(d$y)))
    return(gm_y)
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
    gm_x3 <- exp(mean(log(d$x3, na.rm = TRUE)))
    return(gm_x3)
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(summary_m)
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
    mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
    return(mu_x3_na_rm)
}

# ---- analyze_block_31.R ----

analyze_block_31 <- function(d) {
    gm_y <- exp(mean(log(d$y)))
    return(gm_y)
}

# ---- analyze_block_32.R ----

analyze_block_32 <- function(d) {
    gm_x3 <- exp(mean(log(d$x3, na.rm = TRUE)))
    return(gm_x3)
}

# ---- analyze_block_33.R ----

analyze_block_33 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_34.R ----

analyze_block_34 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(summary_m)
}

# ---- analyze_block_35.R ----

analyze_block_35 <- function(d) {
    mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
    return(mu_x3_na_rm)
}

# ---- analyze_block_36.R ----

analyze_block_36 <- function(d) {
    gm_y <- exp(mean(log(d$y)))
    return(gm_y)
}

# ---- analyze_block_37.R ----

analyze_block_37 <- function(d) {
    gm_x3 <- exp(mean(log(d$x3, na.rm = TRUE)))
    return(gm_x3)
}

# ---- analyze_block_38.R ----

analyze_block_38 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_39.R ----

analyze_block_39 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(summary_m)
}

# ---- analyze_block_40.R ----

analyze_block_40 <- function(d) {
    mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
    return(mu_x3_na_rm)
}

# ---- analyze_block_41.R ----

analyze_block_41 <- function(d) {
    gm_y <- exp(mean(log(d$y)))
    return(gm_y)
}

# ---- analyze_block_42.R ----

analyze_block_42 <- function(d) {
    gm_x3 <- exp(mean(log(d$x3, na.rm = TRUE)))
    return(gm_x3)
}

# ---- analyze_block_43.R ----

analyze_block_43 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_44.R ----

analyze_block_44 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(summary_m)
}

# ---- analyze_block_45.R ----

analyze_block_45 <- function(d) {
    mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
    return(mu_x3_na_rm)
}

# ---- analyze_block_46.R ----

analyze_block_46 <- function(d) {
    gm_y <- exp(mean(log(d$y)))
    return(gm_y)
}

# ---- analyze_block_47.R ----

analyze_block_47 <- function(d) {
    gm_x3 <- exp(mean(log(d$x3, na.rm = TRUE)))
    return(gm_x3)
}

# ---- analyze_block_48.R ----

analyze_block_48 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}

# ---- analyze_block_49.R ----

analyze_block_49 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(summary_m)
}

# ---- analyze_block_50.R ----

analyze_block_50 <- function(d) {
    mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)
    return(mu_x3_na_rm)
}

# ---- seed.R ----

set.seed(123)

# ---- driver.R ----

source("make_data.R")
d <- make_data()

source("analyze_block_1.R")
mu_x1 <- analyze_block_1(d)

source("analyze_block_2.R")
sd_x1 <- analyze_block_2(d)

source("analyze_block_3.R")
mu_y <- analyze_block_3(d)

source("analyze_block_4.R")
sd_y <- analyze_block_4(d)

source("analyze_block_5.R")
mu_x3 <- analyze_block_5(d)

source("analyze_block_6.R")
sd_x3 <- analyze_block_6(d)

source("analyze_block_7.R")
cor_xy <- analyze_block_7(d)

source("analyze_block_8.R")
cor_xx2 <- analyze_block_8(d)

source("analyze_block_9.R")
cor_yx2 <- analyze_block_9(d)

source("analyze_block_10.R")
summary_x1 <- analyze_block_10(d)

source("analyze_block_11.R")
summary_y <- analyze_block_11(d)

source("analyze_block_12.R")
summary_x3 <- analyze_block_12(d)

source("analyze_block_13.R")
quantile_x1 <- analyze_block_13(d)

source("analyze_block_14.R")
quantile_y <- analyze_block_14(d)

source("analyze_block_15.R")
quantile_x3 <- analyze_block_15(d)

source("analyze_block_16.R")
var_x1 <- analyze_block_16(d)

source("analyze_block_17.R")
var_y <- analyze_block_17(d)

source("analyze_block_18.R")
var_x3 <- analyze_block_18(d)

source("analyze_block_19.R")
cov_xy <- analyze_block_19(d)

source("analyze_block_20.R")
mu_x3_na_rm <- analyze_block_20(d)

source("analyze_block_21.R")
gm_y <- analyze_block_21(d)

source("analyze_block_22.R")
gm_x3 <- analyze_block_22(d)

source("analyze_block_23.R")
cnt_prop_1 <- analyze_block_23(d)

source("analyze_block_24.R")
summary_m_1 <- analyze_block_24(d)

# ---- seed.R ----

set.seed(123)

# ---- driver.R ----

source("make_data.R")
d <- make_data()

source("analyze_block_1.R")
mu_x1 <- analyze_block_1(d)

source("analyze_block_2.R")
sd_x1 <- analyze_block_2(d)

source("analyze_block_3.R")
mu_y <- analyze_block_3(d)

source("analyze_block_4.R")
sd_y <- analyze_block_4(d)

source("analyze_block_5.R")
mu_x3 <- analyze_block_5(d)

source("analyze_block_6.R")
sd_x3 <- analyze_block_6(d)

source("analyze_block_7.R")
cor_xy <- analyze_block_7(d)

source("analyze_block_8.R")
cor_xx2 <- analyze_block_8(d)

source("analyze_block_9.R")
cor_yx2 <- analyze_block_9(d)

source("analyze_block_10.R")
summary_x1 <- analyze_block_10(d)

source("analyze_block_11.R")
summary_y <- analyze_block_11(d)

source("analyze_block_12.R")
summary_x3 <- analyze_block_12(d)

source("analyze_block_13.R")
quantile_x1 <- analyze_block_13(d)

source("analyze_block_14.R")
quantile_y <- analyze_block_14(d)

source("analyze_block_15.R")
quantile_x3 <- analyze_block_15(d)

source("analyze_block_16.R")
var_x1 <- analyze_block_16(d)

source("analyze_block_17.R")
var_y <- analyze_block_17(d)

source("analyze_block_18.R")
var_x3 <- analyze_block_18(d)

source("analyze_block_19.R")
cov_xy <- analyze_block_19(d)

source("analyze_block_20.R")
mu_x3_na_rm <- analyze_block_20(d)

source("analyze_block_21.R")
gm_y <- analyze_block_21(d)

source("analyze_block_22.R")
gm_x3 <- analyze_block_22(d)

source("analyze_block_23.R")
cnt_prop_1 <- analyze_block_23(d)

source("analyze_block_24.R")
summary_m_1 <- analyze_block_24(d)
