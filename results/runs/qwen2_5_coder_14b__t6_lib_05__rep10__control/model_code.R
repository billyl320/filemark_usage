# ---- data generation ----
make_data <- function() {
    n <- 100
    x1 <- rnorm(n)
    x2 <- rnorm(n)
    y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
    g <- sample(letters[1:4], size = n, replace = TRUE)
    x3 <- rnorm(n)
    data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
    mean_x1 <- mean(d$x1)
    list(mean_x1 = mean_x1)
}

analyze_block_2 <- function(d) {
    sd_x1 <- sd(d$x1)
    list(sd_x1 = sd_x1)
}

analyze_block_3 <- function(d) {
    median_y <- median(d$y)
    list(median_y = median_y)
}

analyze_block_4 <- function(d) {
    var_g <- var(table(d$g))
    list(var_g = var_g)
}

analyze_block_5 <- function(d) {
    cor_x1_x2 <- cor(d$x1, d$x2)
    list(cor_x1_x2 = cor_x1_x2)
}

analyze_block_6 <- function(d) {
    summary_y <- summary(d$y)
    list(summary_y = summary_y)
}

analyze_block_7 <- function(d) {
    quantile_y <- quantile(d$y, probs = c(0.25, 0.5, 0.75))
    list(quantile_y = quantile_y)
}

analyze_block_8 <- function(d) {
    range_x1 <- range(d$x1)
    list(range_x1 = range_x1)
}

analyze_block_9 <- function(d) {
    sd_x2 <- sd(d$x2)
    list(sd_x2 = sd_x2)
}

analyze_block_10 <- function(d) {
    mean_y <- mean(d$y)
    list(mean_y = mean_y)
}

analyze_block_11 <- function(d) {
    var_x1 <- var(d$x1)
    list(var_x1 = var_x1)
}

analyze_block_12 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_13 <- function(d) {
    min_y <- min(d$y)
    list(min_y = min_y)
}

analyze_block_14 <- function(d) {
    max_x1 <- max(d$x1)
    list(max_x1 = max_x1)
}

analyze_block_15 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_16 <- function(d) {
    median_x2 <- median(d$x2)
    list(median_x2 = median_x2)
}

analyze_block_17 <- function(d) {
    mean_g <- mean(table(d$g))
    list(mean_g = mean_g)
}

analyze_block_18 <- function(d) {
    var_y <- var(d$y)
    list(var_y = var_y)
}

analyze_block_19 <- function(d) {
    quantile_x1 <- quantile(d$x1, probs = c(0.25, 0.5, 0.75))
    list(quantile_x1 = quantile_x1)
}

analyze_block_20 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_21 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_22 <- function(d) {
    min_x2 <- min(d$x2)
    list(min_x2 = min_x2)
}

analyze_block_23 <- function(d) {
    max_y <- max(d$y)
    list(max_y = max_y)
}

analyze_block_24 <- function(d) {
    sd_x1 <- sd(d$x1)
    list(sd_x1 = sd_x1)
}

analyze_block_25 <- function(d) {
    median_g <- median(table(d$g))
    list(median_g = median_g)
}

analyze_block_26 <- function(d) {
    var_x2 <- var(d$x2)
    list(var_x2 = var_x2)
}

analyze_block_27 <- function(d) {
    quantile_g <- quantile(table(d$g), probs = c(0.25, 0.5, 0.75))
    list(quantile_g = quantile_g)
}

analyze_block_28 <- function(d) {
    range_x3 <- range(d$x3)
    list(range_x3 = range_x3)
}

analyze_block_29 <- function(d) {
    sd_y <- sd(d$y)
    list(sd_y = sd_y)
}

analyze_block_30 <- function(d) {
    min_x1 <- min(d$x1)
    list(min_x1 = min_x1)
}

analyze_block_31 <- function(d) {
    max_x2 <- max(d$x2)
    list(max_x2 = max_x2)
}

analyze_block_32 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_33 <- function(d) {
    median_x1 <- median(d$x1)
    list(median_x1 = median_x1)
}

analyze_block_34 <- function(d) {
    var_y <- var(d$y)
    list(var_y = var_y)
}

analyze_block_35 <- function(d) {
    quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.5, 0.75))
    list(quantile_x2 = quantile_x2)
}

analyze_block_36 <- function(d) {
    range_g <- range(table(d$g))
    list(range_g = range_g)
}

analyze_block_37 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_38 <- function(d) {
    min_y <- min(d$y)
    list(min_y = min_y)
}

analyze_block_39 <- function(d) {
    max_x1 <- max(d$x1)
    list(max_x1 = max_x1)
}

analyze_block_40 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_41 <- function(d) {
    median_x2 <- median(d$x2)
    list(median_x2 = median_x2)
}

analyze_block_42 <- function(d) {
    var_x1 <- var(d$x1)
    list(var_x1 = var_x1)
}

analyze_block_43 <- function(d) {
    quantile_g <- quantile(table(d$g), probs = c(0.25, 0.5, 0.75))
    list(quantile_g = quantile_g)
}

analyze_block_44 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_45 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_46 <- function(d) {
    min_x2 <- min(d$x2)
    list(min_x2 = min_x2)
}

analyze_block_47 <- function(d) {
    max_y <- max(d$y)
    list(max_y = max_y)
}

