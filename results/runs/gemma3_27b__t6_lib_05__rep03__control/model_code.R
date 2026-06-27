# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, 0, 1)
  x3[sample(1:n, 20)] <- NA
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x2)
}

analyze_block_4 <- function(d) {
  sd(d$x2)
}

analyze_block_5 <- function(d) {
  mean(d$y)
}

analyze_block_6 <- function(d) {
  sd(d$y)
}

analyze_block_7 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_17 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_19 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_20 <- function(d) {
  sd(d$x1, na.rm = TRUE)
}

analyze_block_21 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_22 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1, data = d, na.action = na.omit))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x2, data = d, na.action = na.omit))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d, na.action = na.omit))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_30 <- function(d) {
  d$x1_centered <- d$x1 - mean(d$x1)
  summary(d$x1_centered)
}

analyze_block_31 <- function(d) {
  d$x2_centered <- d$x2 - mean(d$x2)
  summary(d$x2_centered)
}

analyze_block_32 <- function(d) {
  d$x3_centered <- d$x3 - mean(d$x3, na.rm = TRUE)
  summary(d$x3_centered)
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ d$x1_centered, data = d))
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ d$x2_centered, data = d))
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ d$x3_centered, data = d, na.action = na.omit))
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ d$x1_centered + d$x2_centered, data = d))
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ d$x1_centered + d$x3_centered, data = d, na.action = na.omit))
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ d$x2_centered + d$x3_centered, data = d, na.action = na.omit))
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ d$x1_centered + d$x2_centered + d$x3_centered, data = d, na.action = na.omit))
}

analyze_block_40 <- function(d) {
  d$x1_scaled <- d$x1 / sd(d$x1)
  summary(d$x1_scaled)
}

analyze_block_41 <- function(d) {
  d$x2_scaled <- d$x2 / sd(d$x2)
  summary(d$x2_scaled)
}

analyze_block_42 <- function(d) {
  d$x3_scaled <- d$x3 / sd(d$x3, na.rm = TRUE)
  summary(d$x3_scaled)
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ d$x1_scaled, data = d))
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ d$x2_scaled, data = d))
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ d$x3_scaled, data = d, na.action = na.omit))
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ d$x1_scaled + d$x2_scaled, data = d))
}

analyze_block_47 <- function(d) {
  summary(lm(y ~ d$x1_scaled + d$x3_scaled, data = d, na.action = na.omit))
}

analyze_block_48 <- function(d) {
  summary(lm(y ~ d$x2_scaled + d$x3_scaled, data = d, na.action = na.omit))
}

analyze_block_49 <- function(d) {
  summary(lm(y ~ d$x1_scaled + d$x2_scaled + d$x3_scaled, data = d, na.action = na.omit))
}

analyze_block_50 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_51 <- function(d) {
  sum(d$x2 > 1)
}

analyze_block_52 <- function(d) {
  sum(d$x3 > 1, na.rm = TRUE)
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_56 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_57 <- function(d) {
  # Example of interaction term
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_58 <- function(d) {
  # Example of polynomial term
  summary(lm(y ~ x1 + I(x1^2), data = d))
}

analyze_block_59 <- function(d) {
  # Example of categorical variable (create a dummy variable)
  d$category <- factor(sample(c("A", "B"), nrow(d), replace = TRUE))
  summary(lm(y ~ category, data = d))
}

analyze_block_60 <- function(d) {
  # More complex model
  summary(lm(y ~ x1 + x2 + x3 + x1:x2 + I(x1^2), data = d, na.action = na.omit))
}

# ---- main ----

set.seed(123)
d <- make_data()

# Apply the analysis functions
results <- list()
for (i in 1:60) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:60) {
#   cat("Block", i, "\n")
#   print(results[[i]])
#   cat("\n")
# }
