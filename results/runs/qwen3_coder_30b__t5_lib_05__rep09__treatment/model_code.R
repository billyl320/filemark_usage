# ---- functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 4]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 5]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 8]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 11]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 19]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 22]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 24]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 25]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
  list(coef = coef(m), r2 = summary(m)$r.squared, z = z)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 27]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 29]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 32]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 34]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 37]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 42]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 47]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

# ---- driver ----
source("functions.R")  # assuming functions are saved in a separate file

# ---- functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 4]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 5]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 8]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 11]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 19]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 22]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 24]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 25]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 25]
  list(coef = coef(m), r2 = summary(m)$r.squared, z = z)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 27]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 29]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 32]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 34]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 37]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 42]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 47]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

# ---- driver ----
set.seed(123)
d <- data.frame(x1 = rnorm(100), x2 = rnorm(100), y = rnorm(100))

# Run all blocks
results <- list()
for (i in 1:50) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print results
for (i in 1:50) {
  print(paste0("Block ", i, ":"))
  print(results[[i]])
}
