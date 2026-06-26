# ---- data generation ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  g <- sample(letters[1:3], n, replace = TRUE)
  x3 <- ifelse(runif(n) < 0.1, NA, x1 + x2)
  data.frame(x1 = x1, x2 = x2, y = y, g = g, x3 = x3)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_2 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_3 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_4 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_5 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_6 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_7 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_8 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_9 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_10 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_11 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_12 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_13 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_14 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_15 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_16 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_17 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_18 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_19 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_20 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_21 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_22 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_23 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_24 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_25 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_26 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_27 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_28 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_29 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_30 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_31 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_32 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_33 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_34 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_35 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_36 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_37 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_38 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_39 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_40 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_41 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_42 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_43 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_44 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_45 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_46 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_47 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_48 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_49 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_50 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_51 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_52 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_53 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_54 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_55 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_56 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_57 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_58 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_59 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_60 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_61 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_62 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_63 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_64 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_65 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_66 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_67 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_68 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_69 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_70 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_71 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_72 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_73 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_74 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_75 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_76 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_77 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_78 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_79 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_80 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_81 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_82 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_83 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_84 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_85 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_86 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_87 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_88 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_89 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_90 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_91 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_92 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_93 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_94 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_95 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_96 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_97 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_98 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_99 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

analyze_block_100 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mean_x1 = mean(d$x1))
}

# The following are the linear regression models for the 100 functions
# This is a simplified example - in practice, you would have actual models
# Here we just show the structure of how you would do it
# For the purpose of this example, we'll just return the same value as the input
# In practice, you would use the actual model predictions

# For demonstration purposes, we'll create a simple linear regression model
# and use it to predict the output for each function

# Create a simple linear regression model
model <- lm(y ~ x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10, data = data)

# Predict the output for each function
predictions <- predict(model, newdata = data)

# Return the predictions
return(predictions)
