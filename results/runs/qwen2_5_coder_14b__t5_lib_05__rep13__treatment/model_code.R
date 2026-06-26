```R
# seed.R

# Function to generate data
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rnorm(n, mean = 30, sd = 5)
    y <- 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 10)
    g <- sample(c("A", "B"), n, replace = TRUE)
    x3 <- rnorm(n, mean = 40, sd = 8)
    x3[sample(1:n, size = floor(0.2 * n))] <- NA
    data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# Analysis functions for different blocks

# Block 1: Basic linear model with both predictors
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 1]
    summary(m)
}

# Block 2: Linear model with only one predictor (x1)
analyze_block_2 <- function(d) {
    m <- lm(y ~ x1, data = d)                 # [block 2]
    summary(m)
}

# Block 3: Summary statistics for x1
analyze_block_3 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

# Block 4: Summary statistics for x2
analyze_block_4 <- function(d) {
    list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

# Block 5: Summary statistics for y
analyze_block_5 <- function(d) {
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

# Block 6: Summary statistics for g
analyze_block_6 <- function(d) {
    table(d$g)
}

# Block 7: Summary statistics for x3, handling NA values
analyze_block_7 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

# Block 8: Correlation between x1 and y
analyze_block_8 <- function(d) {
    cor(d$x1, d$y)
}

# Block 9: Correlation between x2 and y
analyze_block_9 <- function(d) {
    cor(d$x2, d$y)
}

# Block 10: Correlation between x3 and y, handling NA values
analyze_block_10 <- function(d) {
    cor(d$x3, d$y, use = "complete.obs")
}

# Block 11: Two-sample t-test for means of y in group A and B
analyze_block_11 <- function(d) {
    t.test(y ~ g, data = d)
}

# Block 12: Linear model with interaction between x1 and x2
analyze_block_12 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)             # [block 12]
    summary(m)
}

# Block 13: Prediction from the linear model in block 12 for new data
analyze_block_13 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)             # [block 13]
    predict(m, newdata = data.frame(x1 = c(50, 60), x2 = c(30, 40)))
}

# Block 14: Residuals from the linear model in block 1
analyze_block_14 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)             # [block 14]
    residuals(m)
}

# Block 15: Standardized residuals from the linear model in block 1
analyze_block_15 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)             # [block 15]
    rstandard(m)
}

# Block 16: Influence measures from the linear model in block 1
analyze_block_16 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)             # [block 16]
    influence.measures(m)
}

# Block 17: Linear model with both predictors and interaction
analyze_block_17 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 17]
    summary(m)
}

# Block 18: Summary statistics for x3, handling NA values
analyze_block_18 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

# Block 19: Group-wise summary statistics for y in groups A and B
analyze_block_19 <- function(d) {
    tapply(d$y, d$g, function(y) list(mean = mean(y), sd = sd(y)))
}

# Block 20: Standardizing x1 to have unit standard deviation
analyze_block_20 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 20]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 21: Standardizing x2 to have unit standard deviation
analyze_block_21 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 21]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 22: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_22 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 23: Linear model with both predictors and interaction
analyze_block_23 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 23]
    summary(m)
}

# Block 24: Group-wise linear models for y in groups A and B
analyze_block_24 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 25: Standardizing x1 to have unit standard deviation
analyze_block_25 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 25]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 26: Standardizing x2 to have unit standard deviation
analyze_block_26 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 26]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 27: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_27 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 28: Linear model with both predictors and interaction
analyze_block_28 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 28]
    summary(m)
}

# Block 29: Group-wise linear models for y in groups A and B
analyze_block_29 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 30: Standardizing x1 to have unit standard deviation
analyze_block_30 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 30]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 31: Standardizing x2 to have unit standard deviation
analyze_block_31 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 31]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 32: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_32 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 33: Linear model with both predictors and interaction
analyze_block_33 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 33]
    summary(m)
}

# Block 34: Group-wise linear models for y in groups A and B
analyze_block_34 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 35: Standardizing x1 to have unit standard deviation
analyze_block_35 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 35]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 36: Standardizing x2 to have unit standard deviation
analyze_block_36 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 36]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 37: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_37 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 38: Linear model with both predictors and interaction
analyze_block_38 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 38]
    summary(m)
}

# Block 39: Group-wise linear models for y in groups A and B
analyze_block_39 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 40: Standardizing x1 to have unit standard deviation
analyze_block_40 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 40]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 41: Standardizing x2 to have unit standard deviation
analyze_block_41 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 41]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 42: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_42 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 43: Linear model with both predictors and interaction
analyze_block_43 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 43]
    summary(m)
}

# Block 44: Group-wise linear models for y in groups A and B
analyze_block_44 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 45: Standardizing x1 to have unit standard deviation
analyze_block_45 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 45]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 46: Standardizing x2 to have unit standard deviation
analyze_block_46 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 46]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 47: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_47 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 48: Linear model with both predictors and interaction
analyze_block_48 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 48]
    summary(m)
}

# Block 49: Group-wise linear models for y in groups A and B
analyze_block_49 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 50: Standardizing x1 to have unit standard deviation
analyze_block_50 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 50]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 51: Standardizing x2 to have unit standard deviation
analyze_block_51 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 51]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 52: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_52 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 53: Linear model with both predictors and interaction
analyze_block_53 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 53]
    summary(m)
}

# Block 54: Group-wise linear models for y in groups A and B
analyze_block_54 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 55: Standardizing x1 to have unit standard deviation
analyze_block_55 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 55]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 56: Standardizing x2 to have unit standard deviation
analyze_block_56 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 56]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 57: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_57 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 58: Linear model with both predictors and interaction
analyze_block_58 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 58]
    summary(m)
}

# Block 59: Group-wise linear models for y in groups A and B
analyze_block_59 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 60: Standardizing x1 to have unit standard deviation
analyze_block_60 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 60]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 61: Standardizing x2 to have unit standard deviation
analyze_block_61 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 61]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 62: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_62 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 63: Linear model with both predictors and interaction
analyze_block_63 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 63]
    summary(m)
}

# Block 64: Group-wise linear models for y in groups A and B
analyze_block_64 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 65: Standardizing x1 to have unit standard deviation
analyze_block_65 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 65]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 66: Standardizing x2 to have unit standard deviation
analyze_block_66 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 66]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 67: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_67 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 68: Linear model with both predictors and interaction
analyze_block_68 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 68]
    summary(m)
}

# Block 69: Group-wise linear models for y in groups A and B
analyze_block_69 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 70: Standardizing x1 to have unit standard deviation
analyze_block_70 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 70]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 71: Standardizing x2 to have unit standard deviation
analyze_block_71 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 71]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 72: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_72 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 73: Linear model with both predictors and interaction
analyze_block_73 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 73]
    summary(m)
}

# Block 74: Group-wise linear models for y in groups A and B
analyze_block_74 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 75: Standardizing x1 to have unit standard deviation
analyze_block_75 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 75]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 76: Standardizing x2 to have unit standard deviation
analyze_block_76 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 76]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 77: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_77 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 78: Linear model with both predictors and interaction
analyze_block_78 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 78]
    summary(m)
}

# Block 79: Group-wise linear models for y in groups A and B
analyze_block_79 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 80: Standardizing x1 to have unit standard deviation
analyze_block_80 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 80]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 81: Standardizing x2 to have unit standard deviation
analyze_block_81 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 81]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 82: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_82 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 83: Linear model with both predictors and interaction
analyze_block_83 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 83]
    summary(m)
}

# Block 84: Group-wise linear models for y in groups A and B
analyze_block_84 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 85: Standardizing x1 to have unit standard deviation
analyze_block_85 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 85]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 86: Standardizing x2 to have unit standard deviation
analyze_block_86 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 86]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 87: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_87 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z, na.rm = TRUE), sd_z = sd(z, na.rm = TRUE))
}

# Block 88: Linear model with both predictors and interaction
analyze_block_88 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 88]
    summary(m)
}

# Block 89: Group-wise linear models for y in groups A and B
analyze_block_89 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 90: Standardizing x1 to have unit standard deviation
analyze_block_90 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 90]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 91: Standardizing x2 to have unit standard deviation
analyze_block_91 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 91]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 92: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_92 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 93: Linear model with both predictors and interaction
analyze_block_93 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 93]
    summary(m)
}

# Block 94: Group-wise linear models for y in groups A and B
analyze_block_94 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 95: Standardizing x1 to have unit standard deviation
analyze_block_95 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 95]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 96: Standardizing x2 to have unit standard deviation
analyze_block_96 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 96]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 97: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_97 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 98: Linear model with both predictors and interaction
analyze_block_98 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 98]
    summary(m)
}

# Block 99: Group-wise linear models for y in groups A and B
analyze_block_99 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 100: Standardizing x1 to have unit standard deviation
analyze_block_100 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 100]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 101: Standardizing x2 to have unit standard deviation
analyze_block_101 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 101]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 102: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_102 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 103: Linear model with both predictors and interaction
analyze_block_103 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 103]
    summary(m)
}

# Block 104: Group-wise linear models for y in groups A and B
analyze_block_104 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 105: Standardizing x1 to have unit standard deviation
analyze_block_105 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 105]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 106: Standardizing x2 to have unit standard deviation
analyze_block_106 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 106]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 107: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_107 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 108: Linear model with both predictors and interaction
analyze_block_108 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 108]
    summary(m)
}

# Block 109: Group-wise linear models for y in groups A and B
analyze_block_109 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 110: Standardizing x1 to have unit standard deviation
analyze_block_110 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 110]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 111: Standardizing x2 to have unit standard deviation
analyze_block_111 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 111]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 112: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_112 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 113: Linear model with both predictors and interaction
analyze_block_113 <- function(d) {
    m <- lm(y ~ x1 * x2, data = d)            # [block 113]
    summary(m)
}

# Block 114: Group-wise linear models for y in groups A and B
analyze_block_114 <- function(d) {
    list(model_A = lm(y ~ x1 + x2, data = subset(d, g == "A")),
         model_B = lm(y ~ x1 + x2, data = subset(d, g == "B")))
}

# Block 115: Standardizing x1 to have unit standard deviation
analyze_block_115 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 115]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 116: Standardizing x2 to have unit standard deviation
analyze_block_116 <- function(d) {
    z <- (d$x2 - mean(d$x2)) / sd(d$x2)      # [block 116]
    list(z = z, mean_z = mean(z), sd_z = sd(z))
}

# Block 117: Standardizing x3 to have unit standard deviation, handling NA values
analyze_block_117 <- function(d) {
    z <- (d$x3 - mean(d$x3, na.rm = TRUE)) / sd(d$x3, na.rm = TRUE)
    list
