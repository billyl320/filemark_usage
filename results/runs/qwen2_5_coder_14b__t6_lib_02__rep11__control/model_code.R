# ---- data generation ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- runif(n, min=0, max=1)
    x3 <- sample(c(NA, rnorm(n)), size=n, replace=TRUE)
    g <- factor(sample(letters[1:5], size=n, replace=TRUE))
    y <- 2*x1 + 3*x2 + rnorm(n)
    data.frame(x1=x1, x2=x2, x3=x3, g=g, y=y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data=d)
    summary(m)$coefficients
}

analyze_block_2 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_3 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_4 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_5 <- function(d) {
    mean(d$x3, na.rm=TRUE)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
