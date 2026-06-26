# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- sample(c(1:10, NA), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n, 0, 1)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) { list(summary(d)) }
analyze_block_2 <- function(d) { cor(d[, c("x1", "x2", "y")]) }
analyze_block_3 <- function(d) { table(d$g) }
analyze_block_4 <- function(d) { mean(d$x1) }
analyze_block_5 <- function(d) { sd(d$x1) }
analyze_block_6 <- function(d) { hist(d$y) }
analyze_block_7 <- function(d) { plot(d$x1, d$y) }
analyze_block_8 <- function(d) { summary(lm(y ~ x1, data = d)) }
analyze_block_9 <- function(d) { nrow(d) }
analyze_block_10 <- function(d) { sum(is.na(d$x3)) }
analyze_block_11 <- function(d) { mean(d$x2, na.rm = TRUE) }
analyze_block_12 <- function(d) { sd(d$x2, na.rm = TRUE) }
analyze_block_13 <- function(d) { quantile(d$y) }
analyze_block_14 <- function(d) { boxplot(d$y ~ d$g) }
analyze_block_15 <- function(d) { table(d$g) }
analyze_block_16 <- function(d) { mean(d$x1[d$g == "A"]) }
analyze_block_17 <- function(d) { mean(d$x1[d$g == "B"]) }
analyze_block_18 <- function(d) { mean(d$x1[d$g == "C"]) }
analyze_block_19 <- function(d) { sd(d$y) }
analyze_block_20 <- function(d) { max(d$x1) }
analyze_block_21 <- function(d) { min(d$x1) }
analyze_block_22 <- function(d) { range(d$x1) }
analyze_block_23 <- function(d) { summary(d$g) }
analyze_block_24 <- function(d) { length(unique(d$g)) }
analyze_block_25 <- function(d) { hist(d$x2) }
analyze_block_26 <- function(d) { plot(d$x2, d$y) }
analyze_block_27 <- function(d) { cor(d$x1, d$x2) }
analyze_block_28 <- function(d) { summary(lm(y ~ x1 + x2, data = d)) }
analyze_block_29 <- function(d) { mean(d$y) }
analyze_block_30 <- function(d) { median(d$y) }
analyze_block_31 <- function(d) { sd(d$y) }
analyze_block_32 <- function(d) { hist(d$x3, main = "Histogram of x3") }
analyze_block_33 <- function(d) { mean(d$x3, na.rm = TRUE) }
analyze_block_34 <- function(d) { sd(d$x3, na.rm = TRUE) }
analyze_block_35 <- function(d) { sum(is.na(d$x3)) }
analyze_block_36 <- function(d) { table(is.na(d$x3)) }
analyze_block_37 <- function(d) { plot(d$x1, d$x2) }
analyze_block_38 <- function(d) { cor(d$x1, d$y) }
analyze_block_39 <- function(d) { cor(d$x2, d$y) }
analyze_block_40 <- function(d) { summary(lm(y ~ x1, data = d)) }
analyze_block_41 <- function(d) { summary(lm(y ~ x2, data = d)) }
analyze_block_42 <- function(d) { summary(lm(y ~ x1 + x2, data = d)) }
analyze_block_43 <- function(d) { hist(d$x1) }
analyze_block_44 <- function(d) { hist(d$x2) }
analyze_block_45 <- function(d) { hist(d$y) }
analyze_block_46 <- function(d) { boxplot(d$x1 ~ d$g) }
analyze_block_47 <- function(d) { boxplot(d$x2 ~ d$g) }
analyze_block_48 <- function(d) { boxplot(d$y ~ d$g) }
analyze_block_49 <- function(d) { tapply(d$y, d$g, mean) }
analyze_block_50 <- function(d) { tapply(d$y, d$g, sd) }
analyze_block_51 <- function(d) { aggregate(y ~ g, data = d, mean) }
analyze_block_52 <- function(d) { aggregate(y ~ g, data = d, sd) }
analyze_block_53 <- function(d) { mean(d$x1[d$g == "A"]) }
analyze_block_54 <- function(d) { mean(d$x1[d$g == "B"]) }
analyze_block_55 <- function(d) { mean(d$x1[d$g == "C"]) }
analyze_block_56 <- function(d) { mean(d$x2[d$g == "A"]) }
analyze_block_57 <- function(d) { mean(d$x2[d$g == "B"]) }
analyze_block_58 <- function(d) { mean(d$x2[d$g == "C"]) }
analyze_block_59 <- function(d) { summary(lm(y ~ x1, data = d)) }
analyze_block_60 <- function(d) { summary(lm(y ~ x2, data = d)) }
analyze_block_61 <- function(d) { summary(lm(y ~ x1 + x2, data = d)) }
analyze_block_62 <- function(d) { plot(d$x1, d$y, col = d$g) }
analyze_block_63 <- function(d) { plot(d$x2, d$y, col = d$g) }
analyze_block_64 <- function(d) { pairs(d[, c("x1", "x2", "y")]) }
analyze_block_65 <- function(d) { nrow(d) }
analyze_block_66 <- function(d) { ncol(d) }
analyze_block_67 <- function(d) { names(d) }
analyze_block_68 <- function(d) { aggregate(y ~ g, data = d, mean) }
analyze_block_69 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}
analyze_block_70 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}
analyze_block_71 <- function(d) {
  # Linear model with x1 and x2
  summary(lm(y ~ x1 + x2, data = d))
}
analyze_block_72 <- function(d) {
  # Mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}
analyze_block_73 <- function(d) {
  # Group means of y by g
  tapply(d$y, d$g, mean)
}
analyze_block_74 <- function(d) {
  # Count observations where x1 > 1
  sum(d$x1 > 1)
}
analyze_block_75 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}
analyze_block_76 <- function(d) {
  # Linear model with x1 and x2
  summary(lm(y ~ x1 + x2, data = d))
}
analyze_block_77 <- function(d) {
  # Mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}
analyze_block_78 <- function(d) {
  # Group means of y by g
  tapply(d$y, d$g, mean)
}
analyze_block_79 <- function(d) {
  # Count observations where x1 > 1
  sum(d$x1 > 1)
}
analyze_block_80 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run all analysis blocks
results <- lapply(1:80, function(i) {
  block_func <- get(paste0("analyze_block_", i))
  block_func(d)
})

# Print the results (optional)
# print(results)
