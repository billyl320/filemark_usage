# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  y[g == "A"] <- y[g == "A"] + 2
  y[g == "B"] <- y[g == "B"] - 1
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3, g = g)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_6 <- function(d) {
  median(d$x3[d$g == "B"])
}

analyze_block_7 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_8 <- function(d) {
  hist(d$x1)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_11 <- function(d) {
  mean(d$x1)
}

analyze_block_12 <- function(d) {
  sd(d$x2)
}

analyze_block_13 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_14 <- function(d) {
  table(d$g)
}

analyze_block_15 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_16 <- function(d) {
  median(d$x3[d$g == "B"])
}

analyze_block_17 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_18 <- function(d) {
  hist(d$x2)
}

analyze_block_19 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_21 <- function(d) {
  mean(d$x1)
}

analyze_block_22 <- function(d) {
  sd(d$x3)
}

analyze_block_23 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_24 <- function(d) {
  table(d$g)
}

analyze_block_25 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_26 <- function(d) {
  median(d$x2[d$g == "B"])
}

analyze_block_27 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_28 <- function(d) {
  hist(d$x3)
}

analyze_block_29 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_31 <- function(d) {
  mean(d$x1)
}

analyze_block_32 <- function(d) {
  sd(d$x1)
}

analyze_block_33 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_34 <- function(d) {
  table(d$g)
}

analyze_block_35 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_36 <- function(d) {
  median(d$x2[d$g == "B"])
}

analyze_block_37 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_38 <- function(d) {
  hist(d$x1)
}

analyze_block_39 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_40 <- function(d) {
  summary(lm(x1 ~ x2, data = d))
}

analyze_block_41 <- function(d) {
  mean(d$x1)
}

analyze_block_42 <- function(d) {
  sd(d$x2)
}

analyze_block_43 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_44 <- function(d) {
  table(d$g)
}

analyze_block_45 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_46 <- function(d) {
  median(d$x3[d$g == "B"])
}

analyze_block_47 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_48 <- function(d) {
  hist(d$x2)
}

analyze_block_49 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_50 <- function(d) {
  summary(lm(x2 ~ x3, data = d))
}

analyze_block_51 <- function(d) {
  mean(d$x1)
}

analyze_block_52 <- function(d) {
  sd(d$x3)
}

analyze_block_53 <- function(d) {
  cor(d$x3, d$x1)
}

analyze_block_54 <- function(d) {
  table(d$g)
}

analyze_block_55 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_56 <- function(d) {
  median(d$x1[d$g == "B"])
}

analyze_block_57 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_58 <- function(d) {
  hist(d$x3)
}

analyze_block_59 <- function(d) {
  plot(d$x3, d$x1)
}

analyze_block_60 <- function(d) {
  summary(lm(x3 ~ x1, data = d))
}

analyze_block_61 <- function(d) {
  mean(d$x1)
}

analyze_block_62 <- function(d) {
  sd(d$x1)
}

analyze_block_63 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_64 <- function(d) {
  table(d$g)
}

analyze_block_65 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_66 <- function(d) {
  median(d$x2[d$g == "B"])
}

analyze_block_67 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_68 <- function(d) {
  hist(d$x1)
}

analyze_block_69 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_70 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_71 <- function(d) {
  mean(d$x1)
}

analyze_block_72 <- function(d) {
  sd(d$x2)
}

analyze_block_73 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_74 <- function(d) {
  table(d$g)
}

analyze_block_75 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_76 <- function(d) {
  median(d$x3[d$g == "B"])
}

analyze_block_77 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_78 <- function(d) {
  hist(d$x1)
}

analyze_block_79 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_80 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_81 <- function(d) {
  mean(d$x1)
}

analyze_block_82 <- function(d) {
  sd(d$x2)
}

analyze_block_83 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_84 <- function(d) {
  table(d$g)
}

analyze_block_85 <- function(d) {
  mean(d$x3[d$g == "A"])
}

analyze_block_86 <- function(d) {
  median(d$x3[d$g == "B"])
}

analyze_block_87 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_88 <- function(d) {
  hist(d$x1)
}

analyze_block_89 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_90 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_91 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_92 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_93 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_94 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_95 <- function(d) {
  median(d$x2[d$g == "B"])
}

analyze_block_96 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_97 <- function(d) {
  hist(d$x1)
}

analyze_block_98 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_99 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_100 <- function(d) {
  mean(d$x1)
}

# ---- main ----
d <- make_data()

# Apply the functions
results <- list()
for (i in 1:100) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:100) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   print("---")
# }
