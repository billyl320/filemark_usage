# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- 1000
  
  x1 <- rnorm(n, mean = 50, sd = 10)
  x2 <- rbinom(n, size = 1, prob = 0.6)
  y <- 3 * x1 + 2 * x2 + rnorm(n, mean = 0, sd = 10)
  
  g <- sample(letters[1:4], n, replace = TRUE)
  
  data.frame(x1 = x1, x2 = x2, y = y, g = g)
}

# ---- analysis functions ----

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
  range_x2 <- range(d$x2)
  list(range_x2 = range_x2)
}

analyze_block_5 <- function(d) {
  var_y <- var(d$y)
  list(var_y = var_y)
}

analyze_block_6 <- function(d) {
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

analyze_block_7 <- function(d) {
  sum_x2 <- sum(d$x2 == 1)
  list(sum_x2 = sum_x2)
}

analyze_block_8 <- function(d) {
  prop_g_a <- mean(d$g == "a")
  list(prop_g_a = prop_g_a)
}

analyze_block_9 <- function(d) {
  max_y <- max(d$y)
  list(max_y = max_y)
}

analyze_block_10 <- function(d) {
  min_x1 <- min(d$x1)
  list(min_x1 = min_x1)
}

analyze_block_11 <- function(d) {
  IQR_y <- IQR(d$y)
  list(IQR_y = IQR_y)
}

analyze_block_12 <- function(d) {
  mad_x2 <- mad(d$x2)
  list(mad_x2 = mad_x2)
}

analyze_block_13 <- function(d) {
  quantile_x1 <- quantile(d$x1, probs = c(0.25, 0.75))
  list(quantile_x1 = quantile_x1)
}

analyze_block_14 <- function(d) {
  skewness_y <- e1071::skewness(d$y)
  list(skewness_y = skewness_y)
}

analyze_block_15 <- function(d) {
  kurtosis_x2 <- e1071::kurtosis(d$x2)
  list(kurtosis_x2 = kurtosis_x2)
}

analyze_block_16 <- function(d) {
  cv_y <- sd(d$y) / mean(d$y)
  list(cv_y = cv_y)
}

analyze_block_17 <- function(d) {
  se_x1 <- sd(d$x1) / sqrt(length(d$x1))
  list(se_x1 = se_x1)
}

analyze_block_18 <- function(d) {
  ci_y <- t.test(d$y)$conf.int
  list(ci_y = ci_y)
}

analyze_block_19 <- function(d) {
  pv_x2 <- chisq.test(table(d$x2))$p.value
  list(pv_x2 = pv_x2)
}

analyze_block_20 <- function(d) {
  corr_matrix <- cor(cbind(d$x1, d$x2, d$y))
  list(corr_matrix = corr_matrix)
}

analyze_block_21 <- function(d) {
  lm_model <- lm(y ~ x1 + x2, data = d)
  summary(lm_model)
}

analyze_block_22 <- function(d) {
  anova_result <- aov(y ~ g, data = d)
  summary(anova_result)
}

analyze_block_23 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_24 <- function(d) {
  hist(d$x1)
}

analyze_block_25 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_26 <- function(d) {
  ggplot(d, aes(x = x1, y = y)) + geom_point()
}

analyze_block_27 <- function(d) {
  ggplot(d, aes(x = g, y = y)) + geom_boxplot()
}

analyze_block_28 <- function(d) {
  ggplot(d, aes(x = x1, fill = factor(x2))) + geom_histogram(binwidth = 5)
}

analyze_block_29 <- function(d) {
  ggplot(d, aes(x = x1, y = y, color = factor(g))) + geom_point()
}

analyze_block_30 <- function(d) {
  ggplot(d, aes(x = g, fill = factor(x2))) + geom_bar(position = "dodge")
}

analyze_block_31 <- function(d) {
  ggplot(d, aes(x = x1, y = y)) + geom_smooth(method = "lm")
}

analyze_block_32 <- function(d) {
  ggplot(d, aes(x = g, y = y)) + geom_violin()
}

analyze_block_33 <- function(d) {
  ggplot(d, aes(x = x1, y = y, color = factor(g))) + geom_point() + facet_wrap(~ g)
}

analyze_block_34 <- function(d) {
  ggplot(d, aes(x = x1, y = y)) + geom_hex()
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 35]
  list(cnt = cnt)
}

analyze_block_36 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 48]
  list(gm = gm)
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
  list(z = z)
}

analyze_block_38 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)     # [block 87]
  list(mu = mu)
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)

# Print results for verification
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
print(res_29)
print(res_30)
print(res_31)
print(res_32)
print(res_33)
print(res_34)
print(res_35)
print(res_36)
print(res_37)
print(res_38)
