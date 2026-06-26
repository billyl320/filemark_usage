# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
  list(var_x1 = var(d$x1))
}

analyze_block_4 <- function(d) {
  list(mean_x2 = mean(d$x2))
}

analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}

analyze_block_6 <- function(d) {
  list(var_x2 = var(d$x2))
}

analyze_block_7 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_8 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_9 <- function(d) {
  list(var_y = var(d$y))
}

analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
  list(z_x1 = z)
}

analyze_block_11 <- function(d) {
  list(mean_z = mean(d$x1))  # [block 12]
}

analyze_block_12 <- function(d) {
  list(sd_z = sd(d$x1))  # [block 13]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 14]
  list(r2 = summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 15]
  list(r2 = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 16]
  list(r2 = summary(m)$r.squared)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 17]
  list(r2 = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 18]
  list(r2 = summary(m)$r.squared)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 19]
  list(r2 = summary(m)$r.squared)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 20]
  list(r2 = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 21]
  list(r2 = summary(m)$r.squared)
}

analyze_block_21 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 22]
  list(cnt_x1_gt_1 = cnt)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 23]
  list(r2 = summary(m)$r.squared)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 24]
  list(r2 = summary(m)$r.squared)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 25]
  list(r2 = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 26]
  list(r2 = summary(m)$r.squared)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 27]
  list(r2 = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 28]
  list(r2 = summary(m)$r.squared)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 29]
  list(r2 = summary(m)$r.squared)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 30]
  list(r2 = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 31]
  list(r2 = summary(m)$r.squared)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 32]
  list(r2 = summary(m)$r.squared)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 33]
  list(r2 = summary(m)$r.squared)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 34]
  list(r2 = summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 35]
  list(r2 = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 36]
  list(r2 = summary(m)$r.squared)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 37]
  list(r2 = summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 38]
  list(r2 = summary(m)$r.squared)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 39]
  list(r2 = summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 40]
  list(r2 = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 41]
  list(r2 = summary(m)$r.squared)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 42]
  list(r2 = summary(m)$r.squared)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 43]
  list(r2 = summary(m)$r.squared)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 44]
  list(r2 = summary(m)$r.squared)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 45]
  list(r2 = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 46]
  list(r2 = summary(m)$r.squared)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 47]
  list(r2 = summary(m)$r.squared)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 48]
  list(r2 = summary(m)$r.squared)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 49]
  list(r2 = summary(m)$r.squared)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 50]
  list(r2 = summary(m)$r.squared)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # [block 51]
  list(r2 = summary(m)$r.squared)
}

# ---- driver ----
source("functions.R")

# Generate data
set.seed(123)
n <- 1000
d <- data.frame(
  x1 = rnorm(n),
  x2 = rnorm(n),
  y = rnorm(n)
)

# Run analysis
results <- list()
for (i in 1:50) {
  block_name <- paste0("analyze_block_", i)
  results[[i]] <- eval(parse(text = block_name))(d)
}

# Print results
print(results)
