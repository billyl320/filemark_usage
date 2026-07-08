# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n, 0, 1)
  y[x4 == "A"] <- y[x4 == "A"] + 2
  data.frame(x1, x2, x3, x4, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  quantile(d$x1)
}

analyze_block_4 <- function(d) {
  hist(d$x1)
}

analyze_block_5 <- function(d) {
  summary(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  quantile(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2)
}

analyze_block_9 <- function(d) {
  summary(d$x3)
}

analyze_block_10 <- function(d) {
  sd(d$x3)
}

analyze_block_11 <- function(d) {
  quantile(d$x3)
}

analyze_block_12 <- function(d) {
  hist(d$x3)
}

analyze_block_13 <- function(d) {
  table(d$x4)
}

analyze_block_14 <- function(d) {
  boxplot(d$y ~ d$x4)
}

analyze_block_15 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_16 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_17 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_18 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_20 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_21 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_22 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_23 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_24 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_25 <- function(d) {
  lm(y ~ x1 + x4, data = d)
}

analyze_block_26 <- function(d) {
  lm(y ~ x2 + x4, data = d)
}

analyze_block_27 <- function(d) {
  lm(y ~ x3 + x4, data = d)
}

analyze_block_28 <- function(d) {
  lm(y ~ x1 + x2 + x4, data = d)
}

analyze_block_29 <- function(d) {
  lm(y ~ x1 + x3 + x4, data = d)
}

analyze_block_30 <- function(d) {
  lm(y ~ x2 + x3 + x4, data = d)
}

analyze_block_31 <- function(d) {
  lm(y ~ x1 + x2 + x3 + x4, data = d)
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 1]
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 1]
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x3, data = d))$coefficients[2, 1]
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 1]
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))$coefficients[2, 1]
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))$coefficients[2, 1]
}

analyze_block_38 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 1]
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x1 + x4, data = d))$coefficients[2, 1]
}

analyze_block_40 <- function(d) {
  summary(lm(y ~ x2 + x4, data = d))$coefficients[2, 1]
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x3 + x4, data = d))$coefficients[2, 1]
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x1 + x2 + x4, data = d))$coefficients[2, 1]
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ x1 + x3 + x4, data = d))$coefficients[2, 1]
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ x2 + x3 + x4, data = d))$coefficients[2, 1]
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + x4, data = d))$coefficients[2, 1]
}

analyze_block_46 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_47 <- function(d) {
  sum(d$x2 > 1)
}

analyze_block_48 <- function(d) {
  sum(d$x3 > 1)
}

analyze_block_49 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_50 <- function(d) {
  sum(d$x2 > 1)
}

analyze_block_51 <- function(d) {
  sum(d$x3 > 1)
}

analyze_block_52 <- function(d) {
  aggregate(y ~ x4, data = d, FUN = mean)
}

analyze_block_53 <- function(d) {
  aggregate(y ~ x4, data = d, FUN = median)
}

analyze_block_54 <- function(d) {
  mean(d$x1)
}

analyze_block_55 <- function(d) {
  mean(d$x2)
}

analyze_block_56 <- function(d) {
  mean(d$x3)
}

analyze_block_57 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_58 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_59 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
  sd(d$x1)
}

analyze_block_61 <- function(d) {
  sd(d$x2)
}

analyze_block_62 <- function(d) {
  sd(d$x3)
}

analyze_block_63 <- function(d) {
  sd(d$x1, na.rm = TRUE)
}

analyze_block_64 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_65 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_67 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_68 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_69 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_70 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_71 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_72 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_73 <- function(d) {
  lm(y ~ x1 + x4, data = d)
}

analyze_block_74 <- function(d) {
  lm(y ~ x2 + x4, data = d)
}

analyze_block_75 <- function(d) {
  lm(y ~ x3 + x4, data = d)
}

analyze_block_76 <- function(d) {
  lm(y ~ x1 + x2 + x4, data = d)
}

analyze_block_77 <- function(d) {
  lm(y ~ x1 + x3 + x4, data = d)
}

analyze_block_78 <- function(d) {
  lm(y ~ x2 + x3 + x4, data = d)
}

analyze_block_79 <- function(d) {
  lm(y ~ x1 + x2 + x3 + x4, data = d)
}

analyze_block_80 <- function(d) {
  sum(d$x1 > 1)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the analysis functions
results <- list()
for (i in 1:80) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:80) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   print("---")
# }
