# ---- functions ----
analyze_block_1 <- function(d) {
  list(n = nrow(d), p = ncol(d))
}

analyze_block_2 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}

analyze_block_3 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
  list(corr = cor(d$x1, d$x2))
}

analyze_block_5 <- function(d) {
  list(mean_y = mean(d$y))
}

analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}

analyze_block_7 <- function(d) {
  list(corr_xy = cor(d$x1, d$y))
}

analyze_block_8 <- function(d) {
  list(corr_x2y = cor(d$x2, d$y))
}

analyze_block_9 <- function(d) {
  list(mean_g = mean(d$g))
}

analyze_block_10 <- function(d) {
  list(sd_g = sd(d$g))
}

analyze_block_11 <- function(d) {
  list(corr_gy = cor(d$g, d$y))
}

analyze_block_12 <- function(d) {
  list(mean_x1_g = mean(d$x1[d$g == 1]), mean_x2_g = mean(d$x2[d$g == 1]))
}

analyze_block_13 <- function(d) {
  list(mean_x1_g0 = mean(d$x1[d$g == 0]), mean_x2_g0 = mean(d$x2[d$g == 0]))
}

analyze_block_14 <- function(d) {
  list(mean_y_g = mean(d$y[d$g == 1]))
}

analyze_block_15 <- function(d) {
  list(mean_y_g0 = mean(d$y[d$g == 0]))
}

analyze_block_16 <- function(d) {
  list(n_g1 = sum(d$g == 1), n_g0 = sum(d$g == 0))
}

analyze_block_17 <- function(d) {
  list(prop_g1 = mean(d$g == 1))
}

analyze_block_18 <- function(d) {
  list(mean_x1_y1 = mean(d$x1[d$y > 0]), mean_x2_y1 = mean(d$x2[d$y > 0]))
}

analyze_block_19 <- function(d) {
  list(mean_x1_y0 = mean(d$x1[d$y <= 0]), mean_x2_y0 = mean(d$x2[d$y <= 0]))
}

analyze_block_20 <- function(d) {
  list(mean_y_y1 = mean(d$y[d$y > 0]))
}

analyze_block_21 <- function(d) {
  list(mean_y_y0 = mean(d$y[d$y <= 0]))
}

analyze_block_22 <- function(d) {
  list(n_y1 = sum(d$y > 0), n_y0 = sum(d$y <= 0))
}

analyze_block_23 <- function(d) {
  list(prop_y1 = mean(d$y > 0))
}

analyze_block_24 <- function(d) {
  list(mean_x1_gy1 = mean(d$x1[d$g == 1 & d$y > 0]), mean_x2_gy1 = mean(d$x2[d$g == 1 & d$y > 0]))
}

analyze_block_25 <- function(d) {
  list(mean_x1_gy0 = mean(d$x1[d$g == 1 & d$y <= 0]), mean_x2_gy0 = mean(d$x2[d$g == 1 & d$y <= 0]))
}

analyze_block_26 <- function(d) {
  list(mean_x1_g0y1 = mean(d$x1[d$g == 0 & d$y > 0]), mean_x2_g0y1 = mean(d$x2[d$g == 0 & d$y > 0]))
}

analyze_block_27 <- function(d) {
  list(mean_x1_g0y0 = mean(d$x1[d$g == 0 & d$y <= 0]), mean_x2_g0y0 = mean(d$x2[d$g == 0 & d$y <= 0]))
}

analyze_block_28 <- function(d) {
  list(mean_y_gy1 = mean(d$y[d$g == 1 & d$y > 0]))
}

analyze_block_29 <- function(d) {
  list(mean_y_gy0 = mean(d$y[d$g == 1 & d$y <= 0]))
}

analyze_block_30 <- function(d) {
  list(mean_y_g0y1 = mean(d$y[d$g == 0 & d$y > 0]))
}

analyze_block_31 <- function(d) {
  list(mean_y_g0y0 = mean(d$y[d$g == 0 & d$y <= 0]))
}

