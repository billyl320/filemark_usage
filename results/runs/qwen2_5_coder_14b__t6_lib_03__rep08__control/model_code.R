# ---- data generation ----
make_data <- function() {
  n <- 100
  g <- sample(letters[1:4], size=n, replace=TRUE)
  x1 <- rnorm(n, mean=50, sd=10)
  x2 <- rnorm(n, mean=30, sd=5)
  e <- rnorm(n, mean=0, sd=5)
  y <- 2 + 0.5 * x1 + 0.3 * x2 + e
  data.frame(g=g, x1=x1, x2=x2, y=y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  mu_x1 <- mean(d$x1)
  sd_x1 <- sd(d$x1)
  list(mu_x1=mu_x1, sd_x1=sd_x1)
}

analyze_block_2 <- function(d) {
  range_y <- range(d$y)
  list(range_y=range_y)
}

analyze_block_3 <- function(d) {
  mu_g <- tapply(d$y, d$g, mean)
  list(mu_g=mu_g)
}

analyze_block_4 <- function(d) {
  sd_g <- tapply(d$y, d$g, sd)
  list(sd_g=sd_g)
}

analyze_block_5 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy=cor_xy)
}

analyze_block_6 <- function(d) {
  summary_y <- summary(d$y)
  list(summary_y=summary_y)
}

analyze_block_7 <- function(d) {
  mu_x2 <- mean(d$x2)
  sd_x2 <- sd(d$x2)
  list(mu_x2=mu_x2, sd_x2=sd_x2)
}

analyze_block_8 <- function(d) {
  range_x1 <- range(d$x1)
  list(range_x1=range_x1)
}

analyze_block_9 <- function(d) {
  mu_gx1 <- tapply(d$x1, d$g, mean)
  list(mu_gx1=mu_gx1)
}

analyze_block_10 <- function(d) {
  sd_gx1 <- tapply(d$x1, d$g, sd)
  list(sd_gx1=sd_gx1)
}

analyze_block_11 <- function(d) {
  cor_x1y <- cor(d$x1, d$y)
  list(cor_x1y=cor_x1y)
}

analyze_block_12 <- function(d) {
  summary_x1 <- summary(d$x1)
  list(summary_x1=summary_x1)
}

analyze_block_13 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_14 <- function(d) {
  range_x2 <- range(d$x2)
  list(range_x2=range_x2)
}

analyze_block_15 <- function(d) {
  mu_gx2 <- tapply(d$x2, d$g, mean)
  list(mu_gx2=mu_gx2)
}

analyze_block_16 <- function(d) {
  sd_gx2 <- tapply(d$x2, d$g, sd)
  list(sd_gx2=sd_gx2)
}

analyze_block_17 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x2y=cor_x2y)
}

analyze_block_18 <- function(d) {
  summary_x2 <- summary(d$x2)
  list(summary_x2=summary_x2)
}

analyze_block_19 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_20 <- function(d) {
  range_y <- range(d$y)
  list(range_y=range_y)
}

analyze_block_21 <- function(d) {
  mu_gy <- tapply(d$y, d$g, mean)
  list(mu_gy=mu_gy)
}

analyze_block_22 <- function(d) {
  sd_gy <- tapply(d$y, d$g, sd)
  list(sd_gy=sd_gy)
}

analyze_block_23 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy=cor_xy)
}

analyze_block_24 <- function(d) {
  summary_y <- summary(d$y)
  list(summary_y=summary_y)
}

analyze_block_25 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_26 <- function(d) {
  range_x1 <- range(d$x1)
  list(range_x1=range_x1)
}

analyze_block_27 <- function(d) {
  mu_gx1 <- tapply(d$x1, d$g, mean)
  list(mu_gx1=mu_gx1)
}

analyze_block_28 <- function(d) {
  sd_gx1 <- tapply(d$x1, d$g, sd)
  list(sd_gx1=sd_gx1)
}

analyze_block_29 <- function(d) {
  cor_x1y <- cor(d$x1, d$y)
  list(cor_x1y=cor_x1y)
}

