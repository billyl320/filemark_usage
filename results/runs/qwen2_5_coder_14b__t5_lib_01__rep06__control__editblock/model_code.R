# ---- analyze block 15 ----
analyze_block_15 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

# ---- analyze block 23 ----
analyze_block_23 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    return(gm)
}

# ---- analyze block 45 ----
analyze_block_45 <- function(d) {
    cnt <- sum(d$x1 > 1)
    return(cnt)
}

# ---- analyze block 53 ----
analyze_block_53 <- function(d) {
    gm <- tapply(d$y, d$g, mean)
    return(gm)
}
