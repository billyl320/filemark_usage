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

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  mean(d$x2)
}

analyze_block_4 <- function(d) {
  sum(d$x3 == 0)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  table(d$g)
}

analyze_block_7 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_8 <- function(d) {
  median(d$y[d$x1 > 0])
}

analyze_block_9 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_10 <- function(d) {
  length(d$x3[is.na(d$x3)])
}

analyze_block_11 <- function(d) {
  mean(d$y[d$x2 > 0.5])
}

analyze_block_12 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_13 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_14 <- function(d) {
  table(d$g[d$x1 > 0])
}

analyze_block_15 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_16 <- function(d) {
  median(d$x1[d$y > 0])
}

analyze_block_17 <- function(d) {
  sd(d$y[d$g == "B"])
}

analyze_block_18 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_19 <- function(d) {
  mean(d$y[d$x3 > 5])
}

analyze_block_20 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_21 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_22 <- function(d) {
  table(d$g[d$x2 > 0.5])
}

analyze_block_23 <- function(d) {
  mean(d$x3[d$g == "A"], na.rm = TRUE)
}

analyze_block_24 <- function(d) {
  median(d$x2[d$y > 0])
}

analyze_block_25 <- function(d) {
  sd(d$y[d$x1 > 0])
}

analyze_block_26 <- function(d) {
  length(d$x3[d$x3 > 5])
}

analyze_block_27 <- function(d) {
  mean(d$y[d$x2 < 0.2])
}

analyze_block_28 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_29 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_30 <- function(d) {
  table(d$g[d$x3 > 5])
}

analyze_block_31 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_32 <- function(d) {
  median(d$y[d$x1 > 0])
}

analyze_block_33 <- function(d) {
  sd(d$x2[d$g == "C"])
}

analyze_block_34 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_35 <- function(d) {
  mean(d$y[d$x3 < 5], na.rm = TRUE)
}

analyze_block_36 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_37 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_38 <- function(d) {
  table(d$g[d$x1 > 0])
}

analyze_block_39 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_40 <- function(d) {
  median(d$x3[d$y > 0], na.rm = TRUE)
}

analyze_block_41 <- function(d) {
  sd(d$y[d$g == "B"])
}

analyze_block_42 <- function(d) {
  length(d$x3[is.na(d$x3)])
}

analyze_block_43 <- function(d) {
  mean(d$y[d$x2 > 0.5])
}

analyze_block_44 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_45 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_46 <- function(d) {
  table(d$g[d$x2 > 0.5])
}

analyze_block_47 <- function(d) {
  mean(d$x3[d$g == "A"], na.rm = TRUE)
}

analyze_block_48 <- function(d) {
  median(d$x1[d$y > 0])
}

analyze_block_49 <- function(d) {
  sd(d$y[d$x1 > 0])
}

analyze_block_50 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_51 <- function(d) {
  mean(d$y[d$x2 > 0.5])
}

analyze_block_52 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_53 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_54 <- function(d) {
  table(d$g[d$x1 > 1])
}

analyze_block_55 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_56 <- function(d) {
  median(d$y[d$x2 > 0])
}

analyze_block_57 <- function(d) {
  sd(d$y[d$g == "B"])
}

analyze_block_58 <- function(d) {
  length(d$x3[is.na(d$x3)])
}

analyze_block_59 <- function(d) {
  mean(d$y[d$x3 > 5], na.rm = TRUE)
}

analyze_block_60 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_61 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_62 <- function(d) {
  table(d$g[d$x2 > 0.5])
}

analyze_block_63 <- function(d) {
  mean(d$x3[d$g == "A"], na.rm = TRUE)
}

analyze_block_64 <- function(d) {
  median(d$x1[d$y > 0])
}

analyze_block_65 <- function(d) {
  sd(d$y[d$x1 > 0])
}

analyze_block_66 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_67 <- function(d) {
  mean(d$y[d$x2 > 0.5])
}

analyze_block_68 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_69 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_70 <- function(d) {
  table(d$g[d$x2 > 0.5])
}

analyze_block_71 <- function(d) {
  mean(d$x3[d$g == "A"], na.rm = TRUE)
}

analyze_block_72 <- function(d) {
  median(d$x1[d$y > 0])
}

analyze_block_73 <- function(d) {
  sd(d$y[d$x1 > 0])
}

analyze_block_74 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_75 <- function(d) {
  mean(d$y[d$x2 > 0.5])
}

analyze_block_76 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_77 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_78 <- function(d) {
  table(d$g[d$x1 > 1])
}

analyze_block_79 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_80 <- function(d) {
  median(d$y[d$x2 > 0])
}

analyze_block_81 <- function(d) {
  sd(d$y[d$g == "B"])
}

analyze_block_82 <- function(d) {
  length(d$x3[is.na(d$x3)])
}

analyze_block_83 <- function(d) {
  mean(d$y[d$x3 > 5], na.rm = TRUE)
}

analyze_block_84 <- function(d) {
  sd(d$x1[d$g == "C"])
}

analyze_block_85 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_86 <- function(d) {
  table(d$g[d$x2 > 0.5])
}

analyze_block_87 <- function(d) {
  mean(d$x3[d$g == "A"], na.rm = TRUE)
}

analyze_block_88 <- function(d) {
  median(d$x1[d$y > 0])
}

analyze_block_89 <- function(d) {
  sd(d$y[d$x1 > 0])
}

analyze_block_90 <- function(d) {
  # Calculate the mean of y, grouping by g
  tapply(d$y, d$g, mean)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run all the analyses
results <- list()
for (i in 1:90) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:90) {
#   cat("Block", i, ":\n")
#   print(results[[i]])
#   cat("\n")
# }
