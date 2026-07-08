# ---- functions ----
analyze_block_1 <- function(d) { mean(d$x1) }
analyze_block_2 <- function(d) { sd(d$x1) }
analyze_block_3 <- function(d) { mean(d$x2) }
analyze_block_4 <- function(d) { sd(d$x2) }
analyze_block_5 <- function(d) { mean(d$x3) }
analyze_block_6 <- function(d) { sd(d$x3) }
analyze_block_7 <- function(d) { cor(d$x1, d$x2) }
analyze_block_8 <- function(d) { cor(d$x1, d$x3) }
analyze_block_9 <- function(d) { cor(d$x2, d$x3) }
analyze_block_10 <- function(d) { mean(d$x1) }
analyze_block_11 <- function(d) { sd(d$x1) }
analyze_block_12 <- function(d) { mean(d$x2) }
analyze_block_13 <- function(d) { sd(d$x2) }
analyze_block_14 <- function(d) { mean(d$x3) }
analyze_block_15 <- function(d) { sd(d$x3) }
analyze_block_16 <- function(d) { cor(d$x1, d$x2) }
analyze_block_17 <- function(d) { cor(d$x1, d$x3) }
analyze_block_18 <- function(d) { cor(d$x2, d$x3) }
analyze_block_19 <- function(d) { mean(d$x1) }
analyze_block_20 <- function(d) { sd(d$x1) }
analyze_block_21 <- function(d) { mean(d$x2) }
analyze_block_22 <- function(d) { sd(d$x2) }
analyze_block_23 <- function(d) { mean(d$x3) }
analyze_block_24 <- function(d) { sd(d$x3) }
analyze_block_25 <- function(d) { cor(d$x1, d$x2) }
analyze_block_26 <- function(d) { cor(d$x1, d$x3) }
analyze_block_27 <- function(d) { cor(d$x2, d$x3) }
analyze_block_28 <- function(d) { mean(d$x1) }
analyze_block_29 <- function(d) { sd(d$x1) }
analyze_block_30 <- function(d) { mean(d$x2) }
analyze_block_31 <- function(d) { sd(d$x2) }
analyze_block_32 <- function(d) { mean(d$x3) }
analyze_block_33 <- function(d) { sd(d$x3) }
analyze_block_34 <- function(d) { cor(d$x1, d$x2) }
analyze_block_35 <- function(d) { cor(d$x1, d$x3) }
analyze_block_36 <- function(d) { cor(d$x2, d$x3) }
analyze_block_37 <- function(d) { mean(d$x1) }
analyze_block_38 <- function(d) { sd(d$x1) }
analyze_block_39 <- function(d) { mean(d$x2) }
analyze_block_40 <- function(d) { sd(d$x2) }
analyze_block_41 <- function(d) { mean(d$x3) }
analyze_block_42 <- function(d) { sd(d$x3) }
analyze_block_43 <- function(d) { cor(d$x1, d$x2) }
analyze_block_44 <- function(d) { cor(d$x1, d$x3) }
analyze_block_45 <- function(d) { cor(d$x2, d$x3) }
analyze_block_46 <- function(d) { mean(d$x1) }
analyze_block_47 <- function(d) { sd(d$x1) }
analyze_block_48 <- function(d) { mean(d$x2) }
analyze_block_49 <- function(d) { sd(d$x2) }
analyze_block_50 <- function(d) { mean(d$x3) }
analyze_block_51 <- function(d) { sd(d$x3) }
analyze_block_52 <- function(d) { cor(d$x1, d$x2) }
analyze_block_53 <- function(d) { cor(d$x1, d$x3) }
analyze_block_54 <- function(d) { cor(d$x2, d$x3) }
analyze_block_55 <- function(d) { mean(d$x1) }
analyze_block_56 <- function(d) { sd(d$x1) }
analyze_block_57 <- function(d) { mean(d$x2) }
analyze_block_58 <- function(d) { sd(d$x2) }
analyze_block_59 <- function(d) { mean(d$x3) }
analyze_block_60 <- function(d) { sd(d$x3) }
analyze_block_61 <- function(d) { cor(d$x1, d$x2) }
analyze_block_62 <- function(d) { cor(d$x1, d$x3) }
analyze_block_63 <- function(d) { cor(d$x2, d$x3) }
analyze_block_64 <- function(d) { mean(d$x1) }
analyze_block_65 <- function(d) { sd(d$x1) }
analyze_block_66 <- function(d) { mean(d$x2) }
analyze_block_67 <- function(d) { sd(d$x2) }
analyze_block_68 <- function(d) { mean(d$x3) }
analyze_block_69 <- function(d) { sd(d$x3) }
analyze_block_70 <- function(d) { cor(d$x1, d$x2) }
analyze_block_71 <- function(d) { cor(d$x1, d$x3) }
analyze_block_72 <- function(d) { cor(d$x2, d$x3) }
analyze_block_73 <- function(d) { mean(d$x1) }
analyze_block_74 <- function(d) { sd(d$x1) }
analyze_block_75 <- function(d) { mean(d$x2) }
analyze_block_76 <- function(d) { sd(d$x2) }
analyze_block_77 <- function(d) { mean(d$x3) }
analyze_block_78 <- function(d) { sd(d$x3) }
analyze_block_79 <- function(d) { cor(d$x1, d$x2) }
analyze_block_80 <- function(d) { cor(d$x1, d$x3) }
analyze_block_81 <- function(d) { cor(d$x2, d$x3) }
analyze_block_82 <- function(d) { mean(d$x1) }
analyze_block_83 <- function(d) { sd(d$x1) }
analyze_block_84 <- function(d) { mean(d$x2) }
analyze_block_85 <- function(d) { sd(d$x2) }
analyze_block_86 <- function(d) { mean(d$x3) }
analyze_block_87 <- function(d) { sd(d$x3) }
analyze_block_88 <- function(d) { cor(d$x1, d$x2) }
analyze_block_89 <- function(d) { 
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(m$residuals^2)), r2 = summary(m)$r.squared, n = nrow(d))
}
analyze_block_90 <- function(d) { 
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(m$residuals^2)), r2 = summary(m)$r.squared, n = nrow(d))
}
analyze_block_91 <- function(d) { 
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(m$residuals^2)), r2 = summary(m)$r.squared, n = nrow(d))
}
analyze_block_92 <- function(d) { 
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(m$residuals^2)), r2 = summary(m)$r.squared, n = nrow(d))
}
analyze_block_93 <- function(d) { 
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(m$residuals^2)), r2 = summary(m)$r.squared, n = nrow(d))
}
analyze_block_94 <- function(d) { 
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(m$residuals^2)), r2 = summary(m)$r.squared, n = nrow(d))
}
analyze_block_95 <- function(d) { 
  m <- lm(y ~ x1 + x2, data = d)
  list(rmse = sqrt(mean(m$residuals^2)), r2 = summary(m)$r.squared, n = nrow(d))
}

# ---- data processing ----
analyze_block_1 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_2 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  sd(standardized_x1)
}
analyze_block_5 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_10 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_15 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_20 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_25 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_30 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_35 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_40 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_45 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_50 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_55 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_60 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_65 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_70 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_75 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_80 <- function(d) { 
  # Standardize x1 by dividing by its standard deviation
  standardized_x1 <- d$x1 / sd(d$x1)
  mean(standardized_x1)
}
analyze_block_85 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_90 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
analyze_block_95 <- function(d) { 
  # Use na.rm = TRUE for x3 mean
  mean(d$x3, na.rm = TRUE)
}