analyze_block_48 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_49 <- function(d) {
    median_x1 <- median(d$x1)
    list(median_x1 = median_x1)
}

analyze_block_50 <- function(d) {
    var_y <- var(d$y)
    list(var_y = var_y)
}

analyze_block_51 <- function(d) {
    quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.5, 0.75))
    list(quantile_x2 = quantile_x2)
}

analyze_block_52 <- function(d) {
    range_g <- range(table(d$g))
    list(range_g = range_g)
}

analyze_block_53 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_54 <- function(d) {
    min_y <- min(d$y)
    list(min_y = min_y)
}

analyze_block_55 <- function(d) {
    max_x1 <- max(d$x1)
    list(max_x1 = max_x1)
}

analyze_block_56 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_57 <- function(d) {
    median_x2 <- median(d$x2)
    list(median_x2 = median_x2)
}

analyze_block_58 <- function(d) {
    var_x1 <- var(d$x1)
    list(var_x1 = var_x1)
}

analyze_block_59 <- function(d) {
    quantile_g <- quantile(table(d$g), probs = c(0.25, 0.5, 0.75))
    list(quantile_g = quantile_g)
}

analyze_block_60 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_61 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_62 <- function(d) {
    min_x2 <- min(d$x2)
    list(min_x2 = min_x2)
}

analyze_block_63 <- function(d) {
    max_y <- max(d$y)
    list(max_y = max_y)
}

analyze_block_64 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_65 <- function(d) {
    median_x1 <- median(d$x1)
    list(median_x1 = median_x1)
}

analyze_block_66 <- function(d) {
    var_y <- var(d$y)
    list(var_y = var_y)
}

analyze_block_67 <- function(d) {
    quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.5, 0.75))
    list(quantile_x2 = quantile_x2)
}

analyze_block_68 <- function(d) {
    range_g <- range(table(d$g))
    list(range_g = range_g)
}

analyze_block_69 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_70 <- function(d) {
    min_y <- min(d$y)
    list(min_y = min_y)
}

analyze_block_71 <- function(d) {
    max_x1 <- max(d$x1)
    list(max_x1 = max_x1)
}

analyze_block_72 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_73 <- function(d) {
    median_x2 <- median(d$x2)
    list(median_x2 = median_x2)
}

analyze_block_74 <- function(d) {
    var_x1 <- var(d$x1)
    list(var_x1 = var_x1)
}

analyze_block_75 <- function(d) {
    quantile_g <- quantile(table(d$g), probs = c(0.25, 0.5, 0.75))
    list(quantile_g = quantile_g)
}

analyze_block_76 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_77 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_78 <- function(d) {
    min_x2 <- min(d$x2)
    list(min_x2 = min_x2)
}

analyze_block_79 <- function(d) {
    max_y <- max(d$y)
    list(max_y = max_y)
}

analyze_block_80 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_81 <- function(d) {
    median_x1 <- median(d$x1)
    list(median_x1 = median_x1)
}

analyze_block_82 <- function(d) {
    var_y <- var(d$y)
    list(var_y = var_y)
}

analyze_block_83 <- function(d) {
    quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.5, 0.75))
    list(quantile_x2 = quantile_x2)
}

analyze_block_84 <- function(d) {
    range_g <- range(table(d$g))
    list(range_g = range_g)
}

analyze_block_85 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_86 <- function(d) {
    min_y <- min(d$y)
    list(min_y = min_y)
}

analyze_block_87 <- function(d) {
    max_x1 <- max(d$x1)
    list(max_x1 = max_x1)
}

analyze_block_88 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_89 <- function(d) {
    median_x2 <- median(d$x2)
    list(median_x2 = median_x2)
}

analyze_block_90 <- function(d) {
    var_x1 <- var(d$x1)
    list(var_x1 = var_x1)
}

analyze_block_91 <- function(d) {
    quantile_g <- quantile(table(d$g), probs = c(0.25, 0.5, 0.75))
    list(quantile_g = quantile_g)
}

analyze_block_92 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_93 <- function(d) {
    sd_x3 <- sd(d$x3)
    list(sd_x3 = sd_x3)
}

analyze_block_94 <- function(d) {
    min_x2 <- min(d$x2)
    list(min_x2 = min_x2)
}

analyze_block_95 <- function(d) {
    max_y <- max(d$y)
    list(max_y = max_y)
}

analyze_block_96 <- function(d) {
    sd_g <- sd(table(d$g))
    list(sd_g = sd_g)
}

analyze_block_97 <- function(d) {
    median_x1 <- median(d$x1)
    list(median_x1 = median_x1)
}

analyze_block_98 <- function(d) {
    var_y <- var(d$y)
    list(var_y = var_y)
}

analyze_block_99 <- function(d) {
    quantile_x2 <- quantile(d$x2, probs = c(0.25, 0.5, 0.75))
    list(quantile_x2 = quantile_x2)
}

analyze_block_100 <- function(d) {
    range_g <- range(table(d$g))
    list(range_g = range_g)
}

# ---- driver code ----
d <- make_data()

results <- lapply(paste0("analyze_block_", 1:100), get, envir = .GlobalEnv)

# Print results for verification
lapply(results, print)
