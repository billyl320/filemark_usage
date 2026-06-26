# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 2)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_5 <- function(d) {
  list(cor_x2y = cor(d$x2, d$y))
}

analyze_block_6 <- function(d) {
  list(mean_gA_y = mean(d$y[d$g == "A"]), mean_gB_y = mean(d$y[d$g == "B"]))
}

analyze_block_7 <- function(d) {
  list(sd_gA_y = sd(d$y[d$g == "A"]), sd_gB_y = sd(d$y[d$g == "B"]))
}

analyze_block_8 <- function(d) {
  list(cor_x1x2 = cor(d$x1, d$x2))
}

analyze_block_9 <- function(d) {
  list(mean_x1_gA = mean(d$x1[d$g == "A"]), mean_x1_gB = mean(d$x1[d$g == "B"]))
}

analyze_block_10 <- function(d) {
  list(sd_x1_gA = sd(d$x1[d$g == "A"]), sd_x1_gB = sd(d$x1[d$g == "B"]))
}

analyze_block_11 <- function(d) {
  list(mean_x2_gA = mean(d$x2[d$g == "A"]), mean_x2_gB = mean(d$x2[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  list(sd_x2_gA = sd(d$x2[d$g == "A"]), sd_x2_gB = sd(d$x2[d$g == "B"]))
}

analyze_block_13 <- function(d) {
  list(mean_y_gA = mean(d$y[d$g == "A"]), mean_y_gB = mean(d$y[d$g == "B"]))
}

analyze_block_14 <- function(d) {
  list(sd_y_gA = sd(d$y[d$g == "A"]), sd_y_gB = sd(d$y[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 15]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_16 <- function(d) {
  cnt <- sum(d$x2 > 1)                 # [block 16]
  list(cnt_x2_gt_1 = cnt)
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)        # [block 17]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 18]
  counts <- table(d$g)
  list(mean_y_by_g = gm, group_counts = counts)
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 19]
  list(z_x1 = z)
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)         # [block 21]
  summary(m)$coefficients
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 22]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu, sd_x3 = sd)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  counts <- table(d$g)
  list(mean_y_by_g = gm, group_counts = counts)
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 24]
  list(z_x1 = z)
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 25]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)         # [block 26]
  summary(m)$coefficients
}

analyze_block_27 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 27]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu, sd_x3 = sd)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 28]
  counts <- table(d$g)
  list(mean_y_by_g = gm, group_counts = counts)
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 29]
  list(z_x1 = z)
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 30]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)         # [block 31]
  summary(m)$coefficients
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 32]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu, sd_x3 = sd)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 33]
  counts <- table(d$g)
  list(mean_y_by_g = gm, group_counts = counts)
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 34]
  list(z_x1 = z)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)         # [block 36]
  summary(m)$coefficients
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 37]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu, sd_x3 = sd)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  counts <- table(d$g)
  list(mean_y_by_g = gm, group_counts = counts)
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 39]
  list(z_x1 = z)
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 40]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)         # [block 41]
  summary(m)$coefficients
}

analyze_block_42 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 42]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu, sd_x3 = sd)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 43]
  counts <- table(d$g)
  list(mean_y_by_g = gm, group_counts = counts)
}

analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 44]
  list(z_x1 = z)
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 45]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)         # [block 46]
  summary(m)$coefficients
}

analyze_block_47 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 47]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu_x3 = mu, sd_x3 = sd)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(mean_y_by_g = gm, group_counts = counts)
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 49]
  list(z_x1 = z)
}

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 50]
  list(cnt_x1_gt_1 = cnt)
}

# ---- main execution ----
set.seed(123)
data <- make_data()

results <- list(
  block1 = analyze_block_1(data),
  block2 = analyze_block_2(data),
  block3 = analyze_block_3(data),
  block4 = analyze_block_4(data),
  block5 = analyze_block_5(data),
  block6 = analyze_block_6(data),
  block7 = analyze_block_7(data),
  block8 = analyze_block_8(data),
  block9 = analyze_block_9(data),
  block10 = analyze_block_10(data),
  block11 = analyze_block_11(data),
  block12 = analyze_block_12(data),
  block13 = analyze_block_13(data),
  block14 = analyze_block_14(data),
  block15 = analyze_block_15(data),
  block16 = analyze_block_16(data),
  block17 = analyze_block_17(data),
  block18 = analyze_block_18(data),
  block19 = analyze_block_19(data),
  block20 = analyze_block_20(data),
  block21 = analyze_block_21(data),
  block22 = analyze_block_22(data),
  block23 = analyze_block_23(data),
  block24 = analyze_block_24(data),
  block25 = analyze_block_25(data),
  block26 = analyze_block_26(data),
  block27 = analyze_block_27(data),
  block28 = analyze_block_28(data),
  block29 = analyze_block_29(data),
  block30 = analyze_block_30(data),
  block31 = analyze_block_31(data),
  block32 = analyze_block_32(data),
  block33 = analyze_block_33(data),
  block34 = analyze_block_34(data),
  block35 = analyze_block_35(data),
  block36 = analyze_block_36(data),
  block37 = analyze_block_37(data),
  block38 = analyze_block_38(data),
  block39 = analyze_block_39(data),
  block40 = analyze_block_40(data),
  block41 = analyze_block_41(data),
  block42 = analyze_block_42(data),
  block43 = analyze_block_43(data),
  block44 = analyze_block_44(data),
  block45 = analyze_block_45(data),
  block46 = analyze_block_46(data),
  block47 = analyze_block_47(data),
  block48 = analyze_block_48(data),
  block49 = analyze_block_49(data),
  block50 = analyze_block_50(data)
)

# Print results
print(results)