analyze_block_30 <- function(d) {
  summary_x1 <- summary(d$x1)
  list(summary_x1=summary_x1)
}

analyze_block_31 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_32 <- function(d) {
  range_x2 <- range(d$x2)
  list(range_x2=range_x2)
}

analyze_block_33 <- function(d) {
  mu_gx2 <- tapply(d$x2, d$g, mean)
  list(mu_gx2=mu_gx2)
}

analyze_block_34 <- function(d) {
  sd_gx2 <- tapply(d$x2, d$g, sd)
  list(sd_gx2=sd_gx2)
}

analyze_block_35 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x2y=cor_x2y)
}

analyze_block_36 <- function(d) {
  summary_x2 <- summary(d$x2)
  list(summary_x2=summary_x2)
}

analyze_block_37 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_38 <- function(d) {
  range_y <- range(d$y)
  list(range_y=range_y)
}

analyze_block_39 <- function(d) {
  mu_gy <- tapply(d$y, d$g, mean)
  list(mu_gy=mu_gy)
}

analyze_block_40 <- function(d) {
  sd_gy <- tapply(d$y, d$g, sd)
  list(sd_gy=sd_gy)
}

analyze_block_41 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy=cor_xy)
}

analyze_block_42 <- function(d) {
  summary_y <- summary(d$y)
  list(summary_y=summary_y)
}

analyze_block_43 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_44 <- function(d) {
  range_x1 <- range(d$x1)
  list(range_x1=range_x1)
}

analyze_block_45 <- function(d) {
  mu_gx1 <- tapply(d$x1, d$g, mean)
  list(mu_gx1=mu_gx1)
}

analyze_block_46 <- function(d) {
  sd_gx1 <- tapply(d$x1, d$g, sd)
  list(sd_gx1=sd_gx1)
}

analyze_block_47 <- function(d) {
  cor_x1y <- cor(d$x1, d$y)
  list(cor_x1y=cor_x1y)
}

analyze_block_48 <- function(d) {
  summary_x1 <- summary(d$x1)
  list(summary_x1=summary_x1)
}

analyze_block_49 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_50 <- function(d) {
  range_x2 <- range(d$x2)
  list(range_x2=range_x2)
}

analyze_block_51 <- function(d) {
  mu_gx2 <- tapply(d$x2, d$g, mean)
  list(mu_gx2=mu_gx2)
}

analyze_block_52 <- function(d) {
  sd_gx2 <- tapply(d$x2, d$g, sd)
  list(sd_gx2=sd_gx2)
}

analyze_block_53 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x2y=cor_x2y)
}

analyze_block_54 <- function(d) {
  summary_x2 <- summary(d$x2)
  list(summary_x2=summary_x2)
}

analyze_block_55 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_56 <- function(d) {
  range_y <- range(d$y)
  list(range_y=range_y)
}

analyze_block_57 <- function(d) {
  mu_gy <- tapply(d$y, d$g, mean)
  list(mu_gy=mu_gy)
}

analyze_block_58 <- function(d) {
  sd_gy <- tapply(d$y, d$g, sd)
  list(sd_gy=sd_gy)
}

analyze_block_59 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy=cor_xy)
}

analyze_block_60 <- function(d) {
  summary_y <- summary(d$y)
  list(summary_y=summary_y)
}

analyze_block_61 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_62 <- function(d) {
  range_x1 <- range(d$x1)
  list(range_x1=range_x1)
}

analyze_block_63 <- function(d) {
  mu_gx1 <- tapply(d$x1, d$g, mean)
  list(mu_gx1=mu_gx1)
}

analyze_block_64 <- function(d) {
  sd_gx1 <- tapply(d$x1, d$g, sd)
  list(sd_gx1=sd_gx1)
}

analyze_block_65 <- function(d) {
  cor_x1y <- cor(d$x1, d$y)
  list(cor_x1y=cor_x1y)
}

