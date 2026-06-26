# ---- data generation ----
make_data <- function() {
    n <- 100
    d <- data.frame(
        y = rnorm(n),
        x1 = rnorm(n),
        x2 = rnorm(n),
        g = sample(letters[1:3], n, replace = TRUE)
    )
    return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    # Compute the mean of y
    mean_y <- mean(d$y)
    return(mean_y)
}

analyze_block_2 <- function(d) {
    # Compute the standard deviation of x1
    sd_x1 <- sd(d$x1)
    return(sd_x1)
}

analyze_block_3 <- function(d) {
    # Compute the median of x2
    median_x2 <- median(d$x2)
    return(median_x2)
}

analyze_block_4 <- function(d) {
    # Count observations in group 'a'
    count_a <- sum(d$g == "a")
    return(count_a)
}

analyze_block_5 <- function(d) {
    # Compute the correlation between y and x1
    cor_yx1 <- cor(d$y, d$x1)
    return(cor_yx1)
}

analyze_block_6 <- function(d) {
    # Compute the range of g
    range_g <- range(d$g)
    return(range_g)
}

analyze_block_7 <- function(d) {
    # Compute the sum of y for group 'b'
    sum_y_b <- sum(d$y[d$g == "b"])
    return(sum_y_b)
}

analyze_block_8 <- function(d) {
    # Compute the variance of x1
    var_x1 <- var(d$x1)
    return(var_x1)
}

analyze_block_9 <- function(d) {
    # Compute the minimum of y
    min_y <- min(d$y)
    return(min_y)
}

analyze_block_10 <- function(d) {
    # Compute the maximum of x2
    max_x2 <- max(d$x2)
    return(max_x2)
}

analyze_block_11 <- function(d) {
    # Compute the mean of y for group 'c'
    mean_y_c <- mean(d$y[d$g == "c"])
    return(mean_y_c)
}

analyze_block_12 <- function(d) {
    # Compute the standard deviation of x2
    sd_x2 <- sd(d$x2)
    return(sd_x2)
}

analyze_block_13 <- function(d) {
    # Count observations in group 'b'
    count_b <- sum(d$g == "b")
    return(count_b)
}

analyze_block_14 <- function(d) {
    # Compute the correlation between y and x2
    cor_yx2 <- cor(d$y, d$x2)
    return(cor_yx2)
}

analyze_block_15 <- function(d) {
    # Compute the range of x1
    range_x1 <- range(d$x1)
    return(range_x1)
}

analyze_block_16 <- function(d) {
    # Compute the sum of y for group 'a'
    sum_y_a <- sum(d$y[d$g == "a"])
    return(sum_y_a)
}

analyze_block_17 <- function(d) {
    # Compute the variance of x2
    var_x2 <- var(d$x2)
    return(var_x2)
}

analyze_block_18 <- function(d) {
    # Compute the minimum of x1
    min_x1 <- min(d$x1)
    return(min_x1)
}

analyze_block_19 <- function(d) {
    # Compute the maximum of y
    max_y <- max(d$y)
    return(max_y)
}

analyze_block_20 <- function(d) {
    # Compute the mean of x2 for group 'c'
    mean_x2_c <- mean(d$x2[d$g == "c"])
    return(mean_x2_c)
}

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

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
