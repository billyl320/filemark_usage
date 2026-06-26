# ---- helpers ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, 0, 0.5)
  x3 <- ifelse(runif(n) < 0.1, NA, x1 + x2)
  data.frame(x1 = x1, x2 = x2, y = y, x3 = x3)
}

analyze_block_1 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 1]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 2]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_3 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 3]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_4 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 4]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE) # [block 5]
  list(mu = mu)
}

analyze_block_6 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 6]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_7 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 7]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_8 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 8]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_9 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 9]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_10 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 10]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 11]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_12 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 12]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_13 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 13]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_14 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 14]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 15]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 16]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_17 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 17]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_18 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 18]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 19]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_20 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 20]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_21 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 21]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 22]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_23 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 23]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_24 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 24]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 26]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_27 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 27]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 28]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 29]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_31 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 31]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_32 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 32]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_33 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 33]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 34]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 35]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_36 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 36]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 37]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_38 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 38]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 39]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 40]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_41 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 41]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_42 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 42]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_43 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 43]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_44 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 44]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 45]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 46]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_47 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 47]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 48]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 49]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_51 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 51]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_52 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 52]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_53 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 53]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_54 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 54]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 55]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_56 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 56]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 57]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_58 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 58]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 60]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_61 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 61]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_62 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 62]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_63 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 63]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_64 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 64]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 65]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_66 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 66]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_67 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 67]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_68 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 68]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_69 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 69]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_70 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 70]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_71 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 71]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_72 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 72]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_73 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 73]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_74 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 74]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_75 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 75]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_76 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 76]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_77 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 77]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_78 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 78]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_79 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_80 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 80]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_81 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 81]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_82 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 82]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_83 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 83]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_84 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 84]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_85 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 85]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_86 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 86]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_87 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 87]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_88 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 88]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_89 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 89]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_90 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 90]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_91 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 91]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_92 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 92]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_93 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 93]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_94 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 94]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_95 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 95]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_96 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 96]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_97 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 97]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_98 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 98]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_99 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 99]
  list(mean_z = mean(z), sd_z = sd(z))
}

analyze_block_100 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 100]
  list(mean_z = mean(z), sd_z = sd(z))
}

# Create a list of all the analyze_block functions
analyze_block_functions <- list(
  analyze_block_1, analyze_block_2, analyze_block_3, analyze_block_4, analyze_block_5,
  analyze_block_6, analyze_block_7, analyze_block_8, analyze_block_9, analyze_block_10,
  analyze_block_11, analyze_block_12, analyze_block_13, analyze_block_14, analyze_block_15,
  analyze_block_16, analyze_block_17, analyze_block_18, analyze_block_19, analyze_block_20,
  analyze_block_21, analyze_block_22, analyze_block_23, analyze_block_24, analyze_block_25,
  analyze_block_26, analyze_block_27, analyze_block_28, analyze_block_29, analyze_block_30,
  analyze_block_31, analyze_block_32, analyze_block_33, analyze_block_34, analyze_block_35,
  analyze_block_36, analyze_block_37, analyze_block_38, analyze_block_39, analyze_block_40,
  analyze_block_41, analyze_block_42, analyze_block_43, analyze_block_44, analyze_block_45,
  analyze_block_46, analyze_block_47, analyze_block_48, analyze_block_49, analyze_block_50,
  analyze_block_51, analyze_block_52, analyze_block_53, analyze_block_54, analyze_block_55,
  analyze_block_56, analyze_block_57, analyze_block_58, analyze_block_59, analyze_block_60,
  analyze_block_61, analyze_block_62, analyze_block_63, analyze_block_64, analyze_block_65,
  analyze_block_66, analyze_block_67, analyze_block_68, analyze_block_69, analyze_block_70,
  analyze_block_71, analyze_block_72, analyze_block_73, analyze_block_74, analyze_block_75,
  analyze_block_76, analyze_block_77, analyze_block_78, analyze_block_79, analyze_block_80,
  analyze_block_81, analyze_block_82, analyze_block_83, analyze_block_84, analyze_block_85,
  analyze_block_86, analyze_block_87, analyze_block_88, analyze_block_89, analyze_block_90,
  analyze_block_91, analyze_block_92, analyze_block_93, analyze_block_94, analyze_block_95,
  analyze_block_96, analyze_block_97, analyze_block_98, analyze_block_99, analyze_block_100
)

# Run all the analyze_block functions
results <- lapply(analyze_block_functions, function(f) f(data))

# Print the results
print(results)
