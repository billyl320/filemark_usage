# ---- make_data.R ----

make_data <- function() {
  set.seed(42)
  n <- sample(10:50, 1)
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 3 + 2 * x1 - 1.5 * x2 + rnorm(n)
  g <- gl(2, n/2, labels = c("A", "B"))
  d <- data.frame(x1, x2, y, g)
  return(d)
}

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 2]
  return(cnt)
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 3]
  return(cnt)
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 4]
  return(cnt)
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 5]
  return(cnt)
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 6]
  return(cnt)
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 7]
  return(cnt)
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 8]
  return(cnt)
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 9]
  return(cnt)
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 10]
  return(cnt)
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 11]
  return(cnt)
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 12]
  return(cnt)
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 13]
  return(cnt)
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 14]
  return(cnt)
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 15]
  return(cnt)
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 16]
  return(cnt)
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 17]
  return(cnt)
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 18]
  return(cnt)
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 19]
  return(cnt)
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 20]
  summary(m)
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 21]
  return(cnt)
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 22]
  return(cnt)
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 23]
  return(cnt)
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 24]
  return(cnt)
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 25]
  return(cnt)
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 26]
  return(cnt)
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 27]
  return(cnt)
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 28]
  return(cnt)
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 29]
  return(cnt)
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 30]
  return(cnt)
}

# ---- analyze_block_31.R ----

analyze_block_31 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 31]
  return(cnt)
}

# ---- analyze_block_32.R ----

analyze_block_32 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 32]
  return(cnt)
}

# ---- analyze_block_33.R ----

analyze_block_33 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 33]
  return(cnt)
}

# ---- analyze_block_34.R ----

analyze_block_34 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 34]
  return(cnt)
}

# ---- analyze_block_35.R ----

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 35]
  return(cnt)
}

# ---- analyze_block_36.R ----

analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 36]
  return(cnt)
}

# ---- analyze_block_37.R ----

analyze_block_37 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 37]
  return(cnt)
}

# ---- analyze_block_38.R ----

analyze_block_38 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 38]
  return(cnt)
}

# ---- analyze_block_39.R ----

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 39]
  return(cnt)
}

# ---- analyze_block_40.R ----

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 40]
  return(cnt)
}

# ---- analyze_block_41.R ----

analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 41]
  return(cnt)
}

# ---- analyze_block_42.R ----

analyze_block_42 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 42]
  return(cnt)
}

# ---- analyze_block_43.R ----

analyze_block_43 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 43]
  return(cnt)
}

# ---- analyze_block_44.R ----

analyze_block_44 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 44]
  return(cnt)
}

# ---- analyze_block_45.R ----

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 45]
  return(cnt)
}

# ---- analyze_block_46.R ----

analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 46]
  return(cnt)
}

# ---- analyze_block_47.R ----

analyze_block_47 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 47]
  return(cnt)
}

# ---- analyze_block_48.R ----

analyze_block_48 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 48]
  return(cnt)
}

# ---- analyze_block_49.R ----

analyze_block_49 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 49]
  return(cnt)
}

# ---- analyze_block_50.R ----

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 0)                 # [block 50]
  return(cnt)
}
