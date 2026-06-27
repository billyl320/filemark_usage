# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  d <- data.frame(x1, x2, x3, y)
  return(d)
}

analyze_block_1 <- function(d) {
  # Placeholder for block 1 analysis
  return(NULL)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  return(summary(m))
}

analyze_block_3 <- function(d) {
  # Placeholder for block 3 analysis
  return(NULL)
}

analyze_block_4 <- function(d) {
  # Placeholder for block 4 analysis
  return(NULL)
}

analyze_block_5 <- function(d) {
  # Placeholder for block 5 analysis
  return(NULL)
}

analyze_block_6 <- function(d) {
  # Placeholder for block 6 analysis
  return(NULL)
}

analyze_block_7 <- function(d) {
  # Placeholder for block 7 analysis
  return(NULL)
}

analyze_block_8 <- function(d) {
  # Placeholder for block 8 analysis
  return(NULL)
}

analyze_block_9 <- function(d) {
  # Placeholder for block 9 analysis
  return(NULL)
}

analyze_block_10 <- function(d) {
  # Placeholder for block 10 analysis
  return(NULL)
}

analyze_block_11 <- function(d) {
  # Placeholder for block 11 analysis
  return(NULL)
}

analyze_block_12 <- function(d) {
  # Placeholder for block 12 analysis
  return(NULL)
}

analyze_block_13 <- function(d) {
  # Placeholder for block 13 analysis
  return(NULL)
}

analyze_block_14 <- function(d) {
  # Placeholder for block 14 analysis
  return(NULL)
}

analyze_block_15 <- function(d) {
  # Placeholder for block 15 analysis
  return(NULL)
}

analyze_block_16 <- function(d) {
  # Placeholder for block 16 analysis
  return(NULL)
}

analyze_block_17 <- function(d) {
  # Placeholder for block 17 analysis
  return(NULL)
}

analyze_block_18 <- function(d) {
  # Placeholder for block 18 analysis
  return(NULL)
}

analyze_block_19 <- function(d) {
  # Placeholder for block 19 analysis
  return(NULL)
}

analyze_block_20 <- function(d) {
  # Placeholder for block 20 analysis
  return(NULL)
}

analyze_block_21 <- function(d) {
  # Placeholder for block 21 analysis
  return(NULL)
}

analyze_block_22 <- function(d) {
  # Placeholder for block 22 analysis
  return(NULL)
}

analyze_block_23 <- function(d) {
  # Placeholder for block 23 analysis
  return(NULL)
}

analyze_block_24 <- function(d) {
  # Placeholder for block 24 analysis
  return(NULL)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  return(NULL)
}

analyze_block_26 <- function(d) {
  # Placeholder for block 26 analysis
  return(NULL)
}

analyze_block_27 <- function(d) {
  # Placeholder for block 27 analysis
  return(NULL)
}

analyze_block_28 <- function(d) {
  # Placeholder for block 28 analysis
  return(NULL)
}

analyze_block_29 <- function(d) {
  # Placeholder for block 29 analysis
  return(NULL)
}

analyze_block_30 <- function(d) {
  # Placeholder for block 30 analysis
  return(NULL)
}

analyze_block_31 <- function(d) {
  # Placeholder for block 31 analysis
  return(NULL)
}

analyze_block_32 <- function(d) {
  # Placeholder for block 32 analysis
  return(NULL)
}

analyze_block_33 <- function(d) {
  # Placeholder for block 33 analysis
  return(NULL)
}

analyze_block_34 <- function(d) {
  # Placeholder for block 34 analysis
  return(NULL)
}

analyze_block_35 <- function(d) {
  # Placeholder for block 35 analysis
  return(NULL)
}

analyze_block_36 <- function(d) {
  # Placeholder for block 36 analysis
  return(NULL)
}

analyze_block_37 <- function(d) {
  # Placeholder for block 37 analysis
  return(NULL)
}

analyze_block_38 <- function(d) {
  # Placeholder for block 38 analysis
  return(NULL)
}

analyze_block_39 <- function(d) {
  # Placeholder for block 39 analysis
  return(NULL)
}

analyze_block_40 <- function(d) {
  # Placeholder for block 40 analysis
  return(NULL)
}

analyze_block_41 <- function(d) {
  # Placeholder for block 41 analysis
  return(NULL)
}

analyze_block_42 <- function(d) {
  # Placeholder for block 42 analysis
  return(NULL)
}

analyze_block_43 <- function(d) {
  # Placeholder for block 43 analysis
  return(NULL)
}

analyze_block_44 <- function(d) {
  # Placeholder for block 44 analysis
  return(NULL)
}

analyze_block_45 <- function(d) {
  # Placeholder for block 45 analysis
  return(NULL)
}

analyze_block_46 <- function(d) {
  # Placeholder for block 46 analysis
  return(NULL)
}

analyze_block_47 <- function(d) {
  # Placeholder for block 47 analysis
  return(NULL)
}

analyze_block_48 <- function(d) {
  # Placeholder for block 48 analysis
  return(NULL)
}

analyze_block_49 <- function(d) {
  # Placeholder for block 49 analysis
  return(NULL)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  return(NULL)
}

analyze_block_51 <- function(d) {
  # Placeholder for block 51 analysis
  return(NULL)
}