analyze_block_32 <- function(d) {
  list(n_gy1 = sum(d$g == 1 & d$y > 0), n_gy0 = sum(d$g == 1 & d$y <= 0))
}

analyze_block_33 <- function(d) {
  list(n_g0y1 = sum(d$g == 0 & d$y > 0), n_g0y0 = sum(d$g == 0 & d$y <= 0))
}

analyze_block_34 <- function(d) {
  list(prop_gy1 = mean(d$g == 1 & d$y > 0))
}

analyze_block_35 <- function(d) {
  list(prop_gy0 = mean(d$g == 1 & d$y <= 0))
}

analyze_block_36 <- function(d) {
  list(prop_g0y1 = mean(d$g == 0 & d$y > 0))
}

analyze_block_37 <- function(d) {
  list(prop_g0y0 = mean(d$g == 0 & d$y <= 0))
}

analyze_block_38 <- function(d) {
  list(mean_x1_y1_g1 = mean(d$x1[d$y > 0 & d$g == 1]), mean_x2_y1_g1 = mean(d$x2[d$y > 0 & d$g == 1]))
}

analyze_block_39 <- function(d) {
  list(mean_x1_y0_g1 = mean(d$x1[d$y <= 0 & d$g == 1]), mean_x2_y0_g1 = mean(d$x2[d$y <= 0 & d$g == 1]))
}

analyze_block_40 <- function(d) {
  list(mean_x1_y1_g0 = mean(d$x1[d$y > 0 & d$g == 0]), mean_x2_y1_g0 = mean(d$x2[d$y > 0 & d$g == 0]))
}

analyze_block_41 <- function(d) {
  list(mean_x1_y0_g0 = mean(d$x1[d$y <= 0 & d$g == 0]), mean_x2_y0_g0 = mean(d$x2[d$y <= 0 & d$g == 0]))
}

analyze_block_42 <- function(d) {
  list(mean_y_y1_g1 = mean(d$y[d$y > 0 & d$g == 1]))
}

analyze_block_43 <- function(d) {
  list(mean_y_y0_g1 = mean(d$y[d$y <= 0 & d$g == 1]))
}

analyze_block_44 <- function(d) {
  list(mean_y_y1_g0 = mean(d$y[d$y > 0 & d$g == 0]))
}

analyze_block_45 <- function(d) {
  list(mean_y_y0_g0 = mean(d$y[d$y <= 0 & d$g == 0]))
}

analyze_block_46 <- function(d) {
  list(n_y1_g1 = sum(d$y > 0 & d$g == 1), n_y0_g1 = sum(d$y <= 0 & d$g == 1))
}

analyze_block_47 <- function(d) {
  list(n_y1_g0 = sum(d$y > 0 & d$g == 0), n_y0_g0 = sum(d$y <= 0 & d$g == 0))
}

analyze_block_48 <- function(d) {
  list(mean_gy = tapply(d$y, d$g, mean)) # Fixed: was median
}

analyze_block_49 <- function(d) {
  list(mean_x1_gy = tapply(d$x1, d$g, mean))
}

analyze_block_50 <- function(d) {
  list(mean_x2_gy = tapply(d$x2, d$g, mean))
}

analyze_block_51 <- function(d) {
  list(mean_y_gy = tapply(d$y, d$g, mean))
}

analyze_block_52 <- function(d) {
  list(mean_x1_gy1 = mean(d$x1[d$g == 1]), mean_x2_gy1 = mean(d$x2[d$g == 1]))
}

analyze_block_53 <- function(d) {
  list(mean_x1_gy0 = mean(d$x1[d$g == 0]), mean_x2_gy0 = mean(d$x2[d$g == 0]))
}

analyze_block_54 <- function(d) {
  list(mean_y_gy1 = mean(d$y[d$g == 1]))
}

analyze_block_55 <- function(d) {
  list(mean_y_gy0 = mean(d$y[d$g == 0]))
}

analyze_block_56 <- function(d) {
  list(n_gy1 = sum(d$g == 1), n_gy0 = sum(d$g == 0))
}

