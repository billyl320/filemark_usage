# Original function (before correction)
analyze_block_5 <- function(d) {
    gm <- tapply(d$y, d$g, median)       # [block 5]
    return(gm)
}

# Corrected function (after applying feedback)
analyze_block_5_corrected <- function(d) {
    gm <- tapply(d$y, d$g, mean)         # [block 5] - Changed to calculate means
    return(gm)
}
