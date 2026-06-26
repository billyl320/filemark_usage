# ---- data generation ----
make_data <- function() {
    n <- 100
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        x3 = rnorm(n, mean = NA, sd = 1), # Introduce some missing values in x3
        g = sample(c("A", "B"), n, replace = TRUE)
    )
    d$y <- 0.5 * d$x1 + 0.3 * d$x2 + rnorm(n) # Linear relationship with noise
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    mean_x1 <- mean(d$x1, na.rm = TRUE)
    sd_x1 <- sd(d$x1, na.rm = TRUE)
    z_x1 <- (d$x1 - mean_x1) / sd_x1
    return(list(mean_x1 = mean_x1, sd_x1 = sd_x1, z_x1 = z_x1))
}

analyze_block_2 <- function(d) {
    mean_x2 <- mean(d$x2, na.rm = TRUE)
    sd_x2 <- sd(d$x2, na.rm = TRUE)
    z_x2 <- (d$x2 - mean_x2) / sd_x2
    return(list(mean_x2 = mean_x2, sd_x2 = sd_x2, z_x2 = z_x2))
}

analyze_block_3 <- function(d) {
    mean_y <- mean(d$y, na.rm = TRUE)
    sd_y <- sd(d$y, na.rm = TRUE)
    z_y <- (d$y - mean_y) / sd_y
    return(list(mean_y = mean_y, sd_y = sd_y, z_y = z_y))
}

analyze_block_4 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    z_x3 <- (d$x3 - mean_x3) / sd_x3
    return(list(mean_x3 = mean_x3, sd_x3 = sd_x3, z_x3 = z_x3))
}

analyze_block_5 <- function(d) {
    model <- lm(y ~ x1 + x2, data = d)
    summary(model)
}

# Additional blocks with changes applied
analyze_block_60 <- function(d) {
    mean_x1 <- mean(d$x1, na.rm = TRUE)
    sd_x1 <- sd(d$x1, na.rm = TRUE)
    z_x1 <- (d$x1 - mean_x1) / sd_x1
    return(list(mean_x1 = mean_x1, sd_x1 = sd_x1, z_x1 = z_x1))
}

analyze_block_65 <- function(d) {
    mean_x3 <- mean(d$x3, na.rm = TRUE)
    return(list(mean_x3 = mean_x3))
}

analyze_block_71 <- function(d) {
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    return(list(cnt = cnt))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_60 <- analyze_block_60(d)
res_65 <- analyze_block_65(d)
res_71 <- analyze_block_71(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5$coefficients) # Coefficients of the linear model
print(res_60$mean_x1)
print(res_60$sd_x1)
print(mean(res_60$z_x1)) # Should be close to 0, sd should be close to 1
print(res_65$mean_x3) # Mean of x3 with na.rm = TRUE
print(res_71$cnt) # Count of observations with x1 > 1
