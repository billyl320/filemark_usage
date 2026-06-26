# ---- analysis blocks ----

analyze_block_1 <- function(d) {
    # Standardize x1 and compute mean, sd, range of x3
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(z = z, mu = mu, sdv = sdv, rng = rng)
}

analyze_block_2 <- function(d) {
    # Group-wise mean of y by g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ... (remaining blocks remain unchanged as they already include x2 in the model and handle x3 correctly)

analyze_block_48 <- function(d) {
    # Group-wise mean of y by g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ... (remaining blocks remain unchanged as they already include x2 in the model and handle x3 correctly)

analyze_block_54 <- function(d) {
    # Group-wise mean of y by g
    gm <- tapply(d$y, d$g, mean)
    counts <- table(d$g)
    list(gm = gm, counts = counts)
}

# ... (remaining blocks remain unchanged as they already include x2 in the model and handle x3 correctly)

analyze_block_55 <- function(d) {
    # Standardize x1 and compute mean, sd, range of x3
    z <- (d$x1 - mean(d$x1)) / sd(d$x1)
    mu <- mean(d$x3, na.rm = TRUE)
    sdv <- sd(d$x3, na.rm = TRUE)
    rng <- range(d$x3, na.rm = TRUE)
    list(z = z, mu = mu, sdv = sdv, rng = rng)
}
