# ---- data generation ----
make_data <- function() {
    n <- 100  # Number of observations
    d <- data.frame(
        x1 = rnorm(n, mean = 5, sd = 2),
        x2 = runif(n, min = 0, max = 10),
        g = sample(c("A", "B"), n, replace = TRUE)
    )
    # Add a response variable y based on x1 and x2
    d$y <- with(d, 2 * x1 + 3 * x2 + rnorm(n, mean = 0, sd = 5))
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    hist(d$x1)
}

analyze_block_3 <- function(d) {
    boxplot(d$y ~ d$g)
}

analyze_block_4 <- function(d) {
    cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
    lm(y ~ x1 + x2, data = d)
}

analyze_block_6 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_7 <- function(d) {
    plot(d$x1, d$y)
}

analyze_block_8 <- function(d) {
    ggplot(d, aes(x = x1, y = y, color = g)) + geom_point()
}

analyze_block_9 <- function(d) {
    mean(d$y[d$g == "A"])
}

analyze_block_10 <- function(d) {
    sd(d$y[d$g == "B"])
}

analyze_block_11 <- function(d) {
    t.test(y ~ g, data = d)
}

analyze_block_12 <- function(d) {
    anova(lm(y ~ g, data = d))
}

analyze_block_13 <- function(d) {
    aggregate(y ~ g, data = d, mean)
}

analyze_block_14 <- function(d) {
    sd(d$x1[d$g == "A"])
}

analyze_block_15 <- function(d) {
    length(which(d$x1 > 1))
}

analyze_block_16 <- function(d) {
    lm(y ~ x1 + x2 + g, data = d)
}

analyze_block_17 <- function(d) {
    summary(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_18 <- function(d) {
    aggregate(y ~ g, data = d, mean)
}

analyze_block_19 <- function(d) {
    length(which(d$x1 > 1))
}

analyze_block_20 <- function(d) {
    aggregate(y ~ g, data = d, mean)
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

# Print results for verification
print(res_15)  # Count observations with x1 > 1
print(res_18)  # Group means of y by g (mean, not median)
print(res_19)  # Count observations with x1 > 1
print(res_20)  # Group means of y by g (mean, not median)
