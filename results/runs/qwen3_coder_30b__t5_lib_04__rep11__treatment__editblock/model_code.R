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
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # Fixed: use sd instead of var
  list(z_x1 = z)
}
analyze_block_11 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)  # Fixed: use sd instead of var
  list(z_x2 = z)
}
analyze_block_12 <- function(d) {
  z <- (d$y - mean(d$y)) / sd(d$y)  # Fixed: use sd instead of var
  list(z_y = z)
}
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_17 <- function(d) {
  list(n = nrow(d))
}
analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)  # Fixed: use > 1 instead of > 0
  list(cnt = cnt)
}
analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}
analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)  # Fixed: include both predictors
  list(r2 = summary(m)$r.squared)
}

# ---- driver ----
# Assuming make_data() is defined elsewhere
# d <- make_data()
# 
# results <- list()
# results$block1 <- analyze_block_1(d)
# results$block2 <- analyze_block_2(d)
# results$block3 <- analyze_block_3(d)
# ...
# results$block50 <- analyze_block_50(d)
