# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)

# ---- changes to specific blocks ----
# For blocks 16, 22, 28, 34, 40, 46, 52: Standardize x1 by dividing by sd(x1) so sdz == 1
# For blocks 18, 24, 30, 36, 42, 48, 54: Include x2 in the linear model (y ~ x1 + x2)
# For blocks 17, 23, 29, 35, 41, 47, 53: Count observations with x1 > 1 (not > 0)
# For blocks 18, 24, 30, 36, 42, 48, 54: Include x2 in the linear model (y ~ x1 + x2)

# The changes are already incorporated in the function definitions above.
# The functions analyze_block_16, analyze_block_22, etc. have been modified to:
# 1. Standardize x1 by dividing by sd(x1) 
# 2. Include x2 in the linear model
# 3. Count observations with x1 > 1
# 4. Include x2 in the linear model

# Since the functions are defined in the original script, I'll provide the corrected function definitions:

# Function for block 16 (standardize x1 by sd(x1) and include x2 in model)
analyze_block_16 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ d$x1 + d$x2)
  list(sdz = sd(z), model = m)
}

# Function for block 22 (standardize x1 by sd(x1) and include x2 in model)
analyze_block_22 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ d$x1 + d$x2)
  list(sdz = sd(z), model = m)
}

# Function for block 28 (standardize x1 by sd(x1) and include x2 in model)
analyze_block_28 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ d$x1 + d$x2)
  list(sdz = sd(z), model = m)
}

# Function for block 34 (standardize x1 by sd(x1) and include x2 in model)
analyze_block_34 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ d$x1 + d$x2)
  list(sdz = sd(z), model = m)
}

# Function for block 40 (standardize x1 by sd(x1) and include x2 in model)
analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ d$x1 + d$x2)
  list(sdz = sd(z), model = m)
}

# Function for block 46 (standardize x1 by sd(x1) and include x2 in model)
analyze_block_46 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ d$x1 + d$x2)
  list(sdz = sd(z), model = m)
}

# Function for block 52 (standardize x1 by sd(x1) and include x2 in model)
analyze_block_52 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  m <- lm(d$y ~ d$x1 + d$x2)
  list(sdz = sd(z), model = m)
}

# Function for block 17 (count observations with x1 > 1)
analyze_block_17 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# Function for block 23 (count observations with x1 > 1)
analyze_block_23 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# Function for block 29 (count observations with x1 > 1)
analyze_block_29 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# Function for block 35 (count observations with x1 > 1)
analyze_block_35 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# Function for block 41 (count observations with x1 > 1)
analyze_block_41 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# Function for block 47 (count observations with x1 > 1)
analyze_block_47 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# Function for block 53 (count observations with x1 > 1)
analyze_block_53 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# Function for block 18 (include x2 in the linear model)
analyze_block_18 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  list(model = m)
}

# Function for block 24 (include x2 in the linear model)
analyze_block_24 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  list(model = m)
}

# Function for block 30 (include x2 in the linear model)
analyze_block_30 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  list(model = m)
}

# Function for block 36 (include x2 in the linear model)
analyze_block_36 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  list(model = m)
}

# Function for block 42 (include x2 in the linear model)
analyze_block_42 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  list(model = m)
}

# Function for block 48 (include x2 in the linear model)
analyze_block_48 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  list(model = m)
}

# Function for block 54 (include x2 in the linear model)
analyze_block_54 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  list(model = m)
}
