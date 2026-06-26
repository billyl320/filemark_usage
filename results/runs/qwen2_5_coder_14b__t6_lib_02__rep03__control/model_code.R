# ---- data generation ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    g <- sample(letters[1:3], n, replace = TRUE)
    y <- 1 + 2 * x1 + 3 * x2 + rnorm(n)
    data.frame(x1, x2, g, y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    # Your existing code for block 1
}

analyze_block_2 <- function(d) {
    # Your existing code for block 2
}

# ... (other blocks remain unchanged)

analyze_block_65 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_70 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_75 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_80 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_85 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_90 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_64 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt)
}

analyze_block_69 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt)
}

analyze_block_74 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt)
}

analyze_block_79 <- function(d) {
    cnt <- sum(d$x1 > 1)
    list(count_x1_greater_than_1 = cnt)
}

analyze_block_62 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    list(group_means = gm)
}

analyze_block_87 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    list(group_means = gm)
}

analyze_block_61 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

analyze_block_66 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

analyze_block_71 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

analyze_block_76 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

analyze_block_81 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

analyze_block_86 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

analyze_block_91 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

analyze_block_96 <- function(d) {
    mx3 <- mean(d$x3, na.rm = TRUE)
    list(mean_x3 = mx3)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
# ... (other results remain unchanged)

res_65 <- analyze_block_65(d)
res_70 <- analyze_block_70(d)
res_75 <- analyze_block_75(d)
res_80 <- analyze_block_80(d)
res_85 <- analyze_block_85(d)
res_90 <- analyze_block_90(d)

res_64 <- analyze_block_64(d)
res_69 <- analyze_block_69(d)
res_74 <- analyze_block_74(d)
res_79 <- analyze_block_79(d)

res_62 <- analyze_block_62(d)
res_87 <- analyze_block_87(d)

res_61 <- analyze_block_61(d)
res_66 <- analyze_block_66(d)
res_71 <- analyze_block_71(d)
res_76 <- analyze_block_76(d)
res_81 <- analyze_block_81(d)
res_86 <- analyze_block_86(d)
res_91 <- analyze_block_91(d)
res_96 <- analyze_block_96(d)

# ---- print results ----
print(res_1)
print(res_2)
# ... (other results remain unchanged)

print(res_65)
print(res_70)
print(res_75)
print(res_80)
print(res_85)
print(res_90)

print(res_64)
print(res_69)
print(res_74)
print(res_79)

print(res_62)
print(res_87)

print(res_61)
print(res_66)
print(res_71)
print(res_76)
print(res_81)
print(res_86)
print(res_91)
print(res_96)
