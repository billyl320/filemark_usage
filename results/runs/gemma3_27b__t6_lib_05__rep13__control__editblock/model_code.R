# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 0.5)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_9 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_14 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_17 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_18 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_20 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_21 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_22 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_30 <- function(d) {
  plot(lm(y ~ x1, data = d))
}

analyze_block_31 <- function(d) {
  plot(lm(y ~ x2, data = d))
}

analyze_block_32 <- function(d) {
  plot(lm(y ~ x3, data = d))
}

analyze_block_33 <- function(d) {
  plot(lm(y ~ x1 + x2, data = d))
}

analyze_block_34 <- function(d) {
  plot(lm(y ~ x1 + x3, data = d))
}

analyze_block_35 <- function(d) {
  plot(lm(y ~ x2 + x3, data = d))
}

analyze_block_36 <- function(d) {
  plot(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_37 <- function(d) {
  d$x1_centered <- d$x1 - mean(d$x1)
  summary(d$x1_centered)
}

analyze_block_38 <- function(d) {
  d$x2_centered <- d$x2 - mean(d$x2)
  summary(d$x2_centered)
}

analyze_block_39 <- function(d) {
  d$x3_centered <- d$x3 - mean(d$x3, na.rm = TRUE)
  summary(d$x3_centered)
}

analyze_block_40 <- function(d) {
  lm(y ~ x1_centered, data = d)
}

analyze_block_41 <- function(d) {
  lm(y ~ x2_centered, data = d)
}

analyze_block_42 <- function(d) {
  lm(y ~ x3_centered, data = d)
}

analyze_block_43 <- function(d) {
  lm(y ~ x1_centered + x2_centered, data = d)
}

analyze_block_44 <- function(d) {
  lm(y ~ x1_centered + x3_centered, data = d)
}

analyze_block_45 <- function(d) {
  lm(y ~ x2_centered + x3_centered, data = d)
}

analyze_block_46 <- function(d) {
  lm(y ~ x1_centered + x2_centered + x3_centered, data = d)
}

analyze_block_47 <- function(d) {
  d$x1_scaled <- d$x1 / sd(d$x1)
  summary(d$x1_scaled)
}

analyze_block_48 <- function(d) {
  d$x2_scaled <- d$x2 / sd(d$x2)
  summary(d$x2_scaled)
}

analyze_block_49 <- function(d) {
  d$x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  summary(d$x3_scaled)
}

analyze_block_50 <- function(d) {
  lm(y ~ x1_scaled, data = d)
}

analyze_block_51 <- function(d) {
  lm(y ~ x2_scaled, data = d)
}

analyze_block_52 <- function(d) {
  lm(y ~ x3_scaled, data = d)
}

analyze_block_53 <- function(d) {
  lm(y ~ x1_scaled + x2_scaled, data = d)
}

analyze_block_54 <- function(d) {
  lm(y ~ x1_scaled + x3_scaled, data = d)
}

analyze_block_55 <- function(d) {
  lm(y ~ x2_scaled + x3_scaled, data = d)
}

analyze_block_56 <- function(d) {
  lm(y ~ x1_scaled + x2_scaled + x3_scaled, data = d)
}

analyze_block_57 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_58 <- function(d) {
  sum(d$x2 > 1)
}

analyze_block_59 <- function(d) {
  sum(d$x3 > 1, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
  lm(y ~ x1_scaled + x2_scaled)
}

analyze_block_61 <- function(d) {
  lm(y ~ x1_scaled + x3_scaled)
}

analyze_block_62 <- function(d) {
  lm(y ~ x2_scaled + x3_scaled)
}

analyze_block_63 <- function(d) {
  lm(y ~ x1_scaled + x2_scaled + x3_scaled)
}

analyze_block_64 <- function(d) {
  plot(lm(y ~ x1_scaled, data = d))
}

analyze_block_65 <- function(d) {
  plot(lm(y ~ x2_scaled, data = d))
}

analyze_block_66 <- function(d) {
  plot(lm(y ~ x3_scaled, data = d))
}

analyze_block_67 <- function(d) {
  plot(lm(y ~ x1_scaled + x2_scaled, data = d))
}

analyze_block_68 <- function(d) {
  plot(lm(y ~ x1_scaled + x3_scaled, data = d))
}

analyze_block_69 <- function(d) {
  plot(lm(y ~ x2_scaled + x3_scaled, data = d))
}

analyze_block_70 <- function(d) {
  plot(lm(y ~ x1_scaled + x2_scaled + x3_scaled, data = d))
}

analyze_block_71 <- function(d) {
  summary(lm(y ~ x1_scaled + x2_scaled + x3_scaled, data = d))
}

analyze_block_72 <- function(d) {
  # Added to demonstrate the requested changes
  lm(y ~ x1 + x2, data = d)
}

analyze_block_73 <- function(d) {
  # Added to demonstrate the requested changes
  mean(d$x3, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
  # Added to demonstrate the requested changes
  sum(d$x1 > 1)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run all analysis blocks
for (i in 1:74) {
  cat("Running block", i, "\n")
  result <- get(paste0("analyze_block_", i))(d)
  if (!is.null(result)) {
    print(result)
  }
}
