<unused1102>```r
# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 3*x2 - 1*x3 + rnorm(n)
  d <- data.frame(y = y, x1 = x1, x2 = x2, x3 = x3)
  return(d)
}

analyze_block_1 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_2 <- function(d) {
  return(summary(lm(y ~ x2, data = d)))
}

analyze_block_3 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_4 <- function(d) {
  return(summary(lm(y ~ x1 * x2, data = d)))
}

analyze_block_5 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x1*x2, data = d)))
}

analyze_block_6 <- function(d) {
  return(cor(d$x1, d$x2))
}

analyze_block_7 <- function(d) {
  return(cor(d$x1, d$y))
}

analyze_block_8 <- function(d) {
  return(cor(d$x2, d$y))
}

analyze_block_9 <- function(d) {
  return(summary(lm(y ~ x3, data = d)))
}

analyze_block_10 <- function(d) {
  return(summary(lm(y ~ x1 + x3, data = d)))
}

analyze_block_11 <- function(d) {
  return(summary(lm(y ~ x2 + x3, data = d)))
}

analyze_block_12 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_13 <- function(d) {
  return(summary(lm(y ~ x1 * x3, data = d)))
}

analyze_block_14 <- function(d) {
  return(summary(lm(y ~ x2 * x3, data = d)))
}

analyze_block_15 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x1*x3 + x2*x3, data = d)))
}

analyze_block_16 <- function(d) {
  return(sd(d$y))
}

analyze_block_17 <- function(d) {
  return(quantile(d$y, probs = c(0.25, 0.5, 0.75)))
}

analyze_block_18 <- function(d) {
  return(hist(d$y, breaks = 10))
}

analyze_block_19 <- function(d) {
  return(plot(d$x1, d$y))
}

analyze_block_20 <- function(d) {
  return(plot(d$x2, d$y))
}

analyze_block_21 <- function(d) {
  return(plot(d$x1, d$x2))
}

analyze_block_22 <- function(d) {
  return(plot(d$x1, d$x3))
}

analyze_block_23 <- function(d) {
  return(plot(d$x2, d$x3))
}

analyze_block_24 <- function(d) {
  return(boxplot(d$y ~ d$x1))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
  sdz <- sd(z)
  mnz <- mean(z)
  return(c(sdz = sdz, mnz = mnz))
}

analyze_block_26 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_27 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_28 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_29 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d)))
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
  sdz <- sd(z)
  mnz <- mean(z)
  return(c(sdz = sdz, mnz = mnz))
}

analyze_block_31 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_32 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_33 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_34 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d)))
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
  sdz <- sd(z)
  mnz <- mean(z)
  return(c(sdz = sdz, mnz = mnz))
}

analyze_block_36 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_37 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_38 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_39 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d)))
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
  sdz <- sd(z)
  mnz <- mean(z)
  return(c(sdz = sdz, mnz = mnz))
}

analyze_block_41 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_42 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_43 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_44 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d)))
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
  sdz <- sd(z)
  mnz <- mean(z)
  return(c(sdz = sdz, mnz = mnz))
}

analyze_block_46 <- function(d) {
  return(summary(lm(y ~ x1, data = d)))
}

analyze_block_47 <- function(d) {
  return(summary(lm(y ~ x1 + x2, data = d)))
}

analyze_block_48 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3, data = d)))
}

analyze_block_49 <- function(d) {
  return(summary(lm(y ~ x1 + x2 + x3 + x1*x2, data = d)))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.
  sdz <- sd(z)
  mnz <- mean(z)
  return(c(sdz = sdz, mnz = mnz))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Block 1
res1 <- analyze_block_1(d)
print("Block 1:")
print(res1)

# Block 2
res2 <- analyze_block_2(d)
print("Block 2:")
print(res2)

# Block 3
res3 <- analyze_block_3(d)
print("Block 3:")
print(res3)

# Block 4
res4 <- analyze_block_4(d)
print("Block 4:")
print(res4)

# Block 5
res5 <- analyze_block_5(d)
print("Block 5:")
print(res5)

# Block 6
res6 <- analyze_block_6(d)
print("Block 6:")
print(res6)

# Block 7
res7 <- analyze_block_7(d)
print("Block 7:")
print(res7)

# Block 8
res8 <- analyze_block_8(d)
print("Block 8:")
print(res8)

# Block 9
res9 <- analyze_block_9(d)
print("Block 9:")
print(res9)

# Block 10
res10 <- analyze_block_10(d)
print("Block 10:")
print(res10)

# Block 11
res11 <- analyze_block_11(d)
print("Block 11:")
print(res11)

# Block 12
res12 <- analyze_block_12(d)
print("Block 12:")
print(res12)

# Block 13
res13 <- analyze_block_13(d)
print("Block 13:")
print(res13)

# Block 14
res14 <- analyze_block_14(d)
print("Block 14:")
print(res14)

# Block 15
res15 <- analyze_block_15(d)
print("Block 15:")
print(res15)

# Block 16
res16 <- analyze_block_16(d)
print("Block 16:")
print(res16)

# Block 17
res17 <- analyze_block_17(d)
print("Block 17:")
print(res17)

# Block 18
res18 <- analyze_block_18(d)
print("Block 18:")
print(res18)

# Block 19
res19 <- analyze_block_19(d)
print("Block 19:")
print(res19)

# Block 20
res20 <- analyze_block_20(d)
print("Block 20:")
print(res20)

# Block 21
res21 <- analyze_block_21(d)
print("Block 21:")
print(res21)

# Block 22
res22 <- analyze_block_22(d)
print("Block 22:")
print(res22)

# Block 23
res23 <- analyze_block_23(d)
print("Block 23:")
print(res23)

# Block 24
res24 <- analyze_block_24(d)
print("Block 24:")
print(res24)

# Block 25
res25 <- analyze_block_25(d)
print("Block 25:")
print(res25)

# Block 26
res26 <- analyze_block_26(d)
print("Block 26:")
print(res26)

# Block 27
res27 <- analyze_block_27(d)
print("Block 27:")
print(res27)

# Block 28
res28 <- analyze_block_28(d)
print("Block 28:")
print(res28)

# Block 29
res29 <- analyze_block_29(d)
print("Block 29:")
print(res29)

# Block 30
res30 <- analyze_block_30(d)
print("Block 30:")
print(res30)
```
