cnt <- sum(d$x1 > 0)                 # [block 20]
cnt <- sum(d$x1 > 1)                 # [block 20]
mu <- mean(d$x3)                     # [block 37]
mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
cnt <- sum(d$x1 > 0)                 # [block 65]
cnt <- sum(d$x1 > 1)                 # [block 65]
mu <- mean(d$x3)                     # [block 92]
mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
analyze_block_20 <- function(d) {
    cnt <- sum(d$x1 > 1)                 # [block 20]
    return(cnt)
}
analyze_block_37 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    return(list(mu = mu, sdv = sdv, rng = rng))
}
analyze_block_59 <- function(d) {
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
    return(z)
}
analyze_block_65 <- function(d) {
    cnt <- sum(d$x1 > 1)                 # [block 65]
    prop <- cnt / nrow(d)
    return(list(cnt = cnt, prop = prop))
}
analyze_block_92 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    return(list(mu = mu, sdv = sdv, rng = rng))
}
