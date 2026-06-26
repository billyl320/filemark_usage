# ---- data generation ----
make_data <- function() {
    d <- data.frame(
        x1 = rnorm(100),
        x2 = rnorm(100),
        x3 = rnorm(100, mean = 5, sd = 2)
    )
    
    # Introduce some missing values in x3
    d$x3[sample(1:100, 10)] <- NA
    
    return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
    summary(d)
}

analyze_block_2 <- function(d) {
    cor(d$x1, d$x2)
}

analyze_block_3 <- function(d) {
    mean(d$x1, na.rm = TRUE)
}

analyze_block_4 <- function(d) {
    sd(d$x1)
}

analyze_block_5 <- function(d) {
    var(d$x1)
}

analyze_block_6 <- function(d) {
    min(d$x1)
}

analyze_block_7 <- function(d) {
    max(d$x1)
}

analyze_block_8 <- function(d) {
    quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
    hist(d$x1, main = "Histogram of x1", xlab = "x1")
}

analyze_block_10 <- function(d) {
    boxplot(d$x1, main = "Boxplot of x1", ylab = "x1")
}

analyze_block_11 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_12 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_13 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_14 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_15 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_16 <- function(d) {
    sd(d$x2)
}

analyze_block_17 <- function(d) {
    var(d$x2)
}

analyze_block_18 <- function(d) {
    min(d$x2)
}

analyze_block_19 <- function(d) {
    max(d$x2)
}

analyze_block_20 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_21 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_22 <- function(d) {
    boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_23 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_24 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_25 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_26 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_27 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_28 <- function(d) {
    sd(d$x2)
}

analyze_block_29 <- function(d) {
    var(d$x2)
}

analyze_block_30 <- function(d) {
    min(d$x2)
}

analyze_block_31 <- function(d) {
    max(d$x2)
}

analyze_block_32 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_33 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_34 <- function(d) {
    boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_35 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_36 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_37 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_39 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_40 <- function(d) {
    sd(d$x2)
}

analyze_block_41 <- function(d) {
    var(d$x2)
}

analyze_block_42 <- function(d) {
    min(d$x2)
}

analyze_block_43 <- function(d) {
    max(d$x2)
}

analyze_block_44 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_45 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_46 <- function(d) {
    boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_47 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_48 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_49 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_51 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_52 <- function(d) {
    sd(d$x2)
}

analyze_block_53 <- function(d) {
    var(d$x2)
}

analyze_block_54 <- function(d) {
    min(d$x2)
}

analyze_block_55 <- function(d) {
    max(d$x2)
}

analyze_block_56 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_57 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_58 <- function(d) {
    boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_59 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_60 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_61 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_62 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_63 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_64 <- function(d) {
    sd(d$x2)
}

analyze_block_65 <- function(d) {
    var(d$x2)
}

analyze_block_66 <- function(d) {
    min(d$x2)
}

analyze_block_67 <- function(d) {
    max(d$x2)
}

analyze_block_68 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_69 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_70 <- function(d) {
    boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_71 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_72 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_73 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_74 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_75 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_76 <- function(d) {
    sd(d$x2)
}

analyze_block_77 <- function(d) {
    var(d$x2)
}

analyze_block_78 <- function(d) {
    min(d$x2)
}

analyze_block_79 <- function(d) {
    max(d$x2)
}

analyze_block_80 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_81 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_82 <- function(d) {
    boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_83 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_84 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_85 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_86 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_87 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_88 <- function(d) {
    sd(d$x2)
}

analyze_block_89 <- function(d) {
    var(d$x2)
}

analyze_block_90 <- function(d) {
    min(d$x2)
}

analyze_block_91 <- function(d) {
    max(d$x2)
}

analyze_block_92 <- function(d) {
    quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_93 <- function(d) {
    hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_94 <- function(d) {
    boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_95 <- function(d) {
    summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_96 <- function(d) {
    z_scores <- scale(d$x1)
    sd(z_scores)
}

analyze_block_97 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_98 <- function(d) {
    sum(is.na(d$x3))
}

analyze_block_99 <- function(d) {
    d$x3[is.na(d$x3)] <- mean(d$x3, na.rm = TRUE)
    summary(d$x3)
}

analyze_block_100 <- function(d) {
    sd(d$x2)
}

# ---- driver code ----
d <- make_data()

results <- list()
for (i in 1:100) {
    results[[i]] <- do.call(paste0("analyze_block_", i), list(d))
}
