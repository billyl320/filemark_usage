# ---- data generation ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n, mean = 5, sd = 2)
  x2 <- rnorm(n, mean = 3, sd = 1.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 + 0.5 * x1 - 0.3 * x2 + ifelse(g == "A", 1, -1) + rnorm(n, sd = 1)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_3 <- function(d) {
  list(min_y = min(d$y), max_y = max(d$y))
}

analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_5 <- function(d) {
  list(mean_gA = mean(d$y[d$g == "A"]), mean_gB = mean(d$y[d$g == "B"]))
}

analyze_block_6 <- function(d) {
  list(sd_gA = sd(d$y[d$g == "A"]), sd_gB = sd(d$y[d$g == "B"]))
}

analyze_block_7 <- function(d) {
  list(n_gA = sum(d$g == "A"), n_gB = sum(d$g == "B"))
}

analyze_block_8 <- function(d) {
  list(mean_x1_gA = mean(d$x1[d$g == "A"]), mean_x1_gB = mean(d$x1[d$g == "B"]))
}

analyze_block_9 <- function(d) {
  list(sd_x1_gA = sd(d$x1[d$g == "A"]), sd_x1_gB = sd(d$x1[d$g == "B"]))
}

analyze_block_10 <- function(d) {
  list(mean_x2_gA = mean(d$x2[d$g == "A"]), mean_x2_gB = mean(d$x2[d$g == "B"]))
}

analyze_block_11 <- function(d) {
  list(sd_x2_gA = sd(d$x2[d$g == "A"]), sd_x2_gB = sd(d$x2[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  list(cor_xy_gA = cor(d$x1[d$g == "A"], d$y[d$g == "A"])), 
       cor_xy_gB = cor(d$x1[d$g == "B"], d$y[d$g == "B"]))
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
  mu <- mean(d$x1, na.rm = TRUE)       # [block 17]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 18]
  counts <- table(d$g)
  list(mean_y_by_g = gm, count_by_g = counts)
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 19]
  list(z_x1 = z)
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  summary(m)$coefficients
}

analyze_block_22 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)       # [block 22]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  counts <- table(d$g)
  list(mean_y_by_g = gm, count_by_g = counts)
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 24]
  list(z_x1 = z)
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 25]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  summary(m)$coefficients
}

analyze_block_27 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)       # [block 27]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 28]
  counts <- table(d$g)
  list(mean_y_by_g = gm, count_by_g = counts)
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 29]
  list(z_x1 = z)
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 30]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  summary(m)$coefficients
}

analyze_block_32 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)       # [block 32]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 33]
  counts <- table(d$g)
  list(mean_y_by_g = gm, count_by_g = counts)
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 34]
  list(z_x1 = z)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  summary(m)$coefficients
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)       # [block 37]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  counts <- table(d$g)
  list(mean_y_by_g = gm, count_by_g = counts)
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 39]
  list(z_x1 = z)
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 40]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  summary(m)$coefficients
}

analyze_block_42 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)       # [block 42]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 43]
  counts <- table(d$g)
  list(mean_y_by_g = gm, count_by_g = counts)
}

analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 44]
  list(z_x1 = z)
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 45]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  summary(m)$coefficients
}

analyze_block_47 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)       # [block 47]
  sd <- sd(d$x1, na.rm = TRUE)
  list(mu_x1 = mu, sd_x1 = sd)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(mean_y_by_g = gm, count_by_g = counts)
}

# ---- driver code ----
d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d)
)

# Print results
lapply(res_list, print)
