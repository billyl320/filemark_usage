# ---- functions ----
make_data <- function() {
  n <- 200
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    x4 = sample(c(0, 1), n, replace = TRUE),
    y = 2*x1 + 0.5*x2 - x3 + 0.2*x4 + rnorm(n, sd = 0.5)
  )
  d$x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  return(d)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_5 <- function(d) {
  table(d$x4)
}

analyze_block_6 <- function(d) {
  mean(d$y[d$x4 == 1]) - mean(d$y[d$x4 == 0])
}

analyze_block_7 <- function(d) {
  summary(d$x3)
}

analyze_block_8 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_9 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_10 <- function(d) {
  d$x3_imputed <- ifelse(is.na(d$x3), mean(d$x3, na.rm = TRUE), d$x3)
  cor(d$x3_imputed, d$y)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 4]
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2, 4]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 4]
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[3, 4]
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2 + x4, data = d)
  summary(m)$coefficients[4, 4]
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2 + x4, data = d)
  summary(m)$r.squared
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2 + x4, data = d)
  anova(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$coefficients["x1:x2", 4]
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  summary(m)$r.squared
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2 + x4 + x1*x2, data = d)
  summary(m)$r.squared
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(m)$coefficients["x3", 4]
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(m)$r.squared
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2, data = d)
  summary(m)$r.squared
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3, data = d)
  summary(m)$r.squared
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3, data = d)
  summary(m)$r.squared
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4, data = d)
  summary(m)$r.squared
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4, data = d)
  summary(m)$r.squared
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4 + x3*x4, data = d)
  summary(m)$r.squared
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4 + x3*x4 + x1*x1, data = d)
  summary(m)$r.squared
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4 + x3*x4 + x2*x2, data = d)
  summary(m)$r.squared
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4 + x3*x4 + x3*x3, data = d)
  summary(m)$r.squared
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4 + x3*x4 + x4*x4, data = d)
  summary(m)$r.squared
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4 + x3*x4 + x1*x1 + x2*x2 + x3*x3 + x4*x4, data = d)
  summary(m)$r.squared
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1*x2 + x1*x3 + x2*x3 + x1*x4 + x2*x4 + x3*x4 + x1*x1 + x2*x2 + x3*x3 + x4*x4 + x1*x1*x1, data = d)
  summary(m)$r.squared
}

analyze_block_35 <- function(d) {
  cnt <- 0
  for (i in 1:100) {
    d_sample <- d[sample(1:nrow(d), 100), ]
    m <- lm(y ~ x1 + x2, data = d_sample)
    if (summary(m)$coefficients["x1", 4] > 0) {
      cnt <- cnt + 1
    }
  }
  cnt/100
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients["x1", 4]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients["x2", 4]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  summary(m)$coefficients["x1:x2", 4]
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  summary(m)$r.squared
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1*x2, data = d)
  anova(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Corrected code with fixes
cat("Block 1:\n")
print(analyze_block_1(d))

cat("Block 2:\n")
print(analyze_block_2(d))

cat("Block 3:\n")
print(analyze_block_3(d))

cat("Block 4:\n")
print(analyze_block_4(d))

cat("Block 5:\n")
print(analyze_block_5(d))

cat("Block 6:\n")
print(analyze_block_6(d))

cat("Block 7:\n")
print(analyze_block_7(d))

cat("Block 8:\n")
print(analyze_block_8(d))

cat("Block 9:\n")
print(analyze_block_9(d))

cat("Block 10:\n")
print(analyze_block_10(d))

cat("Block 11:\n")
print(analyze_block_11(d))

cat("Block 12:\n")
print(analyze_block_12(d))

cat("Block 13:\n")
print(analyze_block_13(d))

cat("Block 14:\n")
print(analyze_block_14(d))

cat("Block 15:\n")
print(analyze_block_15(d))

cat("Block 16:\n")
print(analyze_block_16(d))

cat("Block 17:\n")
print(analyze_block_17(d))

cat("Block 18:\n")
print(analyze_block_18(d))

cat("Block 19:\n")
print(analyze_block_19(d))

cat("Block 20:\n")
print(analyze_block_20(d))

cat("Block 21:\n")
print(analyze_block_21(d))

cat("Block 22:\n")
print(analyze_block_22(d))

cat("Block 23:\n")
print(analyze_block_23(d))

cat("Block 24:\n")
print(analyze_block_24(d))

cat("Block 25:\n")
print(analyze_block_25(d))

cat("Block 26:\n")
print(analyze_block_26(d))

cat("Block 27:\n")
print(analyze_block_27(d))

cat("Block 28:\n")
print(analyze_block_28(d))

cat("Block 29:\n")
print(analyze_block_29(d))

cat("Block 30:\n")
print(analyze_block_30(d))

cat("Block 31:\n")
print(analyze_block_31(d))

cat("Block 32:\n")
print(analyze_block_32(d))

cat("Block 33:\n")
print(analyze_block_33(d))

cat("Block 34:\n")
print(analyze_block_34(d))

cat("Block 35:\n")
print(analyze_block_35(d))

cat("Block 36:\n")
print(analyze_block_36(d))

cat("Block 37:\n")
print(analyze_block_37(d))

cat("Block 38:\n")
print(analyze_block_38(d))

cat("Block 39:\n")
print(analyze_block_39(d))

cat("Block 40:\n")
print(analyze_block_40(d))
