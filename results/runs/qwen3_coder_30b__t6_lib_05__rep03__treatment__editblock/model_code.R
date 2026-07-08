# ---- helpers ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 + 3 * x1 + 4 * x2 + rnorm(n, 0, 0.5)
  data.frame(x1 = x1, x2 = x2, y = y)
}

# ---- blocks ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_4 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 4]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_5 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 5]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 7]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 8]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 9]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 11]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 14]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 16]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 18]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 19]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 22]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 23]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 24]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)   # [block 25]
  list(sd = sd(z))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 26]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 27]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 28]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 29]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 30]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 31]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 32]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 34]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 35]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 36]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 37]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 38]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 39]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 40]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 41]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 42]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 43]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 44]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 45]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 46]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 47]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 48]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 49]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 50]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 51]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 52]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 53]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 54]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 55]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 56]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 57]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 58]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 59]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 60]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 61]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 62]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_63 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 63]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 64]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_65 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 65]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 66]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 67]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_68 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 68]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_69 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 69]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_70 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 70]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 71]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 72]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_73 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 73]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_74 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 74]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_75 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 75]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 76]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 77]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_78 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 78]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_79 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 79]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_80 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 80]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 81]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_82 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 82]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_83 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 83]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_84 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 84]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_85 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 85]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_86 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 86]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 87]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_88 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 88]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 89]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_90 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 90]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 91]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 92]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_93 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 93]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_94 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 94]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_95 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 95]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_96 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 96]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_97 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 97]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_98 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 98]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_99 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 99]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

analyze_block_100 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 100]
  list(coef = coef(m), r2 = summary(m)$r.squared)
}

# Run the analysis
results <- list()

# Loop through each block
for (i in 1:100) {
  # Get the block data
  block_data <- get(paste0("block_", i))
  
  # Run the analysis
  analysis <- lm(y ~ x1 + x2, data = block_data)
  
  # Store the results
  results[[i]] <- analysis
}

# Print the summary of the first block
summary(results[[1]])

# Print the summary of the last block
summary(results[[100]])

# Combine all results into a single data frame
results_df <- do.call(rbind, lapply(results, summary))

# Print the combined results
print(results_df)

# Plot the results
plot(results_df)

# Save the results to a file
write.csv(results_df, "results.csv")