analyze_block_57 <- function(d) {
  list(prop_gy1 = mean(d$g == 1))
}

analyze_block_58 <- function(d) {
  list(prop_gy0 = mean(d$g == 0))
}

analyze_block_59 <- function(d) {
  list(mean_x1_gy1_g = mean(d$x1[d$g == 1]), mean_x2_gy1_g = mean(d$x2[d$g == 1]))
}

analyze_block_60 <- function(d) {
  list(mean_x1_gy0_g = mean(d$x1[d$g == 0]), mean_x2_gy0_g = mean(d$x2[d$g == 0]))
}

analyze_block_61 <- function(d) {
  list(mean_y_gy1_g = mean(d$y[d$g == 1]))
}

analyze_block_62 <- function(d) {
  list(mean_y_gy0_g = mean(d$y[d$g == 0]))
}

analyze_block_63 <- function(d) {
  list(n_gy1_g = sum(d$g == 1), n_gy0_g = sum(d$g == 0))
}

analyze_block_64 <- function(d) {
  list(prop_gy1_g = mean(d$g == 1))
}

analyze_block_65 <- function(d) {
  list(prop_gy0_g = mean(d$g == 0))
}

analyze_block_66 <- function(d) {
  list(mean_x1_gy1_gy = mean(d$x1[d$g == 1 & d$y > 0]), mean_x2_gy1_gy = mean(d$x2[d$g == 1 & d$y > 0]))
}

analyze_block_67 <- function(d) {
  list(mean_x1_gy0_gy = mean(d$x1[d$g == 0 & d$y > 0]), mean_x2_gy0_gy = mean(d$x2[d$g == 0 & d$y > 0]))
}

analyze_block_68 <- function(d) {
  list(mean_y_gy1_gy = mean(d$y[d$g == 1 & d$y > 0]))
}

analyze_block_69 <- function(d) {
  list(mean_y_gy0_gy = mean(d$y[d$g == 0 & d$y > 0]))
}

analyze_block_70 <- function(d) {
  list(n_gy1_gy = sum(d$g == 1 & d$y > 0), n_gy0_gy = sum(d$g == 0 & d$y > 0))
}

analyze_block_71 <- function(d) {
  list(prop_gy1_gy = mean(d$g == 1 & d$y > 0))
}

analyze_block_72 <- function(d) {
  list(prop_gy0_gy = mean(d$g == 0 & d$y > 0))
}

analyze_block_73 <- function(d) {
  list(mean_x1_gy1_gy0 = mean(d$x1[d$g == 1 & d$y <= 0]), mean_x2_gy1_gy0 = mean(d$x2[d$g == 1 & d$y <= 0]))
}

analyze_block_74 <- function(d) {
  list(mean_x1_gy0_gy0 = mean(d$x1[d$g == 0 & d$y <= 0]), mean_x2_gy0_gy0 = mean(d$x2[d$g == 0 & d$y <= 0]))
}

analyze_block_75 <- function(d) {
  list(mean_y_gy1_gy0 = mean(d$y[d$g == 1 & d$y <= 0]))
}

analyze_block_76 <- function(d) {
  list(mean_y_gy0_gy0 = mean(d$y[d$g == 0 & d$y <= 0]))
}

analyze_block_77 <- function(d) {
  list(n_gy1_gy0 = sum(d$g == 1 & d$y <= 0), n_gy0_gy0 = sum(d$g == 0 & d$y <= 0))
}

analyze_block_78 <- function(d) {
  list(prop_gy1_gy0 = mean(d$g == 1 & d$y <= 0))
}

analyze_block_79 <- function(d) {
  list(prop_gy0_gy0 = mean(d$g == 0 & d$y <= 0))
}

analyze_block_80 <- function(d) {
  list(mean_x1_gy1_gy1 = mean(d$x1[d$g == 1 & d$y > 0]), mean_x2_gy1_gy1 = mean(d$x2[d$g == 1 & d$y > 0]))
}

