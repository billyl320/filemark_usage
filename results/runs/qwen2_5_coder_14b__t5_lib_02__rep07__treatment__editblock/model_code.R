# ---- seed.R ----

# Function to generate data
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1), mean_y = mean(d$y))
}

analyze_block_2 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_y = sd(d$y))
}

analyze_block_3 <- function(d) {
  list(cor_xy = cor(d$x1, d$y))
}

analyze_block_4 <- function(d) {
  list(min_x1 = min(d$x1), max_x1 = max(d$x1))
}

analyze_block_5 <- function(d) {
  list(sum_gA = sum(d$g == "A"), sum_gB = sum(d$g == "B"))
}

analyze_block_6 <- function(d) {
  list(mean_y_given_A = mean(d$y[d$g == "A"]), mean_y_given_B = mean(d$y[d$g == "B"]))
}

analyze_block_7 <- function(d) {
  list(sd_y_given_A = sd(d$y[d$g == "A"]), sd_y_given_B = sd(d$y[d$g == "B"]))
}

analyze_block_8 <- function(d) {
  list(cor_x1_y_given_A = cor(d$x1[d$g == "A"], d$y[d$g == "A"]), 
       cor_x1_y_given_B = cor(d$x1[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_9 <- function(d) {
  list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_10 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}

analyze_block_11 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_12 <- function(d) {
  list(sd_y_given_gA = sd(d$y[d$g == "A"]), 
       sd_y_given_gB = sd(d$y[d$g == "B"]))
}

analyze_block_13 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}

analyze_block_14 <- function(d) {
  list(mean_x1_given_gA = mean(d$x1[d$g == "A"]), 
       mean_x1_given_gB = mean(d$x1[d$g == "B"]))
}

analyze_block_15 <- function(d) {
  list(sd_x1_given_gA = sd(d$x1[d$g == "A"]), 
       sd_x1_given_gB = sd(d$x1[d$g == "B"]))
}

analyze_block_16 <- function(d) {
  list(cor_x2_y_given_A = cor(d$x2[d$g == "A"], d$y[d$g == "A"]), 
       cor_x2_y_given_B = cor(d$x2[d$g == "B"], d$y[d$g == "B"]))
}

analyze_block_17 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_18 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_19 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_21 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_22 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_23 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_24 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_26 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_27 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_28 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_29 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_31 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_32 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_33 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_34 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_36 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_37 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_38 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_39 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_41 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_42 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_43 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_44 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_46 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_47 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_48 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_49 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_51 <- function(d) {
  list(mean_x3 = mean(d$x3, na.rm = TRUE), sd_x3 = sd(d$x3, na.rm = TRUE))
}

analyze_block_52 <- function(d) {
  list(mean_y_given_gA = mean(d$y[d$g == "A"]), 
       mean_y_given_gB = mean(d$y[d$g == "B"]))
}

analyze_block_53 <- function(d) {
  list(sd_x1 = sd(d$x1), sd_x2 = sd(d$x2))
}

analyze_block_54 <- function(d) {
  list(cnt_x1_gt_1 = sum(d$x1 > 1))
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

# ---- driver code ----

set.seed(42)

d <- make_data()

res_list <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d),
  analyze_block_51(d)
)

# Print results
for (i in seq_along(res_list)) {
  cat("Block", i, ":", res_list[[i]], "\n")
}
