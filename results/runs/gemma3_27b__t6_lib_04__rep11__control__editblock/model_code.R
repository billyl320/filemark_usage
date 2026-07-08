# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + (x3 == "B")*1.5 + rnorm(n, 0, 1)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) { list(summary(d$x1)) }
analyze_block_2 <- function(d) { list(summary(d$x2)) }
analyze_block_3 <- function(d) { list(table(d$x3)) }
analyze_block_4 <- function(d) { list(summary(d$y)) }
analyze_block_5 <- function(d) { list(cor(d$x1, d$y)) }
analyze_block_6 <- function(d) { list(cor(d$x2, d$y)) }
analyze_block_7 <- function(d) { list(cor(as.numeric(d$x3), d$y)) }
analyze_block_8 <- function(d) { list(mean(d$y[d$x3 == "A"])) }
analyze_block_9 <- function(d) { list(mean(d$y[d$x3 == "B"])) }
analyze_block_10 <- function(d) { list(mean(d$y[d$x3 == "C"])) }
analyze_block_11 <- function(d) { list(sd(d$y)) }
analyze_block_12 <- function(d) { list(quantile(d$y, 0.25)) }
analyze_block_13 <- function(d) { list(quantile(d$y, 0.75)) }
analyze_block_14 <- function(d) { list(range(d$y)) }
analyze_block_15 <- function(d) { list(summary(lm(y ~ x1, data = d))) }
analyze_block_16 <- function(d) { list(summary(lm(y ~ x2, data = d))) }
analyze_block_17 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_18 <- function(d) { list(summary(lm(y ~ x1 + as.factor(x3), data = d))) }
analyze_block_19 <- function(d) { list(summary(lm(y ~ x2 + as.factor(x3), data = d))) }
analyze_block_20 <- function(d) { list(summary(lm(y ~ x1 * x2, data = d))) }
analyze_block_21 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1:x2, data = d))) }
analyze_block_22 <- function(d) { list(summary(lm(y ~ x1 + as.factor(x3) + x1:as.factor(x3), data = d))) }
analyze_block_23 <- function(d) { list(summary(lm(y ~ x2 + as.factor(x3) + x2:as.factor(x3), data = d))) }
analyze_block_24 <- function(d) { list(table(d$x3, d$y > 0)) }
analyze_block_25 <- function(d) { list(mean(d$x1[d$y > 0])) }
analyze_block_26 <- function(d) { list(mean(d$x2[d$y > 0])) }
analyze_block_27 <- function(d) { list(mean(d$x1[d$x3 == "A"])) }
analyze_block_28 <- function(d) { list(mean(d$x1[d$x3 == "B"])) }
analyze_block_29 <- function(d) { list(mean(d$x1[d$x3 == "C"])) }
analyze_block_30 <- function(d) { list(mean(d$x2[d$x3 == "A"])) }
analyze_block_31 <- function(d) { list(mean(d$x2[d$x3 == "B"])) }
analyze_block_32 <- function(d) { list(mean(d$x2[d$x3 == "C"])) }
analyze_block_33 <- function(d) { list(sd(d$x1[d$x3 == "A"])) }
analyze_block_34 <- function(d) { list(sd(d$x1[d$x3 == "B"])) }
analyze_block_35 <- function(d) { list(sd(d$x1[d$x3 == "C"])) }
analyze_block_36 <- function(d) { list(sd(d$x2[d$x3 == "A"])) }
analyze_block_37 <- function(d) { list(sd(d$x2[d$x3 == "B"])) }
analyze_block_38 <- function(d) { list(sd(d$x2[d$x3 == "C"])) }
analyze_block_39 <- function(d) { list(cor(d$x1, d$x2)) }
analyze_block_40 <- function(d) { list(cor(d$x1, as.numeric(d$x3))) }
analyze_block_41 <- function(d) { list(cor(d$x2, as.numeric(d$x3))) }
analyze_block_42 <- function(d) { list(summary(aov(y ~ x1, data = d))) }
analyze_block_43 <- function(d) { list(summary(aov(y ~ x2, data = d))) }
analyze_block_44 <- function(d) { list(summary(aov(y ~ x1 + x2, data = d))) }
analyze_block_45 <- function(d) { list(summary(aov(y ~ x1 + as.factor(x3), data = d))) }
analyze_block_46 <- function(d) { list(summary(aov(y ~ x2 + as.factor(x3), data = d))) }
analyze_block_47 <- function(d) { list(summary(aov(y ~ x1 * x2, data = d))) }
analyze_block_48 <- function(d) { list(summary(aov(y ~ x1 + x2 + x1:x2, data = d))) }
analyze_block_49 <- function(d) { list(summary(aov(y ~ x1 + as.factor(x3) + x1:as.factor(x3), data = d))) }
analyze_block_50 <- function(d) { list(summary(aov(y ~ x2 + as.factor(x3) + x2:as.factor(x3), data = d))) }
analyze_block_51 <- function(d) {
  # Compute group means of y by g
  group_means <- tapply(d$y, d$x3, mean)
  list(group_means)
}
analyze_block_52 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(d$x1_std))
}
analyze_block_53 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  list(summary(lm(y ~ x1 + x2, data = d)))
}
analyze_block_54 <- function(d) {
  # Count observations with x1 > 1
  list(sum(d$x1 > 1))
}
analyze_block_55 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  list(summary(d$x1_std))
}
analyze_block_56 <- function(d) { list(summary(lm(y ~ x1 + x2, data = d))) }
analyze_block_57 <- function(d) { list(summary(lm(y ~ x1 + x2 + as.factor(x3), data = d))) }
analyze_block_58 <- function(d) { list(summary(lm(y ~ x1 * x2 + as.factor(x3), data = d))) }
analyze_block_59 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1:x2 + as.factor(x3), data = d))) }
analyze_block_60 <- function(d) { list(summary(lm(y ~ x1 + x2 + x1:x2 + as.factor(x3) + x1:as.factor(x3) + x2:as.factor(x3), data = d))) }

# ---- main ----
data <- make_data()

# Apply the analysis functions
results <- list()
for (i in 1:60) {
  results[[i]] <- get(paste0("analyze_block_", i))(data)
}

# Print the results (optional)
# for (i in 1:60) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
# }
