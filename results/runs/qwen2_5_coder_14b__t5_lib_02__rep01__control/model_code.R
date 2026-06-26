# Function to make data
make_data <- function() {
    set.seed(42)
    n <- 1000
    d <- data.frame(
        x1 = rnorm(n),
        x2 = runif(n),
        y = rpois(n, lambda=3),
        g = sample(c("A", "B"), size=n, replace=TRUE)
    )
    # Introduce some NA values in x3
    d$x3 <- rnorm(n)
    d$x3[sample(1:n, 50)] <- NA
    return(d)
}

# Analyze block functions with requested changes

analyze_block_1 <- function(d) {
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    list(count = cnt)
}

analyze_block_2 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mu_x3)
}

analyze_block_3 <- function(d) {
    cnt <- sum(d$x1 > 1, na.rm = TRUE)
    list(count = cnt)
}

analyze_block_4 <- function(d) {
    gm_y_by_g <- tapply(d$y, d$g, mean, na.rm = TRUE)
    list(group_means = gm_y_by_g)
}

# ---- driver ----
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
