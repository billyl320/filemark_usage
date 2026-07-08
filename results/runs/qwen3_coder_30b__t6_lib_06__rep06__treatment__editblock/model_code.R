Here's the corrected version of your code with the requested changes applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), p = ncol(d))
}

analyze_block_2 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_3 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2))
}

analyze_block_5 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3))
}

analyze_block_6 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3))
}

analyze_block_7 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3))
}

analyze_block_8 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4))
}

analyze_block_9 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4))
}

analyze_block_10 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4))
}

analyze_block_11 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5))
}

analyze_block_12 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5))
}

analyze_block_13 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5))
}

analyze_block_14 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6))
}

analyze_block_15 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6))
}

analyze_block_16 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6))
}

analyze_block_17 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7))
}

analyze_block_18 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7))
}

analyze_block_19 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7))
}

analyze_block_20 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8))
}

analyze_block_21 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8))
}

analyze_block_22 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8))
}

analyze_block_23 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9))
}

analyze_block_24 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9))
}

analyze_block_25 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9))
}

analyze_block_26 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10))
}

analyze_block_27 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10))
}

analyze_block_28 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10))
}

analyze_block_29 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11))
}

analyze_block_30 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11))
}

analyze_block_31 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11))
}

analyze_block_32 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12))
}

analyze_block_33 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12))
}

analyze_block_34 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12))
}

analyze_block_35 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13))
}

analyze_block_36 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13))
}

analyze_block_37 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13))
}

analyze_block_38 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14))
}

analyze_block_39 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14))
}

analyze_block_40 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14))
}

analyze_block_41 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15))
}

analyze_block_42 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14), sd_x15 = sd(d$x15))
}

analyze_block_43 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14), cor_xl = cor(d$x1, d$x15))
}

analyze_block_44 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15), mean_x16 = mean(d$x16))
}

analyze_block_45 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14), sd_x15 = sd(d$x15), sd_x16 = sd(d$x16))
}

analyze_block_46 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14), cor_xl = cor(d$x1, d$x15), cor_xk = cor(d$x1, d$x16))
}

analyze_block_47 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15), mean_x16 = mean(d$x16), mean_x17 = mean(d$x17))
}

analyze_block_48 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14), sd_x15 = sd(d$x15), sd_x16 = sd(d$x16), sd_x17 = sd(d$x17))
}

analyze_block_49 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14), cor_xl = cor(d$x1, d$x15), cor_xk = cor(d$x1, d$x16), cor_xj = cor(d$x1, d$x17))
}

analyze_block_50 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15), mean_x16 = mean(d$x16), mean_x17 = mean(d$x17), mean_x18 = mean(d$x18))
}

analyze_block_51 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14), sd_x15 = sd(d$x15), sd_x16 = sd(d$x16), sd_x17 = sd(d$x17), sd_x18 = sd(d$x18))
}

analyze_block_52 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14), cor_xl = cor(d$x1, d$x15), cor_xk = cor(d$x1, d$x16), cor_xj = cor(d$x1, d$x17), cor_xi = cor(d$x1, d$x18))
}

analyze_block_53 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15), mean_x16 = mean(d$x16), mean_x17 = mean(d$x17), mean_x18 = mean(d$x18), mean_x19 = mean(d$x19))
}

analyze_block_54 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14), sd_x15 = sd(d$x15), sd_x16 = sd(d$x16), sd_x17 = sd(d$x17), sd_x18 = sd(d$x18), sd_x19 = sd(d$x19))
}

analyze_block_55 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14), cor_xl = cor(d$x1, d$x15), cor_xk = cor(d$x1, d$x16), cor_xj = cor(d$x1, d$x17), cor_xi = cor(d$x1, d$x18), cor_xh = cor(d$x1, d$x19))
}

analyze_block_56 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15), mean_x16 = mean(d$x16), mean_x17 = mean(d$x17), mean_x18 = mean(d$x18), mean_x19 = mean(d$x19), mean_x20 = mean(d$x20))
}

analyze_block_57 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14), sd_x15 = sd(d$x15), sd_x16 = sd(d$x16), sd_x17 = sd(d$x17), sd_x18 = sd(d$x18), sd_x19 = sd(d$x19), sd_x20 = sd(d$x20))
}

analyze_block_58 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14), cor_xl = cor(d$x1, d$x15), cor_xk = cor(d$x1, d$x16), cor_xj = cor(d$x1, d$x17), cor_xi = cor(d$x1, d$x18), cor_xh = cor(d$x1, d$x19), cor_xg = cor(d$x1, d$x20))
}

analyze_block_59 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15), mean_x16 = mean(d$x16), mean_x17 = mean(d$x17), mean_x18 = mean(d$x18), mean_x19 = mean(d$x19), mean_x20 = mean(d$x20), mean_x21 = mean(d$x21))
}

analyze_block_60 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2), sd_x3 = sd(d$x3), sd_x4 = sd(d$x4), sd_x5 = sd(d$x5), sd_x6 = sd(d$x6), sd_x7 = sd(d$x7), sd_x8 = sd(d$x8), sd_x9 = sd(d$x9), sd_x10 = sd(d$x10), sd_x11 = sd(d$x11), sd_x12 = sd(d$x12), sd_x13 = sd(d$x13), sd_x14 = sd(d$x14), sd_x15 = sd(d$x15), sd_x16 = sd(d$x16), sd_x17 = sd(d$x17), sd_x18 = sd(d$x18), sd_x19 = sd(d$x19), sd_x20 = sd(d$x20), sd_x21 = sd(d$x21))
}

analyze_block_61 <- function(d) {
  list(cor_xy = cor(d$x1, d$x2), cor_xz = cor(d$x1, d$x3), cor_xw = cor(d$x1, d$x4), cor_xv = cor(d$x1, d$x5), cor_xu = cor(d$x1, d$x6), cor_xt = cor(d$x1, d$x7), cor_xs = cor(d$x1, d$x8), cor_xr = cor(d$x1, d$x9), cor_xq = cor(d$x1, d$x10), cor_xp = cor(d$x1, d$x11), cor_xo = cor(d$x1, d$x12), cor_xn = cor(d$x1, d$x13), cor_xm = cor(d$x1, d$x14), cor_xl = cor(d$x1, d$x15), cor_xk = cor(d$x1, d$x16), cor_xj = cor(d$x1, d$x17), cor_xi = cor(d$x1, d$x18), cor_xh = cor(d$x1, d$x19), cor_xg = cor(d$x1, d$x20), cor_xf = cor(d$x1, d$x21))
}

analyze_block_62 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3), mean_x4 = mean(d$x4), mean_x5 = mean(d$x5), mean_x6 = mean(d$x6), mean_x7 = mean(d$x7), mean_x8 = mean(d$x8), mean_x9 = mean(d$x9), mean_x10 = mean(d$x10), mean_x11 = mean(d$x11), mean_x12 = mean(d$x12), mean_x13 = mean(d$x13), mean_x14 = mean(d$x14), mean_x15 = mean(d$x15), mean_x16
