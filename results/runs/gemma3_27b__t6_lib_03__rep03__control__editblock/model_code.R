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
  table(d$g)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_7 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_14 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_15 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "A", ]))
}

analyze_block_17 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "B", ]))
}

analyze_block_18 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_19 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_20 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_21 <- function(d) {
  mean(d$x2[d$g == "B"])
}

analyze_block_22 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_25 <- function(d) {
  sd(d$x1)
}

analyze_block_26 <- function(d) {
  mean(d$x2)
}

analyze_block_27 <- function(d) {
  table(d$g)
}

analyze_block_28 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_29 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_30 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_33 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_34 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_35 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_36 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_37 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_38 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_39 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "A", ]))
}

analyze_block_40 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "B", ]))
}

analyze_block_41 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_42 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_43 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_44 <- function(d) {
  mean(d$x2[d$g == "B"])
}

analyze_block_45 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_46 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_47 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

analyze_block_48 <- function(d) {
  sd(d$x1)
}

analyze_block_49 <- function(d) {
  mean(d$x2)
}

analyze_block_50 <- function(d) {
  table(d$g)
}

analyze_block_51 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_52 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_53 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_56 <- function(d) {
  summary(lm(y ~ x3, data = d, na.action = na.omit))
}

analyze_block_57 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_58 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d, na.action = na.omit))
}

analyze_block_59 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d, na.action = na.omit))
}

analyze_block_60 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_61 <- function(d) {
  tapply(d$y, d$g, sd)
}

analyze_block_62 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "A", ]))
}

analyze_block_63 <- function(d) {
  summary(lm(y ~ x1, data = d[d$g == "B", ]))
}

analyze_block_64 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_65 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_66 <- function(d) {
  mean(d$x2[d$g == "A"])
}

analyze_block_67 <- function(d) {
  mean(d$x2[d$g == "B"])
}

analyze_block_68 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_69 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_70 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

# Standardize x1
analyze_block_71 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  summary(lm(y ~ x1_std, data = d))
}

# Calculate mean of x3, na.rm = TRUE
analyze_block_72 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

# Summary of linear model with x1, x2, and x3
analyze_block_73 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d, na.action = na.omit))
}

# ---- main ----
d <- make_data()

# Run all analysis blocks
results <- list()
for (i in 1:73) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:length(results)) {
#   print(paste0("Block ", i, ":"))
#   print(results[[i]])
#   print("---")
# }
