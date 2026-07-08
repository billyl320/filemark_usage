# ---- data generation ----
make_data <- function() {
    d <- data.frame(
        x1 = rnorm(100),
        x2 = rnorm(100),
        y = rnorm(100),
        g = sample(c("A", "B"), 100, replace = TRUE)
    )
    # Introduce some missing values in x3
    d$x3 <- ifelse(runif(100) < 0.2, NA, rnorm(100))
    return(d)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    sd(d$y)
}

analyze_block_3 <- function(d) {
    cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
    mean(d$x1 > 0)
}

analyze_block_5 <- function(d) {
    median(d$g == "A")
}

analyze_block_6 <- function(d) {
    sum(d$x1 > 0 & d$g == "B")
}

analyze_block_7 <- function(d) {
    var(d$x2)
}

analyze_block_8 <- function(d) {
    quantile(d$y, c(0.25, 0.75))
}

analyze_block_9 <- function(d) {
    range(d$x1)
}

analyze_block_10 <- function(d) {
    IQR(d$y)
}

analyze_block_11 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
    sd(d$x2)
}

analyze_block_13 <- function(d) {
    cor(d$x2, d$y)
}

analyze_block_14 <- function(d) {
    mean(d$x2 > 0)
}

analyze_block_15 <- function(d) {
    median(d$g == "B")
}

analyze_block_16 <- function(d) {
    sum(d$x2 > 0 & d$g == "A")
}

analyze_block_17 <- function(d) {
    var(d$x3, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
    quantile(d$x3, c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_19 <- function(d) {
    range(d$x2)
}

analyze_block_20 <- function(d) {
    IQR(d$x3, na.rm = TRUE)
}

analyze_block_21 <- function(d) {
    mean(d$y > 0)
}

analyze_block_22 <- function(d) {
    sd(d$g == "A")
}

analyze_block_23 <- function(d) {
    cor(d$g == "A", d$y)
}

analyze_block_24 <- function(d) {
    mean(d$g == "B")
}

analyze_block_25 <- function(d) {
    median(d$x1 > 0)
}

analyze_block_26 <- function(d) {
    sum(d$g == "B" & d$x1 > 0)
}

analyze_block_27 <- function(d) {
    var(d$g == "A")
}

analyze_block_28 <- function(d) {
    quantile(d$g == "A", c(0.25, 0.75))
}

analyze_block_29 <- function(d) {
    range(d$g == "B")
}

analyze_block_30 <- function(d) {
    IQR(d$g == "B")
}

analyze_block_31 <- function(d) {
    mean(d$x3 > 0, na.rm = TRUE)
}

analyze_block_32 <- function(d) {
    sd(d$x3, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
    cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_34 <- function(d) {
    mean(d$x3 > 0.5, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
    median(d$x1 > 0.5)
}

analyze_block_36 <- function(d) {
    sum(d$x3 > 0.5 & d$g == "A")
}

analyze_block_37 <- function(d) {
    var(d$x1, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
    quantile(d$x1, c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_39 <- function(d) {
    range(d$g == "A")
}

analyze_block_40 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_41 <- function(d) {
    sum(d$x1 > 1 & d$g == "B")
}

analyze_block_42 <- function(d) {
    tapply(d$y, d$g, mean)
}

analyze_block_43 <- function(d) {
    var(d$y)
}

analyze_block_44 <- function(d) {
    cor(d$x1, d$x2)
}

analyze_block_45 <- function(d) {
    mean(d$x2 > 0.5)
}

analyze_block_46 <- function(d) {
    median(d$x3 > 0.5, na.rm = TRUE)
}

analyze_block_47 <- function(d) {
    sum(d$x2 > 0.5 & d$g == "A")
}

analyze_block_48 <- function(d) {
    var(d$x2, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
    quantile(d$x2, c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_50 <- function(d) {
    range(d$x3, na.rm = TRUE)
}

analyze_block_51 <- function(d) {
    IQR(d$x2, na.rm = TRUE)
}

analyze_block_52 <- function(d) {
    mean(d$g == "A" & d$x1 > 0.5)
}

analyze_block_53 <- function(d) {
    sd(d$g == "B")
}

analyze_block_54 <- function(d) {
    cor(d$g == "B", d$y)
}

analyze_block_55 <- function(d) {
    mean(d$x1 > 0.5 & d$g == "A")
}

analyze_block_56 <- function(d) {
    median(d$x2 > 0.5)
}

analyze_block_57 <- function(d) {
    sum(d$x1 > 0.5 & d$g == "B")
}

analyze_block_58 <- function(d) {
    var(d$g == "A")
}

analyze_block_59 <- function(d) {
    quantile(d$g == "A", c(0.25, 0.75))
}

analyze_block_60 <- function(d) {
    range(d$x1 > 0.5)
}

analyze_block_61 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_62 <- function(d) {
    sd(d$g == "B")
}

analyze_block_63 <- function(d) {
    cor(d$g == "B", d$y)
}

analyze_block_64 <- function(d) {
    mean(d$x1 > 0.5 & d$g == "A")
}

analyze_block_65 <- function(d) {
    m <- lm(y ~ x1 + x2, data = d)
    summary(m)$r.squared
}

analyze_block_66 <- function(d) {
    sum(d$x1 > 0.5 & d$g == "B")
}

analyze_block_67 <- function(d) {
    var(d$g == "A")
}

analyze_block_68 <- function(d) {
    quantile(d$g == "A", c(0.25, 0.75))
}

analyze_block_69 <- function(d) {
    range(d$x1 > 0.5)
}

analyze_block_70 <- function(d) {
    IQR(d$x1 > 0.5)
}

analyze_block_71 <- function(d) {
    mean(d$g == "A" & d$x2 > 0.5)
}

analyze_block_72 <- function(d) {
    sd(d$g == "B")
}

analyze_block_73 <- function(d) {
    cor(d$g == "B", d$y)
}

analyze_block_74 <- function(d) {
    mean(d$x2 > 0.5 & d$g == "A")
}

analyze_block_75 <- function(d) {
    median(d$x1 > 0.5)
}

analyze_block_76 <- function(d) {
    sum(d$x2 > 0.5 & d$g == "B")
}

analyze_block_77 <- function(d) {
    var(d$g == "A")
}

analyze_block_78 <- function(d) {
    quantile(d$g == "A", c(0.25, 0.75))
}

analyze_block_79 <- function(d) {
    range(d$x2 > 0.5)
}

analyze_block_80 <- function(d) {
    IQR(d$x2 > 0.5)
}

# ---- driver code ----
d <- make_data()

results <- list()
for (i in 1:80) {
    func_name <- paste0("analyze_block_", i)
    results[[func_name]] <- do.call(func_name, list(d))
}

print(results)
