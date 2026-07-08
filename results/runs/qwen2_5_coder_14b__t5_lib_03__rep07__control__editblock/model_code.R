# ---- analyze_block_15 ----
analyze_block_15 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_18 ----
analyze_block_18 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}

# ---- analyze_block_25 ----
analyze_block_25 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(mu = mu, sdv = sdv, rng = rng)
}

# ---- analyze_block_28 ----
analyze_block_28 <- function(d) {
    cnt <- sum(d$x1 > 1)
    prop <- cnt / nrow(d)
    list(cnt = cnt, prop = prop)
}
