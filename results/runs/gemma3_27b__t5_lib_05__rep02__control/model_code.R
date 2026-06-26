# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n, 0, 1)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(lm(d$y ~ d$x1))) }
analyze_block_2 <- function(d) { list(summary(lm(d$y ~ d$x2))) }
analyze_block_3 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_4 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x3))) }
analyze_block_5 <- function(d) { list(summary(lm(d$y ~ d$x2 + d$x3))) }
analyze_block_6 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$x3))) }
analyze_block_7 <- function(d) { list(summary(lm(d$y ~ d$x1 * d$x2))) }
analyze_block_8 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$g))) }
analyze_block_9 <- function(d) { list(summary(lm(d$y ~ d$x2 + d$g))) }
analyze_block_10 <- function(d) { list(summary(lm(d$y ~ d$x1 * d$g))) }
analyze_block_11 <- function(d) { list(summary(lm(d$y ~ d$x2 * d$g))) }
analyze_block_12 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$g))) }
analyze_block_13 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x3 + d$g))) }
analyze_block_14 <- function(d) { list(summary(lm(d$y ~ d$x2 + d$x3 + d$g))) }
analyze_block_15 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$x3 + d$g))) }
analyze_block_16 <- function(d) { list(summary(lm(d$y ~ d$x1 * d$x2 * d$g))) }
analyze_block_17 <- function(d) { list(summary(lm(d$y ~ d$x1 + I(d$x1^2)))) }
analyze_block_18 <- function(d) { list(summary(lm(d$y ~ d$x2 + I(d$x2^2)))) }
analyze_block_19 <- function(d) { list(summary(lm(d$y ~ d$x1 + I(d$x1^2) + d$x2))) }
analyze_block_20 <- function(d) { list(summary(lm(d$y ~ d$x2 + I(d$x2^2) + d$x1))) }
analyze_block_21 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + I(d$x1^2) + I(d$x2^2)))) }
analyze_block_22 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$x3 + I(d$x1^2) + I(d$x2^2)))) }
analyze_block_23 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(summary(lm(d$y ~ d$x1 + d$x2 + mean_x3)))
}
analyze_block_24 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$g))) }
analyze_block_25 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  d$x1_std <- d$x1 / sd_x1
  list(summary(lm(d$y ~ d$x1_std + d$x2)))
}
analyze_block_26 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_27 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_28 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(summary(lm(d$y ~ d$x1 + d$x2 + mean_x3)))
}
analyze_block_29 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$g))) }
analyze_block_30 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  d$x1_std <- d$x1 / sd_x1
  list(summary(lm(d$y ~ d$x1_std + d$x2)))
}
analyze_block_31 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_32 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_33 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(summary(lm(d$y ~ d$x1 + d$x2 + mean_x3)))
}
analyze_block_34 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$g))) }
analyze_block_35 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  d$x1_std <- d$x1 / sd_x1
  list(summary(lm(d$y ~ d$x1_std + d$x2)))
}
analyze_block_36 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_37 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_38 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(summary(lm(d$y ~ d$x1 + d$x2 + mean_x3)))
}
analyze_block_39 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$g))) }
analyze_block_40 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  d$x1_std <- d$x1 / sd_x1
  list(summary(lm(d$y ~ d$x1_std + d$x2)))
}
analyze_block_41 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_42 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_43 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(summary(lm(d$y ~ d$x1 + d$x2 + mean_x3)))
}
analyze_block_44 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$g))) }
analyze_block_45 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  d$x1_std <- d$x1 / sd_x1
  list(summary(lm(d$y ~ d$x1_std + d$x2)))
}
analyze_block_46 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_47 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2))) }
analyze_block_48 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  list(summary(lm(d$y ~ d$x1 + d$x2 + mean_x3)))
}
analyze_block_49 <- function(d) { list(summary(lm(d$y ~ d$x1 + d$x2 + d$g))) }
analyze_block_50 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  sd_x1 <- sd(d$x1)
  d$x1_std <- d$x1 / sd_x1
  list(summary(lm(d$y ~ d$x1_std + d$x2)))
}

# ---- main ----
d <- make_data()
results <- lapply(1:50, function(i) {
  get(paste0("analyze_block_", i))(d)
})