analyze_block_52 <- function(d) {
  # Placeholder for block 52 analysis
  return(NULL)
}

analyze_block_53 <- function(d) {
  # Placeholder for block 53 analysis
  return(NULL)
}

analyze_block_54 <- function(d) {
  # Placeholder for block 54 analysis
  return(NULL)
}

analyze_block_55 <- function(d) {
  # Placeholder for block 55 analysis
  return(NULL)
}

analyze_block_56 <- function(d) {
  # Placeholder for block 56 analysis
  return(NULL)
}

analyze_block_57 <- function(d) {
  # Placeholder for block 57 analysis
  return(NULL)
}

analyze_block_58 <- function(d) {
  # Placeholder for block 58 analysis
  return(NULL)
}

analyze_block_59 <- function(d) {
  # Placeholder for block 59 analysis
  return(NULL)
}

analyze_block_60 <- function(d) {
  # Placeholder for block 60 analysis
  return(NULL)
}

analyze_block_61 <- function(d) {
  # Placeholder for block 61 analysis
  return(NULL)
}

analyze_block_62 <- function(d) {
  # Placeholder for block 62 analysis
  return(NULL)
}

analyze_block_63 <- function(d) {
  # Placeholder for block 63 analysis
  return(NULL)
}

analyze_block_64 <- function(d) {
  # Placeholder for block 64 analysis
  return(NULL)
}

analyze_block_65 <- function(d) {
  # Placeholder for block 65 analysis
  return(NULL)
}

analyze_block_66 <- function(d) {
  # Placeholder for block 66 analysis
  return(NULL)
}

analyze_block_67 <- function(d) {
  # Placeholder for block 67 analysis
  return(NULL)
}

analyze_block_68 <- function(d) {
  # Placeholder for block 68 analysis
  return(NULL)
}

analyze_block_69 <- function(d) {
  # Placeholder for block 69 analysis
  return(NULL)
}

analyze_block_70 <- function(d) {
  # Placeholder for block 70 analysis
  return(NULL)
}

analyze_block_71 <- function(d) {
  # Placeholder for block 71 analysis
  return(NULL)
}

analyze_block_72 <- function(d) {
  # Placeholder for block 72 analysis
  return(NULL)
}

analyze_block_73 <- function(d) {
  # Placeholder for block 73 analysis
  return(NULL)
}

analyze_block_74 <- function(d) {
  # Placeholder for block 74 analysis
  return(NULL)
}

analyze_block_75 <- function(d) {
  # Placeholder for block 75 analysis
  return(NULL)
}

analyze_block_76 <- function(d) {
  # Placeholder for block 76 analysis
  return(NULL)
}

analyze_block_77 <- function(d) {
  # Placeholder for block 77 analysis
  return(NULL)
}

analyze_block_78 <- function(d) {
  # Placeholder for block 78 analysis
  return(NULL)
}

analyze_block_79 <- function(d) {
  # Placeholder for block 79 analysis
  return(NULL)
}

analyze_block_80 <- function(d) {
  # Placeholder for block 80 analysis
  return(NULL)
}

analyze_block_81 <- function(d) {
  # Placeholder for block 81 analysis
  return(NULL)
}

analyze_block_82 <- function(d) {
  # Placeholder for block 82 analysis
  return(NULL)
}

analyze_block_83 <- function(d) {
  # Placeholder for block 83 analysis
  return(NULL)
}

analyze_block_84 <- function(d) {
  # Placeholder for block 84 analysis
  return(NULL)
}

analyze_block_85 <- function(d) {
  # Placeholder for block 85 analysis
  return(NULL)
}

analyze_block_86 <- function(d) {
  # Placeholder for block 86 analysis
  return(NULL)
}

analyze_block_87 <- function(d) {
  # Placeholder for block 87 analysis
  return(NULL)
}

analyze_block_88 <- function(d) {
  # Placeholder for block 88 analysis
  return(NULL)
}

analyze_block_89 <- function(d) {
  # Placeholder for block 89 analysis
  return(NULL)
}

analyze_block_90 <- function(d) {
  # Placeholder for block 90 analysis
  return(NULL)
}

analyze_block_91 <- function(d) {
  # Placeholder for block 91 analysis
  return(NULL)
}

analyze_block_92 <- function(d) {
  # Placeholder for block 92 analysis
  return(NULL)
}

analyze_block_93 <- function(d) {
  # Placeholder for block 93 analysis
  return(NULL)
}

analyze_block_94 <- function(d) {
  # Placeholder for block 94 analysis
  return(NULL)
}

analyze_block_95 <- function(d) {
  # Placeholder for block 95 analysis
  return(NULL)
}

analyze_block_96 <- function(d) {
  # Placeholder for block 96 analysis
  return(NULL)
}

analyze_block_97 <- function(d) {
  # Placeholder for block 97 analysis
  return(NULL)
}

analyze_block_98 <- function(d) {
  # Placeholder for block 98 analysis
  return(NULL)
}

analyze_block_99 <- function(d) {
  # Placeholder for block 99 analysis
  return(NULL)
}

analyze_block_100 <- function(d) {
  # Placeholder for block 100 analysis
  return(NULL)
}

# ---- main ----
d <- make_data()

# Apply the analysis blocks
results <- list()
for (i in 1:100) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (or do something else with them)
print(results)
