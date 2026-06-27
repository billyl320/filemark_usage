# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rbinom(n, 1, 0.5)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 1)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  summary(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  table(d$x3)
}

analyze_block_10 <- function(d) {
  mean(d$x3)
}

analyze_block_11 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_12 <- function(d) {
  summary(d$y)
}

analyze_block_13 <- function(d) {
  sd(d$y)
}

analyze_block_14 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_15 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_16 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_17 <- function(d) {
  plot(d$x3, d$y)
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
  nrow(d)
}

analyze_block_26 <- function(d) {
  ncol(d)
}

analyze_block_27 <- function(d) {
  colnames(d)
}

analyze_block_28 <- function(d) {
  head(d)
}

analyze_block_29 <- function(d) {
  tail(d)
}

analyze_block_30 <- function(d) {
  d$x1[1:5]
}

analyze_block_31 <- function(d) {
  d$x2[1:5]
}

analyze_block_32 <- function(d) {
  d$x3[1:5]
}

analyze_block_33 <- function(d) {
  d$y[1:5]
}

analyze_block_34 <- function(d) {
  d$x1[nrow(d) - 4:nrow(d)]
}

analyze_block_35 <- function(d) {
  d$x2[nrow(d) - 4:nrow(d)]
}

analyze_block_36 <- function(d) {
  d$x3[nrow(d) - 4:nrow(d)]
}

analyze_block_37 <- function(d) {
  d$y[nrow(d) - 4:nrow(d)]
}

analyze_block_38 <- function(d) {
  mean(d$x1)
}

analyze_block_39 <- function(d) {
  mean(d$x2)
}

analyze_block_40 <- function(d) {
  mean(d$x3)
}

analyze_block_41 <- function(d) {
  mean(d$y)
}

analyze_block_42 <- function(d) {
  sd(d$x1)
}

analyze_block_43 <- function(d) {
  sd(d$x2)
}

analyze_block_44 <- function(d) {
  sd(d$x3)
}

analyze_block_45 <- function(d) {
  sd(d$y)
}

analyze_block_46 <- function(d) {
  quantile(d$x1)
}

analyze_block_47 <- function(d) {
  quantile(d$x2)
}

analyze_block_48 <- function(d) {
  quantile(d$x3)
}

analyze_block_49 <- function(d) {
  quantile(d$y)
}

analyze_block_50 <- function(d) {
  summary(d)
}

analyze_block_51 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x3, mean)
}

analyze_block_52 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_53 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

analyze_block_54 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_55 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_56 <- function(d) {
  plot(d$x1_std, d$y)
}

analyze_block_57 <- function(d) {
  cor(d$x1_std, d$y)
}

analyze_block_58 <- function(d) {
  lm(y ~ x1_std + x2, data = d)
}

analyze_block_59 <- function(d) {
  summary(lm(y ~ x1_std + x2, data = d))
}

analyze_block_60 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x3, mean)
}

analyze_block_61 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_62 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

analyze_block_63 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_64 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_65 <- function(d) {
  plot(d$x1_std, d$y)
}

analyze_block_66 <- function(d) {
  cor(d$x1_std, d$y)
}

analyze_block_67 <- function(d) {
  lm(y ~ x1_std + x2, data = d)
}

analyze_block_68 <- function(d) {
  summary(lm(y ~ x1_std + x2, data = d))
}

analyze_block_69 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x3, mean)
}

analyze_block_70 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_71 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

analyze_block_72 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_73 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_74 <- function(d) {
  plot(d$x1_std, d$y)
}

analyze_block_75 <- function(d) {
  cor(d$x1_std, d$y)
}

analyze_block_76 <- function(d) {
  lm(y ~ x1_std + x2, data = d)
}

analyze_block_77 <- function(d) {
  summary(lm(y ~ x1_std + x2, data = d))
}

analyze_block_78 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$x3, mean)
}

analyze_block_79 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_80 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  lm(y ~ x1 + x2, data = d)
}

# ---- main ----
d <- make_data()

# Run the analysis blocks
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
