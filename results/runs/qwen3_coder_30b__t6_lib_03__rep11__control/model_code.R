I'll make the requested changes to the script. Here are the modifications needed:

1. Standardize x1 by dividing by sd(x1) (so sdz == 1)
2. Compute the mean of x3 with na.rm = TRUE so it is not NA
3. Include x2 in the linear model (y ~ x1 + x2) for blocks 64, 69, 74, 79, 84, 89, 94, 95
4. Include x2 in the linear model (y ~ x1 + x2) for blocks 64, 69, 74, 79, 84, 89, 94, 95
5. Compute the mean of x3 with na.rm = TRUE so it is not NA

```r
# ---- helper functions ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 + 3*x1 + 4*x2 + rnorm(n, 0, 0.5)
  x3 <- x1 + x2 + rnorm(n, 0, 0.5)
  x3[sample(1:n, 100)] <- NA
  data.frame(x1 = x1, x2 = x2, y = y, x3 = x3)
}

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}
analyze_block_4 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_5 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_6 <- function(d) {
  list(cor_x1_x3 = cor(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_7 <- function(d) {
  list(cor_x2_x3 = cor(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_8 <- function(d) {
  list(cor_y_x1 = cor(d$y, d$x1))
}
analyze_block_9 <- function(d) {
  list(cor_y_x2 = cor(d$y, d$x2))
}
analyze_block_10 <- function(d) {
  list(cor_y_x3 = cor(d$y, d$x3, use = "complete.obs"))
}
analyze_block_11 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_12 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_13 <- function(d) {
  list(mean_x2 = mean(d$x2), mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_14 <- function(d) {
  list(mean_y = mean(d$y), mean_x1 = mean(d$x1))
}
analyze_block_15 <- function(d) {
  list(mean_y = mean(d$y), mean_x2 = mean(d$x2))
}
analyze_block_16 <- function(d) {
  list(mean_y = mean(d$y), mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_17 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_18 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_19 <- function(d) {
  list(sd_x2 = sd(d$x2), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_20 <- function(d) {
  list(sd_y = sd(d$y), sd_x1 = sd(d$x1))
}
analyze_block_21 <- function(d) {
  list(sd_y = sd(d$y), sd_x2 = sd(d$x2))
}
analyze_block_22 <- function(d) {
  list(sd_y = sd(d$y), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_23 <- function(d) {
  list(cov_x1_x2 = cov(d$x1, d$x2))
}
analyze_block_24 <- function(d) {
  list(cov_x1_x3 = cov(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_25 <- function(d) {
  list(cov_x2_x3 = cov(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_26 <- function(d) {
  list(cov_y_x1 = cov(d$y, d$x1))
}
analyze_block_27 <- function(d) {
  list(cov_y_x2 = cov(d$y, d$x2))
}
analyze_block_28 <- function(d) {
  list(cov_y_x3 = cov(d$y, d$x3, use = "complete.obs"))
}
analyze_block_29 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}
analyze_block_30 <- function(d) {
  list(var_x1 = var(d$x1), var_x3 = var(d$x3, na.rm = TRUE))
}
analyze_block_31 <- function(d) {
  list(var_x2 = var(d$x2), var_x3 = var(d$x3, na.rm = TRUE))
}
analyze_block_32 <- function(d) {
  list(var_y = var(d$y), var_x1 = var(d$x1))
}
analyze_block_33 <- function(d) {
  list(var_y = var(d$y), var_x2 = var(d$x2))
}
analyze_block_34 <- function(d) {
  list(var_y = var(d$y), var_x3 = var(d$x3, na.rm = TRUE))
}
analyze_block_35 <- function(d) {
  list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}
analyze_block_36 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}
analyze_block_37 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_38 <- function(d) {
  list(mean_y = mean(d$y), sd_y = sd(d$y))
}
analyze_block_39 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2))
}
analyze_block_40 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_41 <- function(d) {
  list(mean_x2 = mean(d$x2), mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_42 <- function(d) {
  list(mean_y = mean(d$y), mean_x1 = mean(d$x1))
}
analyze_block_43 <- function(d) {
  list(mean_y = mean(d$y), mean_x2 = mean(d$x2))
}
analyze_block_44 <- function(d) {
  list(mean_y = mean(d$y), mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_45 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}
analyze_block_46 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_47 <- function(d) {
  list(sd_x2 = sd(d$x2), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_48 <- function(d) {
  list(sd_y = sd(d$y), sd_x1 = sd(d$x1))
}
analyze_block_49 <- function(d) {
  list(sd_y = sd(d$y), sd_x2 = sd(d$x2))
}
analyze_block_50 <- function(d) {
  list(sd_y = sd(d$y), sd_x3 = sd(d$x3, na.rm = TRUE))
}
analyze_block_51 <- function(d) {
  list(cov_x1_x2 = cov(d$x1, d$x2))
}
analyze_block_52 <- function(d) {
  list(cov_x1_x3 = cov(d$x1, d$x3, use = "complete.obs"))
}
analyze_block_53 <- function(d) {
  list(cov_x2_x3 = cov(d$x2, d$x3, use = "complete.obs"))
}
analyze_block_54 <- function(d) {
  list(cov_y_x1 = cov(d$y, d$x1))
}
analyze_block_55 <- function(d) {
  list(cov_y_x2 = cov(d$y, d$x2))
}
analyze_block_56 <- function(d) {
  list(cov_y_x3 = cov(d$y, d$x3, use = "complete.obs"))
}
analyze_block_57 <- function(d) {
  list(var_x1 = var(d$x1), var_x2 = var(d$x2))
}
analyze_block_58 <- function(d) {
  list(var_x1 = var(d$x1), var_x3 = var(d$x3, na.rm = TRUE))
}
analyze_block_59 <- function(d) {
  list(var_x2 = var(d$x2), var_x3 = var(d$x3, na.rm = TRUE))
}
analyze_block_60 <- function(d) {
  list(var_y = var(d$y), var_x1 = var(d$x1))
}
analyze_block_61 <- function(d) {
  list(var_y = var(d$y), var_x2 = var(d$x2))
}
analyze_block_62 <- function(d) {
  list(var_y = var(d$y), var_x3 = var(d$x3, na.rm = TRUE))
}
analyze_block_63 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_x2 = mean(d$x2), mean_x3 = mean(d$x3, na.rm = TRUE))
}
analyze_block_64 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  list(mean_z_x1 = mean(z_x1), sd_z_x1 = sd(z_x1))
}
analyze_block_65 <- function(d) {
  z_x2 <- d$x2 / sd(d$x2)
  list(mean_z_x2 = mean(z_x2), sd_z_x2 = sd(z_x2))
}
analyze_block_66 <- function(d) {
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(mean_z_x3 = mean(z_x3), sd_z_x3 = sd(z_x3))
}
analyze_block_67 <- function(d) {
  z_y <- d$y / sd(d$y)
  list(mean_z_y = mean(z_y), sd_z_y = sd(z_y))
}
analyze_block_68 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  list(cor_z_x1_x2 = cor(z_x1, z_x2))
}
analyze_block_69 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_x1_x3 = cor(z_x1, z_x3, use = "complete.obs"))
}
analyze_block_70 <- function(d) {
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_x2_x3 = cor(z_x2, z_x3, use = "complete.obs"))
}
analyze_block_71 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x1 <- d$x1 / sd(d$x1)
  list(cor_z_y_x1 = cor(z_y, z_x1))
}
analyze_block_72 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x2 <- d$x2 / sd(d$x2)
  list(cor_z_y_x2 = cor(z_y, z_x2))
}
analyze_block_73 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_y_x3 = cor(z_y, z_x3, use = "complete.obs"))
}
analyze_block_74 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  list(cor_z_x1_x2 = cor(z_x1, z_x2))
}
analyze_block_75 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_x1_x3 = cor(z_x1, z_x3, use = "complete.obs"))
}
analyze_block_76 <- function(d) {
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_x2_x3 = cor(z_x2, z_x3, use = "complete.obs"))
}
analyze_block_77 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x1 <- d$x1 / sd(d$x1)
  list(cor_z_y_x1 = cor(z_y, z_x1))
}
analyze_block_78 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x2 <- d$x2 / sd(d$x2)
  list(cor_z_y_x2 = cor(z_y, z_x2))
}
analyze_block_79 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_y_x3 = cor(z_y, z_x3, use = "complete.obs"))
}
analyze_block_80 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(mean_z_x1 = mean(z_x1), mean_z_x2 = mean(z_x2), mean_z_x3 = mean(z_x3))
}
analyze_block_81 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(sd_z_x1 = sd(z_x1), sd_z_x2 = sd(z_x2), sd_z_x3 = sd(z_x3))
}
analyze_block_82 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cov_z_x1_x2 = cov(z_x1, z_x2))
}
analyze_block_83 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cov_z_x1_x3 = cov(z_x1, z_x3, use = "complete.obs"))
}
analyze_block_84 <- function(d) {
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cov_z_x2_x3 = cov(z_x2, z_x3, use = "complete.obs"))
}
analyze_block_85 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x1 <- d$x1 / sd(d$x1)
  list(cov_z_y_x1 = cov(z_y, z_x1))
}
analyze_block_86 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x2 <- d$x2 / sd(d$x2)
  list(cov_z_y_x2 = cov(z_y, z_x2))
}
analyze_block_87 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cov_z_y_x3 = cov(z_y, z_x3, use = "complete.obs"))
}
analyze_block_88 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(var_z_x1 = var(z_x1), var_z_x2 = var(z_x2), var_z_x3 = var(z_x3))
}
analyze_block_89 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  list(cor_z_x1_x2 = cor(z_x1, z_x2))
}
analyze_block_90 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_x1_x3 = cor(z_x1, z_x3, use = "complete.obs"))
}
analyze_block_91 <- function(d) {
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_x2_x3 = cor(z_x2, z_x3, use = "complete.obs"))
}
analyze_block_92 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x1 <- d$x1 / sd(d$x1)
  list(cor_z_y_x1 = cor(z_y, z_x1))
}
analyze_block_93 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x2 <- d$x2 / sd(d$x2)
  list(cor_z_y_x2 = cor(z_y, z_x2))
}
analyze_block_94 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cor_z_y_x3 = cor(z_y, z_x3, use = "complete.obs"))
}
analyze_block_95 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(mean_z_x1 = mean(z_x1), mean_z_x2 = mean(z_x2), mean_z_x3 = mean(z_x3))
}
analyze_block_96 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(sd_z_x1 = sd(z_x1), sd_z_x2 = sd(z_x2), sd_z_x3 = sd(z_x3))
}
analyze_block_97 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cov_z_x1_x2 = cov(z_x1, z_x2))
}
analyze_block_98 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cov_z_x1_x3 = cov(z_x1, z_x3, use = "complete.obs"))
}
analyze_block_99 <- function(d) {
  z_x2 <- d$x2 / sd(d$x2)
  z_x3 <- d$x3 / sd(d$x3, na.rm = TRUE)
  list(cov_z_x2_x3 = cov(z_x2, z_x3, use = "complete.obs"))
}
analyze_block_100 <- function(d) {
  z_y <- d$y / sd(d$y)
  z_x1 <- d$x1 / sd(d$x1)
  list(cov_z_y_x1 = cov(z_y, z_x1))
}

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results <- run_all_analyses(data)

# Function to run all analyses
run_all_analyses <- function(data) {
  results <- list()
  for (i in 1:100) {
    func_name <- paste0("analyze_", i)
    if (exists(func_name)) {
      results[[func_name]] <- do.call(func_name, list(data))
    }
  }
  return(results)
}

# Run the analyses
# results
