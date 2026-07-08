# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rpois(n, 5)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  mean(d$x2)
}

analyze_block_5 <- function(d) {
  median(d$x2)
}

analyze_block_6 <- function(d) {
  quantile(d$x2, 0.95)
}

analyze_block_7 <- function(d) {
  table(d$x3 > 5)
}

analyze_block_8 <- function(d) {
  sum(d$x3 > 5)
}

analyze_block_9 <- function(d) {
  mean(d$y)
}

analyze_block_10 <- function(d) {
  sd(d$y)
}

analyze_block_11 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_12 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_13 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_14 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_15 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_16 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_17 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_18 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_19 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_20 <- function(d) {
  boxplot(d$x1)
}

analyze_block_21 <- function(d) {
  boxplot(d$x2)
}

analyze_block_22 <- function(d) {
  boxplot(d$x3)
}

analyze_block_23 <- function(d) {
  nrow(d)
}

analyze_block_24 <- function(d) {
  ncol(d)
}

analyze_block_25 <- function(d) {
  names(d)
}

analyze_block_26 <- function(d) {
  str(d)
}

analyze_block_27 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_28 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  d$x1[is.na(d$x3)]
}

analyze_block_31 <- function(d) {
  d$x2[is.na(d$x3)]
}

analyze_block_32 <- function(d) {
  d$y[is.na(d$x3)]
}

analyze_block_33 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_34 <- function(d) {
  sum(d$x1 < -1)
}

analyze_block_35 <- function(d) {
  sum(d$x2 > 0.5)
}

analyze_block_36 <- function(d) {
  sum(d$y > 0)
}

analyze_block_37 <- function(d) {
  mean(d$x1[d$y > 0])
}

analyze_block_38 <- function(d) {
  mean(d$x2[d$y > 0])
}

analyze_block_39 <- function(d) {
  mean(d$x3[d$y > 0], na.rm = TRUE)
}

analyze_block_40 <- function(d) {
  mean(d$x1[d$y < 0])
}

analyze_block_41 <- function(d) {
  mean(d$x2[d$y < 0])
}

analyze_block_42 <- function(d) {
  mean(d$x3[d$y < 0], na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  sd(d$x1)
}

analyze_block_44 <- function(d) {
  sd(d$x2)
}

analyze_block_45 <- function(d) {
  sd(d$y)
}

analyze_block_46 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_47 <- function(d) {
  quantile(d$x2, 0.75)
}

analyze_block_48 <- function(d) {
  quantile(d$y, 0.5)
}

analyze_block_49 <- function(d) {
  max(d$x1)
}

analyze_block_50 <- function(d) {
  min(d$x2)
}

analyze_block_51 <- function(d) {
  max(d$y)
}

analyze_block_52 <- function(d) {
  min(d$y)
}

analyze_block_53 <- function(d) {
  range(d$x1)
}

analyze_block_54 <- function(d) {
  range(d$x2)
}

analyze_block_55 <- function(d) {
  range(d$y)
}

analyze_block_56 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_57 <- function(d) {
  sum(d$x2 > 0.5)
}

analyze_block_58 <- function(d) {
  sum(d$y > 0)
}

analyze_block_59 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_61 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_62 <- function(d) {
  sd(d$x1)
}

analyze_block_63 <- function(d) {
  sd(d$x2)
}

analyze_block_64 <- function(d) {
  sd(d$y)
}

analyze_block_65 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_66 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_67 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_68 <- function(d) {
  summary(d$x1)
}

analyze_block_69 <- function(d) {
  # Standardize x1
  d$x1_std <- d$x1 / sd(d$x1)
  sd(d$x1_std) # Should be close to 1
}

analyze_block_70 <- function(d) {
  sum(d$x1_std > 1)
}

analyze_block_71 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_72 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
  quantile(d$x3, 0.95, na.rm = TRUE)
}

analyze_block_75 <- function(d) {
  table(d$x3 > 5, useNA = "no")
}

analyze_block_76 <- function(d) {
  sum(d$x3 > 5, na.rm = TRUE)
}

analyze_block_77 <- function(d) {
  mean(d$y)
}

analyze_block_78 <- function(d) {
  sd(d$y)
}

analyze_block_79 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_80 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_81 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_82 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_83 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_84 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_85 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_86 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_87 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_88 <- function(d) {
  boxplot(d$x1)
}

analyze_block_89 <- function(d) {
  boxplot(d$x2)
}

analyze_block_90 <- function(d) {
  boxplot(d$x3)
}

# ---- main ----
set.seed(123)
data <- make_data()

# Apply the analysis functions
results <- list()
for (i in 1:90) {
  results[[i]] <- get(paste0("analyze_block_", i))(data)
}

# Print some of the results (optional)
print(results[[1]])
print(results[[69]])
print(results[[33]])
print(results[[56]])
print(results[[72]])
