# ---- make_data ----
make_data <- function() {
  n <- sample(100:500, 1)
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rpois(n, lambda = 3)
  x3 <- runif(n, min = 0, max = 100)
  y <- 2 * x1 + 3 * x2 - x3 + rnorm(n, mean = 0, sd = 5)
  g <- sample(letters[1:4], n, replace = TRUE)
  data.frame(x1 = x1, x2 = x2, x3 = x3, y = y, g = g)
}

# ---- analyze_block_1 ----
analyze_block_1 <- function(d) {
  # Your code for block 1
}

# ---- analyze_block_2 ----
analyze_block_2 <- function(d) {
  # Your code for block 2
}

# ---- analyze_block_3 ----
analyze_block_3 <- function(d) {
  # Your code for block 3
}

# ---- analyze_block_4 ----
analyze_block_4 <- function(d) {
  # Your code for block 4
}

# ---- analyze_block_5 ----
analyze_block_5 <- function(d) {
  # Your code for block 5
}

# ---- analyze_block_6 ----
analyze_block_6 <- function(d) {
  # Your code for block 6
}

# ---- analyze_block_7 ----
analyze_block_7 <- function(d) {
  # Your code for block 7
}

# ---- analyze_block_8 ----
analyze_block_8 <- function(d) {
  # Your code for block 8
}

# ---- analyze_block_9 ----
analyze_block_9 <- function(d) {
  # Your code for block 9
}

# ---- analyze_block_10 ----
analyze_block_10 <- function(d) {
  # Your code for block 10
}

# ---- analyze_block_11 ----
analyze_block_11 <- function(d) {
  # Your code for block 11
}

# ---- analyze_block_12 ----
analyze_block_12 <- function(d) {
  # Your code for block 12
}

# ---- analyze_block_13 ----
analyze_block_13 <- function(d) {
  # Your code for block 13
}

# ---- analyze_block_14 ----
analyze_block_14 <- function(d) {
  # Your code for block 14
}

# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 15]
  list(count = cnt)
}

# ---- analyze_block_16 ----
analyze_block_16 <- function(d) {
  # Your code for block 16
}

# ---- analyze_block_17 ----
analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)        # [block 17]
  list(mean_x3 = mu)
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 18]
  list(group_means = gm)
}

# ---- analyze_block_19 ----
analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 19]
  list(z_scores = z)
}

# ---- analyze_block_20 ----
analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 20]
  list(count = cnt)
}

# ---- analyze_block_21 ----
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 21]
  summary(m)
}

# ---- analyze_block_22 ----
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 22]
  list(count = cnt)
}

# ---- analyze_block_23 ----
analyze_block_23 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 23]
  list(group_means = gm)
}

# ---- analyze_block_24 ----
analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 24]
  list(z_scores = z)
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 25]
  list(count = cnt)
}

# ---- analyze_block_26 ----
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 26]
  summary(m)
}

# ---- analyze_block_27 ----
analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 27]
  list(count = cnt)
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 28]
  list(group_means = gm)
}

# ---- analyze_block_29 ----
analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 29]
  list(z_scores = z)
}

# ---- analyze_block_30 ----
analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 30]
  list(count = cnt)
}

# ---- analyze_block_31 ----
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 31]
  summary(m)
}

# ---- analyze_block_32 ----
analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 32]
  list(count = cnt)
}

# ---- analyze_block_33 ----
analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 33]
  list(group_means = gm)
}

# ---- analyze_block_34 ----
analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 34]
  list(z_scores = z)
}

# ---- analyze_block_35 ----
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(count = cnt)
}

# ---- analyze_block_36 ----
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 36]
  summary(m)
}

# ---- analyze_block_37 ----
analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 37]
  list(count = cnt)
}

# ---- analyze_block_38 ----
analyze_block_38 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 38]
  list(group_means = gm)
}

# ---- analyze_block_39 ----
analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 39]
  list(z_scores = z)
}

# ---- analyze_block_40 ----
analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 40]
  list(count = cnt)
}

# ---- analyze_block_41 ----
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 41]
  summary(m)
}

# ---- analyze_block_42 ----
analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 42]
  list(count = cnt)
}

# ---- analyze_block_43 ----
analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 43]
  list(group_means = gm)
}

# ---- analyze_block_44 ----
analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 44]
  list(z_scores = z)
}

# ---- analyze_block_45 ----
analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 45]
  list(count = cnt)
}

# ---- analyze_block_46 ----
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)        # [block 46]
  summary(m)
}

# ---- analyze_block_47 ----
analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 47]
  list(count = cnt)
}

# ---- analyze_block_48 ----
analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  list(group_means = gm)
}

# ---- driver code ----
set.seed(123)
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
print(res_list)
