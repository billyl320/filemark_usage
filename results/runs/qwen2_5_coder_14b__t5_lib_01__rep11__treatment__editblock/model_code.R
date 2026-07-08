# ---- seed.R ----

set.seed(42)

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n, min = 0, max = 10)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  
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
  list(n_A = sum(d$g == "A"), n_B = sum(d$g == "B"))
}

analyze_block_4 <- function(d) {
  list(mean_y_given_A = mean(d$y[d$g == "A"]), mean_y_given_B = mean(d$y[d$g == "B"]))
}

analyze_block_5 <- function(d) {
  list(sd_y_given_A = sd(d$y[d$g == "A"]), sd_y_given_B = sd(d$y[d$g == "B"]))
}

analyze_block_6 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y), cor_x2_y = cor(d$x2, d$y))
}

analyze_block_7 <- function(d) {
  list(min_x1 = min(d$x1), max_x1 = max(d$x1))
}

analyze_block_8 <- function(d) {
  list(min_x2 = min(d$x2), max_x2 = max(d$x2))
}

analyze_block_9 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_10 <- function(d) {
  list(n_missing_x1 = sum(is.na(d$x1)), n_missing_x2 = sum(is.na(d$x2)))
}

analyze_block_11 <- function(d) {
  list(mean_x1_given_A = mean(d$x1[d$g == "A"]), mean_x1_given_B = mean(d$x1[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  list(mean_x2_given_A = mean(d$x2[d$g == "A"]), mean_x2_given_B = mean(d$x2[d$g == "B"]))
}

analyze_block_13 <- function(d) {
  list(sd_x1_given_A = sd(d$x1[d$g == "A"]), sd_x1_given_B = sd(d$x1[d$g == "B"]))
}

analyze_block_14 <- function(d) {
  list(sd_x2_given_A = sd(d$x2[d$g == "A"]), sd_x2_given_B = sd(d$x2[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 15]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_16 <- function(d) {
  cnt <- sum(d$x2 > 5)                 # [block 16]
  list(cnt_x2_greater_than_5 = cnt)
}

analyze_block_17 <- function(d) {
  mu_x1 <- mean(d$x1)                  # [block 17]
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 18]
  counts <- table(d$g)
  list(mean_y_by_group = gm, group_counts = counts)
}

analyze_block_19 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 19]
  list(z_x1 = z_x1)
}

analyze_block_20 <- function(d) {
  cnt <- sum(z_x1 > 1.5)               # [block 20]
  list(cnt_z_x1_greater_than_1_5 = cnt)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  summary(m)
}

analyze_block_22 <- function(d) {
  mu_x1 <- mean(d$x1)                  # [block 22]
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  counts <- table(d$g)
  list(mean_y_by_group = gm, group_counts = counts)
}

analyze_block_24 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 24]
  list(z_x1 = z_x1)
}

analyze_block_25 <- function(d) {
  cnt <- sum(z_x1 > 1.5)               # [block 25]
  list(cnt_z_x1_greater_than_1_5 = cnt)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  summary(m)
}

analyze_block_27 <- function(d) {
  mu_x1 <- mean(d$x1)                  # [block 27]
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 28]
  counts <- table(d$g)
  list(mean_y_by_group = gm, group_counts = counts)
}

analyze_block_29 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 29]
  list(z_x1 = z_x1)
}

analyze_block_30 <- function(d) {
  cnt <- sum(z_x1 > 1.5)               # [block 30]
  list(cnt_z_x1_greater_than_1_5 = cnt)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  summary(m)
}

analyze_block_32 <- function(d) {
  mu_x1 <- mean(d$x1)                  # [block 32]
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 33]
  counts <- table(d$g)
  list(mean_y_by_group = gm, group_counts = counts)
}

analyze_block_34 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 34]
  list(z_x1 = z_x1)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(cnt_x1_greater_than_1 = cnt)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  summary(m)
}

analyze_block_37 <- function(d) {
  mu_x1 <- mean(d$x1)                  # [block 37]
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  counts <- table(d$g)
  list(mean_y_by_group = gm, group_counts = counts)
}

analyze_block_39 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 39]
  list(z_x1 = z_x1)
}

analyze_block_40 <- function(d) {
  cnt <- sum(z_x1 > 1.5)               # [block 40]
  list(cnt_z_x1_greater_than_1_5 = cnt)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  summary(m)
}

analyze_block_42 <- function(d) {
  mu_x1 <- mean(d$x1)                  # [block 42]
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 43]
  counts <- table(d$g)
  list(mean_y_by_group = gm, group_counts = counts)
}

analyze_block_44 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 44]
  list(z_x1 = z_x1)
}

analyze_block_45 <- function(d) {
  cnt <- sum(z_x1 > 1.5)               # [block 45]
  list(cnt_z_x1_greater_than_1_5 = cnt)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  summary(m)
}

analyze_block_47 <- function(d) {
  mu_x1 <- mean(d$x1)                  # [block 47]
  sd_x1 <- sd(d$x1)
  list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(mean_y_by_group = gm, group_counts = counts)
}

analyze_block_49 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 49]
  list(z_x1 = z_x1)
}

analyze_block_50 <- function(d) {
  cnt <- sum(z_x1 > 1.5)               # [block 50]
  list(cnt_z_x1_greater_than_1_5 = cnt)
}

# ---- driver code ----

d <- make_data()

res <- list(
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
  block_50 = analyze_block_50(d)
)

# Print results
print(res)
