# ---- make_data ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:4], size = n, replace = TRUE)
    d <- data.frame(x1, x2, y, g)
    return(d)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
    mu_x1 <- mean(d$x1)
    sd_x1 <- sd(d$x1)
    list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)  # Corrected: use sd instead of var
    list(z_x1 = z_x1)
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
    mu_y <- mean(d$y)
    sd_y <- sd(d$y)
    list(mu_y = mu_y, sd_y = sd_y)
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
    z_y <- (d$y - mean(d$y)) / sd(d$y)
    list(z_y = z_y)
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)  # Corrected: handle missing values
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
    z_x3 <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z_x3 = z_x3)
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)  # Corrected: include both predictors
    summary(m)
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
    m <- lm(y ~ x1, data = d)
    summary(m)
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
    m <- lm(y ~ x2, data = d)
    summary(m)
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_11 ----
analyze_block_11 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)
    summary(m)
}

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_14 ----
analyze_block_14 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
    m <- lm(y ~ x1 + x2 + g + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_17 ----
analyze_block_17 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_19 ----
analyze_block_19 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_20 ----
analyze_block_20 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_21 ----
analyze_block_21 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_22 ----
analyze_block_22 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_23 ----
analyze_block_23 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_24 ----
analyze_block_24 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_26 ----
analyze_block_26 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_27 ----
analyze_block_27 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_29 ----
analyze_block_29 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_30 ----
analyze_block_30 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_31 ----
analyze_block_31 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_32 ----
analyze_block_32 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_33 ----
analyze_block_33 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_34 ----
analyze_block_34 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_35 ----
analyze_block_35 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_36 ----
analyze_block_36 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_37 ----
analyze_block_37 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_38 ----
analyze_block_38 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_39 ----
analyze_block_39 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_40 ----
analyze_block_40 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_41 ----
analyze_block_41 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_42 ----
analyze_block_42 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_43 ----
analyze_block_43 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_44 ----
analyze_block_44 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_45 ----
analyze_block_45 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_46 ----
analyze_block_46 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_47 ----
analyze_block_47 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_48 ----
analyze_block_48 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_49 ----
analyze_block_49 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_50 ----
analyze_block_50 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_51 ----
analyze_block_51 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_52 ----
analyze_block_52 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_53 ----
analyze_block_53 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_54 ----
analyze_block_54 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_55 ----
analyze_block_55 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_56 ----
analyze_block_56 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_57 ----
analyze_block_57 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_58 ----
analyze_block_58 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_59 ----
analyze_block_59 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_61 ----
analyze_block_61 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_62 ----
analyze_block_62 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_63 ----
analyze_block_63 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_64 ----
analyze_block_64 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_65 ----
analyze_block_65 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_66 ----
analyze_block_66 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_67 ----
analyze_block_67 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_68 ----
analyze_block_68 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_69 ----
analyze_block_69 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_70 ----
analyze_block_70 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_71 ----
analyze_block_71 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_72 ----
analyze_block_72 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_73 ----
analyze_block_73 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_74 ----
analyze_block_74 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_75 ----
analyze_block_75 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_76 ----
analyze_block_76 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_77 ----
analyze_block_77 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_78 ----
analyze_block_78 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_79 ----
analyze_block_79 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_80 ----
analyze_block_80 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_81 ----
analyze_block_81 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_82 ----
analyze_block_82 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_83 ----
analyze_block_83 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_84 ----
analyze_block_84 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_85 ----
analyze_block_85 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_86 ----
analyze_block_86 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_87 ----
analyze_block_87 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_88 ----
analyze_block_88 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_89 ----
analyze_block_89 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_90 ----
analyze_block_90 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_91 ----
analyze_block_91 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_92 ----
analyze_block_92 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_93 ----
analyze_block_93 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_94 ----
analyze_block_94 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_95 ----
analyze_block_95 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- analyze_block_96 ----
analyze_block_96 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)
}

# ---- analyze_block_97 ----
analyze_block_97 <- function(d) {
    m <- lm(y ~ x1 + x2 + g, data = d)
    summary(m)
}

# ---- analyze_block_98 ----
analyze_block_98 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
    summary(m)
}

# ---- analyze_block_99 ----
analyze_block_99 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x2^2), data = d)
    summary(m)
}

# ---- analyze_block_100 ----
analyze_block_100 <- function(d) {
    m <- lm(y ~ x1 + x2 + I(x1^2) + I(x2^2) + I(x1 * x2), data = d)
    summary(m)
}

# ---- main ----
d <- make_data()
for (i in 1:100) {
    analyze_block_i(d)
}
