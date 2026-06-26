# ---- data generation ----
make_data <- function() {
    set.seed(42)
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    d <- data.frame(x1, x2, y, g)
    return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 1]
    summary(m)
}

analyze_block_2 <- function(d) {
    cor(d$x1, d$y)                          # [block 2]
}

analyze_block_3 <- function(d) {
    var(d$x1)                               # [block 3]
}

analyze_block_4 <- function(d) {
    sd(d$x1)                                # [block 4]
}

analyze_block_5 <- function(d) {
    range(d$x1)                             # [block 5]
}

analyze_block_6 <- function(d) {
    quantile(d$x1, probs = c(0.25, 0.75))   # [block 6]
}

analyze_block_7 <- function(d) {
    hist(d$x1)                              # [block 7]
}

analyze_block_8 <- function(d) {
    boxplot(d$x1 ~ d$g)                     # [block 8]
}

analyze_block_9 <- function(d) {
    plot(d$x1, d$y)                         # [block 9]
}

analyze_block_10 <- function(d) {
    lm(y ~ x2, data = d)                    # [block 10]
}

analyze_block_11 <- function(d) {
    cor.test(d$x1, d$y)                     # [block 11]
}

analyze_block_12 <- function(d) {
    t.test(d$y[d$g == "A"], d$y[d$g == "B"])# [block 12]
}

analyze_block_13 <- function(d) {
    mean(d$y)                               # [block 13]
}

analyze_block_14 <- function(d) {
    median(d$y)                             # [block 14]
}

analyze_block_15 <- function(d) {
    sd(d$y)                                 # [block 15]
}

analyze_block_16 <- function(d) {
    var(d$y)                                # [block 16]
}

analyze_block_17 <- function(d) {
    mean(d$x3, na.rm = TRUE)                # [block 17]
}

analyze_block_18 <- function(d) {
    median(d$x3, na.rm = TRUE)              # [block 18]
}

analyze_block_19 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 19]
}

analyze_block_20 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 20]
    return(cnt)
}

analyze_block_21 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 21]
    summary(m)
}

analyze_block_22 <- function(d) {
    mean(d$x3, na.rm = TRUE)                # [block 22]
}

analyze_block_23 <- function(d) {
    median(d$x3, na.rm = TRUE)              # [block 23]
}

analyze_block_24 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 24]
}

analyze_block_25 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 25]
    return(cnt)
}

analyze_block_26 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 26]
    summary(m)
}

analyze_block_27 <- function(d) {
    mean(d$x3, na.rm = TRUE)                # [block 27]
}

analyze_block_28 <- function(d) {
    gm <- tapply(d$y, d$g, mean)             # [block 28]
    return(gm)
}

analyze_block_29 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 29]
}

analyze_block_30 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 30]
    return(cnt)
}

analyze_block_31 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 31]
    summary(m)
}

analyze_block_32 <- function(d) {
    mean(d$x3, na.rm = TRUE)                # [block 32]
}

analyze_block_33 <- function(d) {
    median(d$x3, na.rm = TRUE)              # [block 33]
}

analyze_block_34 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 34]
}

analyze_block_35 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 35]
    return(cnt)
}

analyze_block_36 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 36]
    summary(m)
}

analyze_block_37 <- function(d) {
    mu <- mean(d$x3, na.rm = TRUE)           # [block 37]
    return(mu)
}

analyze_block_38 <- function(d) {
    median(d$x3, na.rm = TRUE)              # [block 38]
}

analyze_block_39 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 39]
}

analyze_block_40 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 40]
    return(cnt)
}

analyze_block_41 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 41]
    summary(m)
}

analyze_block_42 <- function(d) {
    mean(d$x3, na.rm = TRUE)                # [block 42]
}

analyze_block_43 <- function(d) {
    median(d$x3, na.rm = TRUE)              # [block 43]
}

analyze_block_44 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 44]
}

analyze_block_45 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 45]
    return(cnt)
}

analyze_block_46 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 46]
    summary(m)
}

analyze_block_47 <- function(d) {
    mean(d$x3, na.rm = TRUE)                # [block 47]
}

analyze_block_48 <- function(d) {
    median(d$x3, na.rm = TRUE)              # [block 48]
}

analyze_block_49 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 49]
}

analyze_block_50 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 50]
    return(cnt)
}

analyze_block_51 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)            # [block 51]
    summary(m)
}

analyze_block_52 <- function(d) {
    mean(d$x3, na.rm = TRUE)                # [block 52]
}

analyze_block_53 <- function(d) {
    median(d$x3, na.rm = TRUE)              # [block 53]
}

analyze_block_54 <- function(d) {
    sd(d$x3, na.rm = TRUE)                  # [block 54]
}

analyze_block_55 <- function(d) {
    cnt <- sum(d$x1 > 1)                    # [block 55]
    return(cnt)
}

# ---- driver code ----
d <- make_data()
res <- lapply(1:55, function(i) {
    fn_name <- paste0("analyze_block_", i)
    do.call(fn_name, list(d))
})
names(res) <- paste0("block", 1:55)

# Print the results for verification
print(res)