analyze_block_66 <- function(d) {
  summary_x1 <- summary(d$x1)
  list(summary_x1=summary_x1)
}

analyze_block_67 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_68 <- function(d) {
  range_x2 <- range(d$x2)
  list(range_x2=range_x2)
}

analyze_block_69 <- function(d) {
  mu_gx2 <- tapply(d$x2, d$g, mean)
  list(mu_gx2=mu_gx2)
}

analyze_block_70 <- function(d) {
  sd_gx2 <- tapply(d$x2, d$g, sd)
  list(sd_gx2=sd_gx2)
}

analyze_block_71 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x2y=cor_x2y)
}

analyze_block_72 <- function(d) {
  summary_x2 <- summary(d$x2)
  list(summary_x2=summary_x2)
}

analyze_block_73 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_74 <- function(d) {
  range_y <- range(d$y)
  list(range_y=range_y)
}

analyze_block_75 <- function(d) {
  mu_gy <- tapply(d$y, d$g, mean)
  list(mu_gy=mu_gy)
}

analyze_block_76 <- function(d) {
  sd_gy <- tapply(d$y, d$g, sd)
  list(sd_gy=sd_gy)
}

analyze_block_77 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy=cor_xy)
}

analyze_block_78 <- function(d) {
  summary_y <- summary(d$y)
  list(summary_y=summary_y)
}

analyze_block_79 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_80 <- function(d) {
  range_x1 <- range(d$x1)
  list(range_x1=range_x1)
}

analyze_block_81 <- function(d) {
  mu_gx1 <- tapply(d$x1, d$g, mean)
  list(mu_gx1=mu_gx1)
}

analyze_block_82 <- function(d) {
  sd_gx1 <- tapply(d$x1, d$g, sd)
  list(sd_gx1=sd_gx1)
}

analyze_block_83 <- function(d) {
  cor_x1y <- cor(d$x1, d$y)
  list(cor_x1y=cor_x1y)
}

analyze_block_84 <- function(d) {
  summary_x1 <- summary(d$x1)
  list(summary_x1=summary_x1)
}

analyze_block_85 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_86 <- function(d) {
  range_x2 <- range(d$x2)
  list(range_x2=range_x2)
}

analyze_block_87 <- function(d) {
  mu_gx2 <- tapply(d$x2, d$g, mean)
  list(mu_gx2=mu_gx2)
}

analyze_block_88 <- function(d) {
  sd_gx2 <- tapply(d$x2, d$g, sd)
  list(sd_gx2=sd_gx2)
}

analyze_block_89 <- function(d) {
  cor_x2y <- cor(d$x2, d$y)
  list(cor_x2y=cor_x2y)
}

analyze_block_90 <- function(d) {
  summary_x2 <- summary(d$x2)
  list(summary_x2=summary_x2)
}

analyze_block_91 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_92 <- function(d) {
  range_y <- range(d$y)
  list(range_y=range_y)
}

analyze_block_93 <- function(d) {
  mu_gy <- tapply(d$y, d$g, mean)
  list(mu_gy=mu_gy)
}

analyze_block_94 <- function(d) {
  sd_gy <- tapply(d$y, d$g, sd)
  list(sd_gy=sd_gy)
}

analyze_block_95 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy=cor_xy)
}

analyze_block_96 <- function(d) {
  summary_y <- summary(d$y)
  list(summary_y=summary_y)
}

analyze_block_97 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  list(mu_x3=mu_x3, sd_x3=sd_x3)
}

analyze_block_98 <- function(d) {
  range_x1 <- range(d$x1)
  list(range_x1=range_x1)
}

analyze_block_99 <- function(d) {
  mu_gx1 <- tapply(d$x1, d$g, mean)
  list(mu_gx1=mu_gx1)
}

analyze_block_100 <- function(d) {
  sd_gx1 <- tapply(d$x1, d$g, sd)
  list(sd_gx1=sd_gx1)
}

# Example usage
data <- make_data()
result <- analyze_data(data)
print(result)
