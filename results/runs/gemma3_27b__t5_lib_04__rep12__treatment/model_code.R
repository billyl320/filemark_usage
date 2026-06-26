# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, y)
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
  cor(d$x3, d$y)
}

analyze_block_6 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_7 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_13 <- function(d) {
  mean(d$x1[d$x3 == 1])
}

analyze_block_14 <- function(d) {
  mean(d$x1[d$x3 == 0])
}

analyze_block_15 <- function(d) {
  mean(d$x2[d$x3 == 1])
}

analyze_block_16 <- function(d) {
  mean(d$x2[d$x3 == 0])
}

analyze_block_17 <- function(d) {
  sd(d$x1[d$x3 == 1])
}

analyze_block_18 <- function(d) {
  sd(d$x1[d$x3 == 0])
}

analyze_block_19 <- function(d) {
  sd(d$x2[d$x3 == 1])
}

analyze_block_20 <- function(d) {
  sd(d$x2[d$x3 == 0])
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1, data = d[d$x3 == 1, ]))
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x1, data = d[d$x3 == 0, ]))
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x2, data = d[d$x3 == 1, ]))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x2, data = d[d$x3 == 0, ]))
}

analyze_block_25 <- function(d) {
  mean(d$y[d$x3 == 1])
}

analyze_block_26 <- function(d) {
  mean(d$y[d$x3 == 0])
}

analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  summary(z)
}

analyze_block_28 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  summary(z)
}

analyze_block_29 <- function(d) {
  z <- (d$y - mean(d$y)) / sd(d$y)
  summary(z)
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x1 * x3, data = d))
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d)) # [block 33]
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 22]
  cnt
}

analyze_block_37 <- function(d) {
  cnt <- sum(d$x2 > 1)
  cnt
}

analyze_block_38 <- function(d) {
  cnt <- sum(d$y > 1)
  cnt
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1*x2), data = d))
}

analyze_block_40 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x1*x3), data = d))
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x1 + x2 + I(x2*x3), data = d))
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + I(x1*x2) + I(x1*x3) + I(x2*x3), data = d))
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d)) # [block 33]
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_47 <- function(d) {
  cnt <- sum(d$x2 > 1)
  cnt
}

analyze_block_48 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d)) # [block 33]
}

analyze_block_49 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_50 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_51 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_52 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d)) # [block 33]
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}


# ---- driver ----
set.seed(42)
d <- make_data()
