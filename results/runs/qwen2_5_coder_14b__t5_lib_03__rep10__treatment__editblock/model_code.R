analyze_block_5 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
    sd <- sd(d$x3, na.rm = TRUE)
    return(list(mu = mu, sd = sd))
}
