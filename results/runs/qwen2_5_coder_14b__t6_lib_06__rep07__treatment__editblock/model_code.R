# ---- make_data.R ----

make_data <- function() {
  n <- sample(10:50, size=1)
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rpois(n, lambda=3),
    x3 = rnorm(n, mean=10, sd=2),
    g = sample(c("A", "B"), size=n, replace=TRUE)
  )
  return(d)
}

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  return(mu_x1)
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
  median_x3 <- median(d$x3, na.rm = TRUE)
  return(median_x3)
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  return(IQR_x2)
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
  cor_x1_x2 <- cor(d$x1, d$x2)
  return(cor_x1_x2)
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
  cov_x3_g <- cov(d$x3, as.numeric(d$g))
  return(cov_x3_g)
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
  summary_x1 <- summary(d$x1)
  return(summary_x1)
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
  quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.75))
  return(quantile_x2)
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
  mad_x3 <- mad(d$x3, na.rm = TRUE)
  return(mad_x3)
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
  fivenum_g <- fivenum(as.numeric(d$g))
  return(fivenum_g)
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
  hist_x1 <- hist(d$x1, plot=FALSE)$counts
  return(hist_x1)
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
  table_g <- table(d$g)
  return(table_g)
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
  var_x2 <- var(d$x2)
  return(var_x2)
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
  range_g <- range(as.numeric(d$g))
  return(range_g)
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
  IQR_x3 <- IQR(d$x3, na.rm = TRUE)
  return(IQR_x3)
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
  cor_g_x2 <- cor(as.numeric(d$g), d$x2)
  return(cor_g_x2)
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  return(cnt)
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  return(IQR_x2)
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
  cor_x1_x3 <- cor(d$x1, d$x3)
  return(cor_x1_x3)
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
  cov_g_x3 <- cov(as.numeric(d$g), d$x3)
  return(cov_g_x3)
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
  summary_x2 <- summary(d$x2)
  return(summary_x2)
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
  quantile_g <- quantile(as.numeric(d$g), probs = c(0.25, 0.75))
  return(quantile_g)
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
  mad_x1 <- mad(d$x1)
  return(mad_x1)
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
  fivenum_x3 <- fivenum(d$x3, na.rm = TRUE)
  return(fivenum_x3)
}

# ---- analyze_block_31.R ----

analyze_block_31 <- function(d) {
  hist_g <- hist(as.numeric(d$g), plot=FALSE)$counts
  return(hist_g)
}

# ---- analyze_block_32.R ----

analyze_block_32 <- function(d) {
  table_x1 <- table(d$x1 > 0)
  return(table_x1)
}

# ---- analyze_block_33.R ----

analyze_block_33 <- function(d) {
  sd_g <- sd(as.numeric(d$g))
  return(sd_g)
}

# ---- analyze_block_34.R ----

analyze_block_34 <- function(d) {
  var_x1 <- var(d$x1)
  return(var_x1)
}

# ---- analyze_block_35.R ----

analyze_block_35 <- function(d) {
  range_x2 <- range(d$x2)
  return(range_x2)
}

# ---- analyze_block_36.R ----

analyze_block_36 <- function(d) {
  IQR_g <- IQR(as.numeric(d$g))
  return(IQR_g)
}

# ---- analyze_block_37.R ----

analyze_block_37 <- function(d) {
  cor_x2_g <- cor(d$x2, as.numeric(d$g))
  return(cor_x2_g)
}

# ---- analyze_block_38.R ----

analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

# ---- analyze_block_39.R ----

analyze_block_39 <- function(d) {
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

# ---- analyze_block_40.R ----

analyze_block_40 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_41.R ----

analyze_block_41 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_42.R ----

analyze_block_42 <- function(d) {
  IQR_x3 <- IQR(d$x3, na.rm = TRUE)
  return(IQR_x3)
}

# ---- analyze_block_43.R ----

analyze_block_43 <- function(d) {
  cor_g_x1 <- cor(as.numeric(d$g), d$x1)
  return(cor_g_x1)
}

# ---- analyze_block_44.R ----

analyze_block_44 <- function(d) {
  cnt <- sum(d$x2 > 0)
  return(cnt)
}

# ---- analyze_block_45.R ----

analyze_block_45 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_46.R ----

analyze_block_46 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_47.R ----

analyze_block_47 <- function(d) {
  range_x2 <- range(d$x2)
  return(range_x2)
}

# ---- analyze_block_48.R ----

analyze_block_48 <- function(d) {
  IQR_g <- IQR(as.numeric(d$g))
  return(IQR_g)
}

# ---- analyze_block_49.R ----

analyze_block_49 <- function(d) {
  cor_x1_g <- cor(d$x1, as.numeric(d$g))
  return(cor_x1_g)
}

# ---- analyze_block_50.R ----

analyze_block_50 <- function(d) {
  cnt <- sum(d$x3 > 0)
  return(cnt)
}

# ---- analyze_block_51.R ----

analyze_block_51 <- function(d) {
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

# ---- analyze_block_52.R ----

analyze_block_52 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_53.R ----

analyze_block_53 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_54.R ----

analyze_block_54 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  return(IQR_x2)
}

# ---- analyze_block_55.R ----

analyze_block_55 <- function(d) {
  cor_g_x3 <- cor(as.numeric(d$g), d$x3)
  return(cor_g_x3)
}

# ---- analyze_block_56.R ----

analyze_block_56 <- function(d) {
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

# ---- analyze_block_57.R ----

analyze_block_57 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_58.R ----

analyze_block_58 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_59.R ----

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
  return(z)
}

# ---- analyze_block_60.R ----

analyze_block_60 <- function(d) {
  range_x2 <- range(d$x2)
  return(range_x2)
}

# ---- analyze_block_61.R ----

analyze_block_61 <- function(d) {
  IQR_g <- IQR(as.numeric(d$g))
  return(IQR_g)
}

# ---- analyze_block_62.R ----

analyze_block_62 <- function(d) {
  cor_x1_g <- cor(d$x1, as.numeric(d$g))
  return(cor_x1_g)
}

# ---- analyze_block_63.R ----

analyze_block_63 <- function(d) {
  cnt <- sum(d$x2 > 0)
  return(cnt)
}

# ---- analyze_block_64.R ----

analyze_block_64 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_65.R ----

analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 65]
  return(cnt)
}

