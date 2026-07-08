# ---- data generation ----
make_data <- function() {
    n <- 100
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    x1 <- rnorm(n, mean = 5, sd = 2)
    x2 <- rnorm(n, mean = 3, sd = 1.5)
    y <- 2 * x1 + 1.5 * x2 + rnorm(n, mean = 0, sd = 1)
    
    data.frame(g = g, x1 = x1, x2 = x2, y = y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    # Summary statistics for x1
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    # Linear model with x1 and x2
    lm(y ~ x1 + x2, data = d)
}

analyze_block_3 <- function(d) {
    # Correlation between x1 and y
    cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
    # Histogram of x1
    hist(d$x1, main = "Histogram of x1", xlab = "x1")
}

analyze_block_5 <- function(d) {
    # Boxplot of y by g
    boxplot(y ~ g, data = d, main = "Boxplot of y by g", xlab = "Group", ylab = "y")
}

analyze_block_6 <- function(d) {
    # Scatter plot of x1 vs y
    plot(x1 ~ y, data = d, main = "Scatter plot of x1 vs y", xlab = "y", ylab = "x1")
}

analyze_block_7 <- function(d) {
    # Summary statistics for x2
    summary(d$x2)
}

analyze_block_8 <- function(d) {
    # Linear model with x1 and x2 (already included in block 2)
    lm(y ~ x1 + x2, data = d)
}

analyze_block_9 <- function(d) {
    # Correlation between x2 and y
    cor(d$x2, d$y)
}

analyze_block_10 <- function(d) {
    # Histogram of x2
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_11 <- function(d) {
    # Boxplot of y by g (already included in block 5)
    boxplot(y ~ g, data = d, main = "Boxplot of y by g", xlab = "Group", ylab = "y")
}

analyze_block_12 <- function(d) {
    # Scatter plot of x2 vs y
    plot(x2 ~ y, data = d, main = "Scatter plot of x2 vs y", xlab = "y", ylab = "x2")
}

analyze_block_13 <- function(d) {
    # Summary statistics for g
    table(d$g)
}

analyze_block_14 <- function(d) {
    # Standardize x1
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    summary(z_x1)
}

analyze_block_15 <- function(d) {
    # Count observations with x1 > 1
    sum(d$x1 > 1)
}

analyze_block_16 <- function(d) {
    # Linear model with x1 and x2 (already included in block 2)
    lm(y ~ x1 + x2, data = d)
}

analyze_block_17 <- function(d) {
    # Mean of x3 with na.rm = TRUE
    mean(d$x3, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
    # Group means of y by g using mean
    tapply(d$y, d$g, mean)
}

analyze_block_19 <- function(d) {
    # Standardize x1 (already included in block 14)
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    summary(z_x1)
}

analyze_block_20 <- function(d) {
    # Count observations with x1 > 1 (already included in block 15)
    sum(d$x1 > 1)
}

analyze_block_21 <- function(d) {
    # Linear model with x1 and x2 (already included in block 2)
    lm(y ~ x1 + x2, data = d)
}

analyze_block_22 <- function(d) {
    # Mean of x3 with na.rm = TRUE (already included in block 17)
    mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
    # Group means of y by g using mean (already included in block 18)
    tapply(d$y, d$g, mean)
}

analyze_block_24 <- function(d) {
    # Standardize x1 (already included in block 14)
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    summary(z_x1)
}

analyze_block_25 <- function(d) {
    # Count observations with x1 > 1 (already included in block 15)
    sum(d$x1 > 1)
}

analyze_block_26 <- function(d) {
    # Linear model with x1 and x2
    lm(y ~ x1 + x2, data = d)
}

analyze_block_27 <- function(d) {
    # Mean of x3 with na.rm = TRUE (already included in block 17)
    mean(d$x3, na.rm = TRUE)
}

analyze_block_28 <- function(d) {
    # Group means of y by g using mean (already included in block 18)
    tapply(d$y, d$g, mean)
}

analyze_block_29 <- function(d) {
    # Standardize x1 (already included in block 14)
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    summary(z_x1)
}

analyze_block_30 <- function(d) {
    # Count observations with x1 > 1
    sum(d$x1 > 1)
}

analyze_block_31 <- function(d) {
    # Linear model with x1 and x2 (already included in block 26)
    lm(y ~ x1 + x2, data = d)
}

analyze_block_32 <- function(d) {
    # Mean of x3 with na.rm = TRUE (already included in block 17)
    mean(d$x3, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
    # Group means of y by g using mean (already included in block 18)
    tapply(d$y, d$g, mean)
}

analyze_block_34 <- function(d) {
    # Standardize x1 (already included in block 14)
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    summary(z_x1)
}

analyze_block_35 <- function(d) {
    # Count observations with x1 > 1 (already included in block 30)
    sum(d$x1 > 1)
}

analyze_block_36 <- function(d) {
    # Linear model with x1 and x2 (already included in block 26)
    lm(y ~ x1 + x2, data = d)
}

analyze_block_37 <- function(d) {
    # Mean of x3 with na.rm = TRUE (already included in block 17)
    mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
    # Group means of y by g using mean
    tapply(d$y, d$g, mean)
}

analyze_block_39 <- function(d) {
    # Standardize x1 (already included in block 14)
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    summary(z_x1)
}

analyze_block_40 <- function(d) {
    # Count observations with x1 > 1 (already included in block 30)
    sum(d$x1 > 1)
}

analyze_block_41 <- function(d) {
    # Linear model with x1 and x2 (already included in block 26)
    lm(y ~ x1 + x2, data = d)
}

analyze_block_42 <- function(d) {
    # Mean of x3 with na.rm = TRUE (already included in block 17)
    mean(d$x3, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
    # Group means of y by g using mean (already included in block 38)
    tapply(d$y, d$g, mean)
}

analyze_block_44 <- function(d) {
    # Standardize x1 (already included in block 14)
    z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
    summary(z_x1)
}

analyze_block_45 <- function(d) {
    # Count observations with x1 > 1 (already included in block 30)
    sum(d$x1 > 1)
}

# ---- driver code ----
set.seed(123)
d <- make_data()

res_blocks <- list()
for (i in 1:45) {
    res_blocks[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}

names(res_blocks) <- paste0("block_", seq_along(res_blocks))

# Print results
print(res_blocks)
