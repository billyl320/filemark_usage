# ---- data generation ----
make_data <- function() {
  n <- 1000
  d <- data.frame(
    x1 = rnorm(n, mean = 50, sd = 10),
    x2 = runif(n, min = 0, max = 100),
    x3 = rnorm(n, mean = 50, sd = 10)
  )
  d$x3[sample(1:n, size = n/10)] <- NA  # Introduce some missing values in x3
  return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$x2)
}

analyze_block_3 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75), na.rm = TRUE)
}

analyze_block_6 <- function(d) {
  table(d$g)
}

analyze_block_7 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_8 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_9 <- function(d) {
  sd(d$x2)
}

analyze_block_10 <- function(d) {
  var(d$x1)
}

analyze_block_11 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  sum(is.na(d$x1))
}

analyze_block_13 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_14 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_15 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_16 <- function(d) {
  table(d$g)
}

analyze_block_17 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_18 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_19 <- function(d) {
  sd(d$x2)
}

analyze_block_20 <- function(d) {
  sum(d$x1 > 1)  # Corrected threshold
}

analyze_block_21 <- function(d) {
  var(d$x3, na.rm = TRUE)
}

analyze_block_22 <- function(d) {
  range(d$x1)
}

analyze_block_23 <- function(d) {
  sum(is.na(d$x2))
}

analyze_block_24 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_25 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_26 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_27 <- function(d) {
  table(d$g)
}

analyze_block_28 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_29 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  sd(d$x2)
}

analyze_block_31 <- function(d) {
  var(d$x1)
}

analyze_block_32 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  sum(is.na(d$x1))
}

analyze_block_34 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_36 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_37 <- function(d) {
  mean(d$x3, na.rm = TRUE)  # Added na.rm = TRUE
}

analyze_block_38 <- function(d) {
  sd(d$x1)
}

analyze_block_39 <- function(d) {
  range(d$x2)
}

analyze_block_40 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_41 <- function(d) {
  sd(d$x1)
}

analyze_block_42 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_43 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  table(d$g)
}

analyze_block_45 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_46 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_47 <- function(d) {
  sd(d$x2)
}

analyze_block_48 <- function(d) {
  var(d$x1)
}

analyze_block_49 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
  sum(is.na(d$x1))
}

analyze_block_51 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_52 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_53 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  table(d$g)
}

analyze_block_55 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_56 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_57 <- function(d) {
  sd(d$x2)
}

analyze_block_58 <- function(d) {
  var(d$x1)
}

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # Corrected standardization
  return(z)
}

analyze_block_60 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_61 <- function(d) {
  sum(is.na(d$x2))
}

analyze_block_62 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_64 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_65 <- function(d) {
  sum(d$x1 > 1)  # Corrected threshold
}

analyze_block_66 <- function(d) {
  table(d$g)
}

analyze_block_67 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
  sd(d$x2)
}

analyze_block_69 <- function(d) {
  var(d$x1)
}

analyze_block_70 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_71 <- function(d) {
  sum(is.na(d$x1))
}

analyze_block_72 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_74 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_75 <- function(d) {
  table(d$g)
}

analyze_block_76 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_77 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_78 <- function(d) {
  sd(d$x2)
}

analyze_block_79 <- function(d) {
  var(d$x1)
}

analyze_block_80 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_81 <- function(d) {
  sum(is.na(d$x1))
}

analyze_block_82 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_83 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_84 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_85 <- function(d) {
  table(d$g)
}

analyze_block_86 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_87 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_88 <- function(d) {
  sd(d$x2)
}

analyze_block_89 <- function(d) {
  var(d$x1)
}

analyze_block_90 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

analyze_block_91 <- function(d) {
  sum(is.na(d$x1))
}

analyze_block_92 <- function(d) {
  mean(d$x3, na.rm = TRUE)  # Added na.rm = TRUE
}

analyze_block_93 <- function(d) {
  sd(d$x2)
}

analyze_block_94 <- function(d) {
  var(d$x1)
}

analyze_block_95 <- function(d) {
  range(d$x3, na.rm = TRUE)
}

# ---- driver code ----
set.seed(123)
d <- make_data()

results <- list()
for (i in 1:95) {
  results[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}

print(results)