# ---- analyze_block_66.R ----

analyze_block_66 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_67.R ----

analyze_block_67 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_68.R ----

analyze_block_68 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  return(IQR_x2)
}

# ---- analyze_block_69.R ----

analyze_block_69 <- function(d) {
  cor_g_x1 <- cor(as.numeric(d$g), d$x1)
  return(cor_g_x1)
}

# ---- analyze_block_70.R ----

analyze_block_70 <- function(d) {
  cnt <- sum(d$x3 > 0)
  return(cnt)
}

# ---- analyze_block_71.R ----

analyze_block_71 <- function(d) {
  sd_x2 <- sd(d$x2)
  return(sd_x2)
}

# ---- analyze_block_72.R ----

analyze_block_72 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_73.R ----

analyze_block_73 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_74.R ----

analyze_block_74 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  return(IQR_x2)
}

# ---- analyze_block_75.R ----

analyze_block_75 <- function(d) {
  cor_g_x3 <- cor(as.numeric(d$g), d$x3)
  return(cor_g_x3)
}

# ---- analyze_block_76.R ----

analyze_block_76 <- function(d) {
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

# ---- analyze_block_77.R ----

analyze_block_77 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_78.R ----

analyze_block_78 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_79.R ----

analyze_block_79 <- function(d) {
  range_x2 <- range(d$x2)
  return(range_x2)
}

# ---- analyze_block_80.R ----

analyze_block_80 <- function(d) {
  IQR_g <- IQR(as.numeric(d$g))
  return(IQR_g)
}

# ---- analyze_block_81.R ----

analyze_block_81 <- function(d) {
  cor_x1_g <- cor(d$x1, as.numeric(d$g))
  return(cor_x1_g)
}

# ---- analyze_block_82.R ----

analyze_block_82 <- function(d) {
  cnt <- sum(d$x2 > 0)
  return(cnt)
}

# ---- analyze_block_83.R ----

analyze_block_83 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_84.R ----

analyze_block_84 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_85.R ----

analyze_block_85 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_86.R ----

analyze_block_86 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  return(IQR_x2)
}

# ---- analyze_block_87.R ----

analyze_block_87 <- function(d) {
  cor_g_x3 <- cor(as.numeric(d$g), d$x3)
  return(cor_g_x3)
}

# ---- analyze_block_88.R ----

analyze_block_88 <- function(d) {
  cnt <- sum(d$x1 > 0)
  return(cnt)
}

# ---- analyze_block_89.R ----

analyze_block_89 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_90.R ----

analyze_block_90 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_91.R ----

analyze_block_91 <- function(d) {
  range_x2 <- range(d$x2)
  return(range_x2)
}

# ---- analyze_block_92.R ----

analyze_block_92 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 92]
  return(mu)
}

# ---- analyze_block_93.R ----

analyze_block_93 <- function(d) {
  IQR_g <- IQR(as.numeric(d$g))
  return(IQR_g)
}

# ---- analyze_block_94.R ----

analyze_block_94 <- function(d) {
  cor_x1_g <- cor(d$x1, as.numeric(d$g))
  return(cor_x1_g)
}

# ---- analyze_block_95.R ----

analyze_block_95 <- function(d) {
  cnt <- sum(d$x2 > 0)
  return(cnt)
}

# ---- analyze_block_96.R ----

analyze_block_96 <- function(d) {
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  return(sd_x3)
}

# ---- analyze_block_97.R ----

analyze_block_97 <- function(d) {
  var_g <- var(as.numeric(d$g))
  return(var_g)
}

# ---- analyze_block_98.R ----

analyze_block_98 <- function(d) {
  range_x1 <- range(d$x1)
  return(range_x1)
}

# ---- analyze_block_99.R ----

analyze_block_99 <- function(d) {
  IQR_x2 <- IQR(d$x2)
  return(IQR_x2)
}

# ---- analyze_block_100.R ----

analyze_block_100 <- function(d) {
  cor_g_x3 <- cor(as.numeric(d$g), d$x3)
  return(cor_g_x3)
}
