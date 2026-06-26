# ---- make_data.R ----

make_data <- function() {
  n <- sample(10:20, 1)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n)  # Linear relationship with noise
  g <- gl(2, n/2, labels = c("A", "B"))  # Grouping variable
  
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analyze.R ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # Standardize x1
  list(z = z)
}

analyze_block_3 <- function(d) {
  mu_y <- mean(d$y, na.rm = TRUE)
  sd_y <- sd(d$y, na.rm = TRUE)
  list(mu_y = mu_y, sd_y = sd_y)
}

analyze_block_4 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)  # Handle NA values
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_6 <- function(d) {
  summary_stats <- summary(d$y)
  list(summary_stats = summary_stats)
}

analyze_block_7 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_8 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_9 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_10 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_11 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_12 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_13 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_14 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_15 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_16 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_17 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_18 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_19 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_20 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_21 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_22 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_23 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_24 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_25 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_26 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_27 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_28 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_29 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_30 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_31 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_32 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_33 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_34 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_35 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_36 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_37 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_38 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_39 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_40 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_41 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_42 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_43 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Include both predictors
  summary(m)
}

analyze_block_45 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_46 <- function(d) {
  summary_stats <- summary(d$y)
  list(summary_stats = summary_stats)
}

analyze_block_47 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_48 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_49 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_50 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_51 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_52 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_53 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_54 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_55 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_56 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_57 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_58 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_59 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_60 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_61 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_62 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_63 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_64 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_65 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_66 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_67 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

analyze_block_68 <- function(d) {
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

analyze_block_69 <- function(d) {
  sd_x1 <- sd(d$x1)
  list(sd_x1 = sd_x1)
}

analyze_block_70 <- function(d) {
  cor_xy <- cor(d$x1, d$y, use = "complete.obs")
  list(cor_xy = cor_xy)
}

analyze_block_71 <- function(d) {
  var_y <- var(d$y, na.rm = TRUE)
  list(var_y = var_y)
}

analyze_block_72 <- function(d) {
  sd_x2 <- sd(d$x2, na.rm = TRUE)
  list(sd_x2 = sd_x2)
}

analyze_block_73 <- function(d) {
  cor_x1x2 <- cor(d$x1, d$x2, use = "complete.obs")
  list(cor_x1x2 = cor_x1x2)
}

analyze_block_74 <- function(d) {
  cov_xy <- cov(d$x1, d$y, use = "complete.obs")
  list(cov_xy = cov_xy)
}

analyze_block_75 <- function(d) {
  sd_y <- sd(d$y, na.rm = TRUE)
  list(sd_y = sd_y)
}

# ---- seed.R ----

set.seed(42)

# ---- analyze_all.R ----

analyze_all <- function() {
  d <- make_data()
  
  results <- list(
    block_1 = analyze_block_1(d),
    block_2 = analyze_block_2(d),
    block_3 = analyze_block_3(d),
    block_4 = analyze_block_4(d),
    block_5 = analyze_block_5(d),
    block_6 = analyze_block_6(d),
    block_7 = analyze_block_7(d),
    block_8 = analyze_block_8(d),
    block_9 = analyze_block_9(d),
    block_10 = analyze_block_10(d),
    block_11 = analyze_block_11(d),
    block_12 = analyze_block_12(d),
    block_13 = analyze_block_13(d),
    block_14 = analyze_block_14(d),
    block_15 = analyze_block_15(d),
    block_16 = analyze_block_16(d),
    block_17 = analyze_block_17(d),
    block_18 = analyze_block_18(d),
    block_19 = analyze_block_19(d),
    block_20 = analyze_block_20(d),
    block_21 = analyze_block_21(d),
    block_22 = analyze_block_22(d),
    block_23 = analyze_block_23(d),
    block_24 = analyze_block_24(d),
    block_25 = analyze_block_25(d),
    block_26 = analyze_block_26(d),
    block_27 = analyze_block_27(d),
    block_28 = analyze_block_28(d),
    block_29 = analyze_block_29(d),
    block_30 = analyze_block_30(d),
    block_31 = analyze_block_31(d),
    block_32 = analyze_block_32(d),
    block_33 = analyze_block_33(d),
    block_34 = analyze_block_34(d),
    block_35 = analyze_block_35(d),
    block_36 = analyze_block_36(d),
    block_37 = analyze_block_37(d),
    block_38 = analyze_block_38(d),
    block_39 = analyze_block_39(d),
    block_40 = analyze_block_40(d),
    block_41 = analyze_block_41(d),
    block_42 = analyze_block_42(d),
    block_43 = analyze_block_43(d),
    block_44 = analyze_block_44(d),
    block_45 = analyze_block_45(d),
    block_46 = analyze_block_46(d),
    block_47 = analyze_block_47(d),
    block_48 = analyze_block_48(d),
    block_49 = analyze_block_49(d),
    block_50 = analyze_block_50(d),
    block_51 = analyze_block_51(d),
    block_52 = analyze_block_52(d),
    block_53 = analyze_block_53(d),
    block_54 = analyze_block_54(d),
    block_55 = analyze_block_55(d),
    block_56 = analyze_block_56(d),
    block_57 = analyze_block_57(d),
    block_58 = analyze_block_58(d),
    block_59 = analyze_block_59(d),
    block_60 = analyze_block_60(d),
    block_61 = analyze_block_61(d),
    block_62 = analyze_block_62(d),
    block_63 = analyze_block_63(d),
    block_64 = analyze_block_64(d),
    block_65 = analyze_block_65(d),
    block_66 = analyze_block_66(d),
    block_67 = analyze_block_67(d),
    block_68 = analyze_block_68(d),
    block_69 = analyze_block_69(d),
    block_70 = analyze_block_70(d),
    block_71 = analyze_block_71(d),
    block_72 = analyze_block_72(d),
    block_73 = analyze_block_73(d),
    block_74 = analyze_block_74(d),
    block_75 = analyze_block_75(d)
  )
  
  results
}

# ---- seed.R ----

set.seed(42)

# ---- analyze_all.R ----

analyze_all()
