# Function to make data
make_data <- function() {
    n <- 100
    d <- data.frame(
        x1 = rnorm(n),
        x2 = rnorm(n),
        y = rnorm(n),
        g = sample(letters[1:3], n, replace = TRUE)
    )
    # Introduce NA values in x3 for testing na.rm functionality
    d$x3 <- ifelse(runif(n) < 0.1, NA, rnorm(n))
    return(d)
}

# Analyze block functions with requested changes

analyze_block_1 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(cnt = cnt)
}

analyze_block_2 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    list(mu = mu)
}

analyze_block_3 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(cnt = cnt)
}

analyze_block_4 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# Driver code remains the same
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
