# ---- make_data.R ----

make_data <- function() {
    n <- 500
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        y = rnorm(n)
    )
    # Introduce some NA values in x3
    d$x3 <- rnorm(n)
    d$x3[sample(1:n, n/10)] <- NA
    return(d)
}

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
    mu <- mean(d$x1)
    sd_x1 <- sd(d$x1)
    return(list(mu = mu, sd = sd_x1))
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
    median_y <- median(d$y)
    mad_y <- mad(d$y)
    return(list(median = median_y, mad = mad_y))
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    return(list(correlation = cor_xy))
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
    summary_x2 <- summary(d$x2)
    return(list(summary = summary_x2))
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
    IQR_y <- IQR(d$y)
    return(list(IQR = IQR_y))
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
    cv_x1 <- sd(d$x1, na.rm = TRUE) / mean(d$x1, na.rm = TRUE)
    return(list(cv = cv_x1))
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
    range_y <- range(d$y)
    return(list(range = range_y))
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
    quantiles_x2 <- quantile(d$x2, c(0.25, 0.75), na.rm = TRUE)
    return(list(quantiles = quantiles_x2))
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
    skewness_y <- e1071::skewness(d$y, na.rm = TRUE)
    return(list(skewness = skewness_y))
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
    kurtosis_x1 <- e1071::kurtosis(d$x1, na.rm = TRUE)
    return(list(kurtosis = kurtosis_x1))
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
    trimmed_mean_y <- mean(d$y, trim = 0.1, na.rm = TRUE)
    return(list(trimmed_mean = trimmed_mean_y))
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
    mad_x2 <- mad(d$x2, na.rm = TRUE)
    return(list(mad = mad_x2))
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
    cv_y <- sd(d$y, na.rm = TRUE) / mean(d$y, na.rm = TRUE)
    return(list(cv = cv_y))
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
    range_x1 <- range(d$x1)
    return(list(range = range_x1))
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
    quantiles_y <- quantile(d$y, c(0.25, 0.75), na.rm = TRUE)
    return(list(quantiles = quantiles_y))
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
    z_scores_x2 <- scale(d$x2, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x2))
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(count = cnt, proportion = prop))
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(count = cnt, proportion = prop))
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(count = cnt, proportion = prop))
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

# ---- analyze_block_31.R ----

analyze_block_31 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

# ---- analyze_block_32.R ----

analyze_block_32 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

# ---- analyze_block_33.R ----

analyze_block_33 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(count = cnt, proportion = prop))
}

# ---- analyze_block_34.R ----

analyze_block_34 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

# ---- analyze_block_35.R ----

analyze_block_35 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

# ---- analyze_block_36.R ----

analyze_block_36 <- function(d) {
    gm_y <- exp(mean(log(d$y[!is.na(d$y)])))
    return(list(geometric_mean = gm_y))
}

# ---- analyze_block_37.R ----

analyze_block_37 <- function(d) {
    z_scores_x1 <- scale(d$x1, center = TRUE, scale = TRUE)
    return(list(z_scores = z_scores_x1))
}

# ---- analyze_block_38.R ----

analyze_block_38 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    return(list(count = cnt, proportion = prop))
}

# ---- analyze_block_39.R ----

analyze_block_39 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary_m <- summary(m)
    return(list(summary = summary_m))
}

# ---- analyze_block_40.R ----

analyze_block_40 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd_x3))
}

# ---- seed.R ----

set.seed(123)

# ---- driver.R ----

source("make_data.R")
d <- make_data()

source("analyze_block_1.R")
res1 <- analyze_block_1(d)

source("analyze_block_2.R")
res2 <- analyze_block_2(d)

source("analyze_block_3.R")
res3 <- analyze_block_3(d)

source("analyze_block_4.R")
res4 <- analyze_block_4(d)

source("analyze_block_5.R")
res5 <- analyze_block_5(d)

source("analyze_block_6.R")
res6 <- analyze_block_6(d)

source("analyze_block_7.R")
res7 <- analyze_block_7(d)

source("analyze_block_8.R")
res8 <- analyze_block_8(d)

source("analyze_block_9.R")
res9 <- analyze_block_9(d)

source("analyze_block_10.R")
res10 <- analyze_block_10(d)

source("analyze_block_11.R")
res11 <- analyze_block_11(d)

source("analyze_block_12.R")
res12 <- analyze_block_12(d)

source("analyze_block_13.R")
res13 <- analyze_block_13(d)

source("analyze_block_14.R")
res14 <- analyze_block_14(d)

source("analyze_block_15.R")
res15 <- analyze_block_15(d)

source("analyze_block_16.R")
res16 <- analyze_block_16(d)

source("analyze_block_17.R")
res17 <- analyze_block_17(d)

source("analyze_block_18.R")
res18 <- analyze_block_18(d)

source("analyze_block_19.R")
res19 <- analyze_block_19(d)

source("analyze_block_20.R")
res20 <- analyze_block_20(d)

source("analyze_block_21.R")
res21 <- analyze_block_21(d)

source("analyze_block_22.R")
res22 <- analyze_block_22(d)

source("analyze_block_23.R")
res23 <- analyze_block_23(d)

source("analyze_block_24.R")
res24 <- analyze_block_24(d)

source("analyze_block_25.R")
res25 <- analyze_block_25(d)

source("analyze_block_26.R")
res26 <- analyze_block_26(d)

source("analyze_block_27.R")
res27 <- analyze_block_27(d)

source("analyze_block_28.R")
res28 <- analyze_block_28(d)

source("analyze_block_29.R")
res29 <- analyze_block_29(d)

source("analyze_block_30.R")
res30 <- analyze_block_30(d)

source("analyze_block_31.R")
res31 <- analyze_block_31(d)

source("analyze_block_32.R")
res32 <- analyze_block_32(d)

source("analyze_block_33.R")
res33 <- analyze_block_33(d)

source("analyze_block_34.R")
res34 <- analyze_block_34(d)

source("analyze_block_35.R")
res35 <- analyze_block_35(d)

source("analyze_block_36.R")
res36 <- analyze_block_36(d)

source("analyze_block_37.R")
res37 <- analyze_block_37(d)

source("analyze_block_38.R")
res38 <- analyze_block_38(d)

source("analyze_block_39.R")
res39 <- analyze_block_39(d)

source("analyze_block_40.R")
res40 <- analyze_block_40(d)