analyze_block_81 <- function(d) {
  list(mean_x1_gy0_gy1 = mean(d$x1[d$g == 0 & d$y > 0]), mean_x2_gy0_gy1 = mean(d$x2[d$g == 0 & d$y > 0]))
}

analyze_block_82 <- function(d) {
  list(mean_y_gy1_gy1 = mean(d$y[d$g == 1 & d$y > 0]))
}

analyze_block_83 <- function(d) {
  list(mean_y_gy0_gy1 = mean(d$y[d$g == 0 & d$y > 0]))
}

analyze_block_84 <- function(d) {
  list(n_gy1_gy1 = sum(d$g == 1 & d$y > 0), n_gy0_gy1 = sum(d$g == 0 & d$y > 0))
}

analyze_block_85 <- function(d) {
  list(prop_gy1_gy1 = mean(d$g == 1 & d$y > 0))
}

analyze_block_86 <- function(d) {
  list(prop_gy0_gy1 = mean(d$g == 0 & d$y > 0))
}

analyze_block_87 <- function(d) {
  list(mean_x1_gy1_gy0_gy = mean(d$x1[d$g == 1 & d$y <= 0]), mean_x2_gy1_gy0_gy = mean(d$x2[d$g == 1 & d$y <= 0]))
}

analyze_block_88 <- function(d) {
  list(mean_x1_gy0_gy0_gy = mean(d$x1[d$g == 0 & d$y <= 0]), mean_x2_gy0_gy0_gy = mean(d$x2[d$g == 0 & d$y <= 0]))
}

analyze_block_89 <- function(d) {
  list(mean_y_gy1_gy0_gy = mean(d$y[d$g == 1 & d$y <= 0]))
}

analyze_block_90 <- function(d) {
  list(mean_y_gy0_gy0_gy = mean(d$y[d$g == 0 & d$y <= 0]))
}

analyze_block_91 <- function(d) {
  list(n_gy1_gy0_gy = sum(d$g == 1 & d$y <= 0), n_gy0_gy0_gy = sum(d$g == 0 & d$y <= 0))
}

analyze_block_92 <- function(d) {
  list(prop_gy1_gy0_gy = mean(d$g == 1 & d$y <= 0))
}

analyze_block_93 <- function(d) {
  list(prop_gy0_gy0_gy = mean(d$g == 0 & d$y <= 0))
}

analyze_block_94 <- function(d) {
  list(mean_x1_gy1_gy1_gy = mean(d$x1[d$g == 1 & d$y > 0]), mean_x2_gy1_gy1_gy = mean(d$x2[d$g == 1 & d$y > 0]))
}

analyze_block_95 <- function(d) {
  list(mean_x1_gy0_gy1_gy = mean(d$x1[d$g == 0 & d$y > 0]), mean_x2_gy0_gy1_gy = mean(d$x2[d$g == 0 & d$y > 0]))
}

analyze_block_96 <- function(d) {
  list(mean_y_gy1_gy1_gy = mean(d$y[d$g == 1 & d$y > 0]))
}

analyze_block_97 <- function(d) {
  list(mean_y_gy0_gy1_gy = mean(d$y[d$g == 0 & d$y > 0]))
}

analyze_block_98 <- function(d) {
  list(n_gy1_gy1_gy = sum(d$g == 1 & d$y > 0), n_gy0_gy1_gy = sum(d$g == 0 & d$y > 0))
}

analyze_block_99 <- function(d) {
  list(prop_gy1_gy1_gy = mean(d$g == 1 & d$y > 0))
}

analyze_block_100 <- function(d) {
  list(prop_gy0_gy1_gy = mean(d$g == 0 & d$y > 0))
}

# Now, let's create a function that generates a random dataset and runs all the analysis
generate_and_analyze <- function(n = 1000) {
  # Generate random data
  set.seed(123)  # For reproducibility
  data <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    y = rnorm(n),
    g = sample(c(0, 1), n, replace = TRUE)
  )
  
  # Run all the analysis functions
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    results[[func_name]] <- do.call(get(func_name), list(data))
  }
  
  return(results)
}

# Run the analysis
results <- generate_and_analyze(1000)
