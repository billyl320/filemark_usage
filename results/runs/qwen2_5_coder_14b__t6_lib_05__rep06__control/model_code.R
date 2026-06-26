# ---- data generation ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 2)
    g <- sample(letters[1:4], size = n, replace = TRUE)
    x3 <- rnorm(n, mean = 5, sd = 2)
    x3[sample(1:n, size = 10)] <- NA  # Introduce some missing values
    data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis blocks ----

analyze_block_1 <- function(d) {
    list(mean_y = mean(d$y))
}

analyze_block_2 <- function(d) {
    list(sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
    list(mean_g_a = mean(d$y[d$g == 'a']))
}

analyze_block_4 <- function(d) {
    list(cor_xy = cor(d$x1, d$y))
}

analyze_block_5 <- function(d) {
    list(count_x1_gt0 = sum(d$x1 > 0))
}

# ... (other blocks remain unchanged)

analyze_block_62 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_72 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_82 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

analyze_block_92 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    list(coefficients = coef(m))
}

# ... (other blocks remain unchanged)

analyze_block_60 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

analyze_block_70 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

analyze_block_80 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

analyze_block_90 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

# ... (other blocks remain unchanged)

analyze_block_65 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

analyze_block_75 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

analyze_block_85 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

analyze_block_95 <- function(d) {
    z_x1 <- scale(d$x1)
    list(sdz = sd(z_x1), mean_zx1 = mean(z_x1))
}

# ... (other blocks remain unchanged)

analyze_block_63 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_73 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_83 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

analyze_block_93 <- function(d) {
    list(mean_x3 = mean(d$x3, na.rm = TRUE))
}

# ... (other blocks remain unchanged)

analyze_block_61 <- function(d) {
    list(count_x1_gt1 = sum(d$x1 > 1))
}

analyze_block_71 <- function(d) {
    list(count_x1_gt1 = sum(d$x1 > 1))
}

analyze_block_81 <- function(d) {
    list(count_x1_gt1 = sum(d$x1 > 1))
}

analyze_block_91 <- function(d) {
    list(count_x1_gt1 = sum(d$x1 > 1))
}

# ... (other blocks remain unchanged)

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
# ... (other results remain unchanged)
