# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(d)) }
analyze_block_2 <- function(d) { cor(d[, c("x1", "x2", "x3", "y")]) }
analyze_block_3 <- function(d) { tapply(d$y, d$g, mean) }
analyze_block_4 <- function(d) { lm(y ~ x1, data = d) }
analyze_block_5 <- function(d) { lm(y ~ x1 + x2, data = d) }
analyze_block_6 <- function(d) { lm(y ~ x1 + x2 + x3, data = d) }
analyze_block_7 <- function(d) { lm(y ~ x1 * x2, data = d) }
analyze_block_8 <- function(d) { lm(y ~ x1 + x2 + x1:x2, data = d) }
analyze_block_9 <- function(d) { lm(y ~ x1 + x2 + x3 + g, data = d) }
analyze_block_10 <- function(d) { lm(y ~ x1 * x3, data = d) }
analyze_block_11 <- function(d) { aggregate(y ~ g, data = d, FUN = mean) }
analyze_block_12 <- function(d) { with(d, plot(x1, y)) }
analyze_block_13 <- function(d) { with(d, plot(x2, y)) }
analyze_block_14 <- function(d) { with(d, plot(x3, y)) }
analyze_block_15 <- function(d) { hist(d$y) }
analyze_block_16 <- function(d) { boxplot(y ~ g, data = d) }
analyze_block_17 <- function(d) { lm(y ~ x1 + x2 + x3 - 1, data = d) }
analyze_block_18 <- function(d) { lm(y ~ x1 * x2 * x3, data = d) }
analyze_block_19 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:g, data = d) }
analyze_block_20 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x2:g, data = d) }
analyze_block_21 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x3:g, data = d) }
analyze_block_22 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:x3, data = d) }
analyze_block_23 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3, data = d) }
analyze_block_24 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:g + x2:g + x3:g, data = d) }
analyze_block_25 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:g, data = d) }
analyze_block_26 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x3:g, data = d) }
analyze_block_27 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x2:x3:g, data = d) }
analyze_block_28 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:x3:g, data = d) }
analyze_block_29 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3 + x1:g + x2:g + x3:g + x1:x2:g + x1:x3:g + x2:x3:g, data = d) }
analyze_block_30 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3 + x1:g + x2:g + x3:g + x1:x2:g + x1:x3:g + x2:x3:g + x1:x2:x3 + x1:x2:g + x1:x3:g + x2:x3:g + x1:x2:x3:g, data = d) }
analyze_block_31 <- function(d) { summary(lm(y ~ x1, data = d)) }
analyze_block_32 <- function(d) { summary(lm(y ~ x1 + x2, data = d)) }
analyze_block_33 <- function(d) { summary(lm(y ~ x1 + x2 + x3, data = d)) }
analyze_block_34 <- function(d) { summary(lm(y ~ x1 * x2, data = d)) }
analyze_block_35 <- function(d) { summary(lm(y ~ x1 + x2 + x1:x2, data = d)) }
analyze_block_36 <- function(d) { summary(lm(y ~ x1 + x2 + x3 + g, data = d)) }
analyze_block_37 <- function(d) { summary(lm(y ~ x1 * x3, data = d)) }
analyze_block_38 <- function(d) { aggregate(y ~ g, data = d, FUN = mean) }
analyze_block_39 <- function(d) { with(d, plot(x1, y)) }
analyze_block_40 <- function(d) { with(d, plot(x2, y)) }
analyze_block_41 <- function(d) { with(d, plot(x3, y)) }
analyze_block_42 <- function(d) { hist(d$y) }
analyze_block_43 <- function(d) { boxplot(y ~ g, data = d) }
analyze_block_44 <- function(d) { lm(y ~ x1 + x2 + x3 - 1, data = d) }
analyze_block_45 <- function(d) { lm(y ~ x1 * x2 * x3, data = d) }
analyze_block_46 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:g, data = d) }
analyze_block_47 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x2:g, data = d) }
analyze_block_48 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x3:g, data = d) }
analyze_block_49 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:x3, data = d) }
analyze_block_50 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3, data = d) }
analyze_block_51 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:g + x2:g + x3:g, data = d) }
analyze_block_52 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:g, data = d) }
analyze_block_53 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x3:g, data = d) }
analyze_block_54 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x2:x3:g, data = d) }
analyze_block_55 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:x3:g, data = d) }
analyze_block_56 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3 + x1:g + x2:g + x3:g + x1:x2:g + x1:x3:g + x2:x3:g, data = d) }
analyze_block_57 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3 + x1:g + x2:g + x3:g + x1:x2:g + x1:x3:g + x2:x3:g + x1:x2:x3 + x1:x2:g + x1:x3:g + x2:x3:g + x1:x2:x3:g, data = d) }
analyze_block_58 <- function(d) { summary(lm(y ~ x1, data = d)) }
analyze_block_59 <- function(d) { summary(lm(y ~ x1 + x2, data = d)) }
analyze_block_60 <- function(d) { summary(lm(y ~ x1 + x2 + x3, data = d)) }
analyze_block_61 <- function(d) { summary(lm(y ~ x1 * x2, data = d)) }
analyze_block_62 <- function(d) { summary(lm(y ~ x1 + x2 + x1:x2, data = d)) }
analyze_block_63 <- function(d) { summary(lm(y ~ x1 + x2 + x3 + g, data = d)) }
analyze_block_64 <- function(d) { summary(lm(y ~ x1 * x3, data = d)) }
analyze_block_65 <- function(d) { aggregate(y ~ g, data = d, FUN = mean) }
analyze_block_66 <- function(d) { with(d, plot(x1, y)) }
analyze_block_67 <- function(d) { with(d, plot(x2, y)) }
analyze_block_68 <- function(d) { with(d, plot(x3, y)) }
analyze_block_69 <- function(d) { hist(d$y) }
analyze_block_70 <- function(d) { boxplot(y ~ g, data = d) }
analyze_block_71 <- function(d) { lm(y ~ x1 + x2 + x3 - 1, data = d) }
analyze_block_72 <- function(d) { lm(y ~ x1 * x2 * x3, data = d) }
analyze_block_73 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:g, data = d) }
analyze_block_74 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x2:g, data = d) }
analyze_block_75 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x3:g, data = d) }
analyze_block_76 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:x3, data = d) }
analyze_block_77 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3, data = d) }
analyze_block_78 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:g + x2:g + x3:g, data = d) }
analyze_block_79 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:g, data = d) }
analyze_block_80 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x3:g, data = d) }
analyze_block_81 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x2:x3:g, data = d) }
analyze_block_82 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2:x3:g, data = d) }
analyze_block_83 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3 + x1:g + x2:g + x3:g + x1:x2:g + x1:x3:g + x2:x3:g, data = d) }
analyze_block_84 <- function(d) { lm(y ~ x1 + x2 + x3 + g + x1:x2 + x1:x3 + x2:x3 + x1:g + x2:g + x3:g + x1:x2:g + x1:x3:g + x2:x3:g + x1:x2:x3 + x1:x2:g + x1:x3:g + x2:x3:g + x1:x2:x3:g, data = d) }

# ---- main ----
d <- make_data()

# Apply the requested changes:

# Modify analyze_block_72 to include x2 in the model
analyze_block_72 <- function(d) {
  lm(y ~ x1 * x2 * x3 + x2, data = d)
}

# Modify analyze_block_76 to include x2 in the model
analyze_block_76 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x1:x2:x3 + x2, data = d)
}

# Modify analyze_block_79 to include x2 in the model
analyze_block_79 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x1:x2:g + x2, data = d)
}

# Modify analyze_block_80 to include x2 in the model
analyze_block_80 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g + x1:x3:g + x2, data = d)
}

# Modify analyze_block_62 to standardize x1
analyze_block_62 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_63 to standardize x1
analyze_block_63 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_64 to standardize x1
analyze_block_64 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_65 to standardize x1
analyze_block_65 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_66 to standardize x1
analyze_block_66 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_67 to standardize x1
analyze_block_67 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_68 to standardize x1
analyze_block_68 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_69 to standardize x1
analyze_block_69 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Modify analyze_block_70 to standardize x1
analyze_block_70 <- function(d) {
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  with(d, plot(x1_std, y))
}

# Apply the changes to the functions.
results <- lapply(1:84, function(i) {
  get("analyze_block_" %p% i)(d)
})
