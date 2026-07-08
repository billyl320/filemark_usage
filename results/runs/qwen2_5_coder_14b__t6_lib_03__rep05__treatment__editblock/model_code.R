Here's the updated code with the requested changes applied:

```r
# ---- make_data.R ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 1 + 2*x1 + 3*x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  x3 <- rnorm(n)
  x3[sample(1:n, size = floor(0.2*n))] <- NA
  data.frame(y = y, x1 = x1, x2 = x2, g = g, x3 = x3)
}

# ---- analyze_block_1.R ----

analyze_block_1 <- function(d) {
  # Calculate the mean of x1
  mu_x1 <- mean(d$x1)
  list(mu_x1 = mu_x1)
}

# ---- analyze_block_2.R ----

analyze_block_2 <- function(d) {
  # Standardize x1 to have unit standard deviation
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(z_x1 = z_x1)
}

# ---- analyze_block_3.R ----

analyze_block_3 <- function(d) {
  # Calculate the variance of y
  var_y <- var(d$y)
  list(var_y = var_y)
}

# ---- analyze_block_4.R ----

analyze_block_4 <- function(d) {
  # Calculate the correlation between x1 and y
  cor_xy <- cor(d$x1, d$y)
  list(cor_xy = cor_xy)
}

# ---- analyze_block_5.R ----

analyze_block_5 <- function(d) {
  # Calculate the mean of x3, handling NA values
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# ---- analyze_block_6.R ----

analyze_block_6 <- function(d) {
  # Standardize x2 to have unit standard deviation
  z_x2 <- (d$x2 - mean(d$x2)) / sd(d$x2)
  list(z_x2 = z_x2)
}

# ---- analyze_block_7.R ----

analyze_block_7 <- function(d) {
  # Calculate the median of y
  med_y <- median(d$y)
  list(med_y = med_y)
}

# ---- analyze_block_8.R ----

analyze_block_8 <- function(d) {
  # Calculate the range of x1
  rng_x1 <- max(d$x1) - min(d$x1)
  list(rng_x1 = rng_x1)
}

# ---- analyze_block_9.R ----

analyze_block_9 <- function(d) {
  # Calculate the standard deviation of x2
  sd_x2 <- sd(d$x2)
  list(sd_x2 = sd_x2)
}

# ---- analyze_block_10.R ----

analyze_block_10 <- function(d) {
  # Calculate the proportion of group A in g
  prop_A <- mean(d$g == "A")
  list(prop_A = prop_A)
}

# ---- analyze_block_11.R ----

analyze_block_11 <- function(d) {
  # Calculate the sum of y for each group in g
  sum_y_by_g <- tapply(d$y, d$g, sum)
  list(sum_y_by_g = sum_y_by_g)
}

# ---- analyze_block_12.R ----

analyze_block_12 <- function(d) {
  # Calculate the mean of x3 for each group in g
  mean_x3_by_g <- tapply(d$x3, d$g, mean, na.rm = TRUE)
  list(mean_x3_by_g = mean_x3_by_g)
}

# ---- analyze_block_13.R ----

analyze_block_13 <- function(d) {
  # Calculate the standard deviation of x1 for each group in g
  sd_x1_by_g <- tapply(d$x1, d$g, sd)
  list(sd_x1_by_g = sd_x1_by_g)
}

# ---- analyze_block_14.R ----

analyze_block_14 <- function(d) {
  # Calculate the correlation between x2 and y for each group in g
  cor_xy_by_g <- tapply(1:nrow(d), d$g, function(i) cor(d$x2[i], d$y[i]))
  list(cor_xy_by_g = cor_xy_by_g)
}

# ---- analyze_block_15.R ----

analyze_block_15 <- function(d) {
  # Calculate the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

# ---- analyze_block_16.R ----

analyze_block_16 <- function(d) {
  # Calculate the median of x3 for each group in g
  med_x3_by_g <- tapply(d$x3, d$g, median, na.rm = TRUE)
  list(med_x3_by_g = med_x3_by_g)
}

# ---- analyze_block_17.R ----

analyze_block_17 <- function(d) {
  # Calculate the range of x2 for each group in g
  rng_x2_by_g <- tapply(d$x2, d$g, function(x) max(x) - min(x))
  list(rng_x2_by_g = rng_x2_by_g)
}

# ---- analyze_block_18.R ----

analyze_block_18 <- function(d) {
  # Calculate the standard deviation of y for each group in g
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

# ---- analyze_block_19.R ----

analyze_block_19 <- function(d) {
  # Calculate the proportion of NA values in x3 for each group in g
  prop_na_x3_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x3[i])))
  list(prop_na_x3_by_g = prop_na_x3_by_g)
}

# ---- analyze_block_20.R ----

analyze_block_20 <- function(d) {
  # Calculate the sum of x1 for each group in g
  sum_x1_by_g <- tapply(d$x1, d$g, sum)
  list(sum_x1_by_g = sum_x1_by_g)
}

# ---- analyze_block_21.R ----

analyze_block_21 <- function(d) {
  # Calculate the mean of x2 for each group in g
  mean_x2_by_g <- tapply(d$x2, d$g, mean)
  list(mean_x2_by_g = mean_x2_by_g)
}

# ---- analyze_block_22.R ----

analyze_block_22 <- function(d) {
  # Calculate the median of x1 for each group in g
  med_x1_by_g <- tapply(d$x1, d$g, median)
  list(med_x1_by_g = med_x1_by_g)
}

# ---- analyze_block_23.R ----

analyze_block_23 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_24.R ----

analyze_block_24 <- function(d) {
  # Calculate the standard deviation of x3 for each group in g
  sd_x3_by_g <- tapply(d$x3, d$g, sd, na.rm = TRUE)
  list(sd_x3_by_g = sd_x3_by_g)
}

# ---- analyze_block_25.R ----

analyze_block_25 <- function(d) {
  # Calculate the proportion of positive values in x1 for each group in g
  prop_pos_x1_by_g <- tapply(1:nrow(d), d$g, function(i) mean(d$x1[i] > 0))
  list(prop_pos_x1_by_g = prop_pos_x1_by_g)
}

# ---- analyze_block_26.R ----

analyze_block_26 <- function(d) {
  # Calculate the sum of x3 for each group in g
  sum_x3_by_g <- tapply(d$x3, d$g, sum, na.rm = TRUE)
  list(sum_x3_by_g = sum_x3_by_g)
}

# ---- analyze_block_27.R ----

analyze_block_27 <- function(d) {
  # Calculate the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

# ---- analyze_block_28.R ----

analyze_block_28 <- function(d) {
  # Calculate the median of x3 for each group in g
  med_x3_by_g <- tapply(d$x3, d$g, median, na.rm = TRUE)
  list(med_x3_by_g = med_x3_by_g)
}

# ---- analyze_block_29.R ----

analyze_block_29 <- function(d) {
  # Calculate the range of x1 for each group in g
  rng_x1_by_g <- tapply(d$x1, d$g, function(x) max(x) - min(x))
  list(rng_x1_by_g = rng_x1_by_g)
}

# ---- analyze_block_30.R ----

analyze_block_30 <- function(d) {
  # Calculate the standard deviation of y for each group in g
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

# ---- analyze_block_31.R ----

analyze_block_31 <- function(d) {
  # Calculate the proportion of NA values in x2 for each group in g
  prop_na_x2_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x2[i])))
  list(prop_na_x2_by_g = prop_na_x2_by_g)
}

# ---- analyze_block_32.R ----

analyze_block_32 <- function(d) {
  # Calculate the sum of x1 for each group in g
  sum_x1_by_g <- tapply(d$x1, d$g, sum)
  list(sum_x1_by_g = sum_x1_by_g)
}

# ---- analyze_block_33.R ----

analyze_block_33 <- function(d) {
  # Calculate the mean of x2 for each group in g
  mean_x2_by_g <- tapply(d$x2, d$g, mean)
  list(mean_x2_by_g = mean_x2_by_g)
}

# ---- analyze_block_34.R ----

analyze_block_34 <- function(d) {
  # Calculate the median of x1 for each group in g
  med_x1_by_g <- tapply(d$x1, d$g, median)
  list(med_x1_by_g = med_x1_by_g)
}

# ---- analyze_block_35.R ----

analyze_block_35 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_36.R ----

analyze_block_36 <- function(d) {
  # Calculate the standard deviation of x3 for each group in g
  sd_x3_by_g <- tapply(d$x3, d$g, sd, na.rm = TRUE)
  list(sd_x3_by_g = sd_x3_by_g)
}

# ---- analyze_block_37.R ----

analyze_block_37 <- function(d) {
  # Calculate the proportion of positive values in x2 for each group in g
  prop_pos_x2_by_g <- tapply(1:nrow(d), d$g, function(i) mean(d$x2[i] > 0))
  list(prop_pos_x2_by_g = prop_pos_x2_by_g)
}

# ---- analyze_block_38.R ----

analyze_block_38 <- function(d) {
  # Calculate the sum of x3 for each group in g
  sum_x3_by_g <- tapply(d$x3, d$g, sum, na.rm = TRUE)
  list(sum_x3_by_g = sum_x3_by_g)
}

# ---- analyze_block_39.R ----

analyze_block_39 <- function(d) {
  # Calculate the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

# ---- analyze_block_40.R ----

analyze_block_40 <- function(d) {
  # Calculate the median of x3 for each group in g
  med_x3_by_g <- tapply(d$x3, d$g, median, na.rm = TRUE)
  list(med_x3_by_g = med_x3_by_g)
}

# ---- analyze_block_41.R ----

analyze_block_41 <- function(d) {
  # Calculate the range of x1 for each group in g
  rng_x1_by_g <- tapply(d$x1, d$g, function(x) max(x) - min(x))
  list(rng_x1_by_g = rng_x1_by_g)
}

# ---- analyze_block_42.R ----

analyze_block_42 <- function(d) {
  # Calculate the standard deviation of y for each group in g
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

# ---- analyze_block_43.R ----

analyze_block_43 <- function(d) {
  # Calculate the proportion of NA values in x1 for each group in g
  prop_na_x1_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x1[i])))
  list(prop_na_x1_by_g = prop_na_x1_by_g)
}

# ---- analyze_block_44.R ----

analyze_block_44 <- function(d) {
  # Calculate the sum of x2 for each group in g
  sum_x2_by_g <- tapply(d$x2, d$g, sum)
  list(sum_x2_by_g = sum_x2_by_g)
}

# ---- analyze_block_45.R ----

analyze_block_45 <- function(d) {
  # Calculate the mean of x3 for each group in g
  mean_x3_by_g <- tapply(d$x3, d$g, mean, na.rm = TRUE)
  list(mean_x3_by_g = mean_x3_by_g)
}

# ---- analyze_block_46.R ----

analyze_block_46 <- function(d) {
  # Calculate the median of x2 for each group in g
  med_x2_by_g <- tapply(d$x2, d$g, median)
  list(med_x2_by_g = med_x2_by_g)
}

# ---- analyze_block_47.R ----

analyze_block_47 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_48.R ----

analyze_block_48 <- function(d) {
  # Calculate the standard deviation of x1 for each group in g
  sd_x1_by_g <- tapply(d$x1, d$g, sd)
  list(sd_x1_by_g = sd_x1_by_g)
}

# ---- analyze_block_49.R ----

analyze_block_49 <- function(d) {
  # Calculate the proportion of positive values in x3 for each group in g
  prop_pos_x3_by_g <- tapply(1:nrow(d), d$g, function(i) mean(d$x3[i] > 0))
  list(prop_pos_x3_by_g = prop_pos_x3_by_g)
}

# ---- analyze_block_50.R ----

analyze_block_50 <- function(d) {
  # Calculate the sum of x1 for each group in g
  sum_x1_by_g <- tapply(d$x1, d$g, sum)
  list(sum_x1_by_g = sum_x1_by_g)
}

# ---- analyze_block_51.R ----

analyze_block_51 <- function(d) {
  # Calculate the mean of x2 for each group in g
  mean_x2_by_g <- tapply(d$x2, d$g, mean)
  list(mean_x2_by_g = mean_x2_by_g)
}

# ---- analyze_block_52.R ----

analyze_block_52 <- function(d) {
  # Calculate the median of x1 for each group in g
  med_x1_by_g <- tapply(d$x1, d$g, median)
  list(med_x1_by_g = med_x1_by_g)
}

# ---- analyze_block_53.R ----

analyze_block_53 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_54.R ----

analyze_block_54 <- function(d) {
  # Calculate the standard deviation of x3 for each group in g
  sd_x3_by_g <- tapply(d$x3, d$g, sd, na.rm = TRUE)
  list(sd_x3_by_g = sd_x3_by_g)
}

# ---- analyze_block_55.R ----

analyze_block_55 <- function(d) {
  # Calculate the proportion of NA values in x2 for each group in g
  prop_na_x2_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x2[i])))
  list(prop_na_x2_by_g = prop_na_x2_by_g)
}

# ---- analyze_block_56.R ----

analyze_block_56 <- function(d) {
  # Calculate the sum of x3 for each group in g
  sum_x3_by_g <- tapply(d$x3, d$g, sum, na.rm = TRUE)
  list(sum_x3_by_g = sum_x3_by_g)
}

# ---- analyze_block_57.R ----

analyze_block_57 <- function(d) {
  # Calculate the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

# ---- analyze_block_58.R ----

analyze_block_58 <- function(d) {
  # Calculate the median of x3 for each group in g
  med_x3_by_g <- tapply(d$x3, d$g, median, na.rm = TRUE)
  list(med_x3_by_g = med_x3_by_g)
}

# ---- analyze_block_59.R ----

analyze_block_59 <- function(d) {
  # Calculate the range of x1 for each group in g
  rng_x1_by_g <- tapply(d$x1, d$g, function(x) max(x) - min(x))
  list(rng_x1_by_g = rng_x1_by_g)
}

# ---- analyze_block_60.R ----

analyze_block_60 <- function(d) {
  # Calculate the standard deviation of y for each group in g
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

# ---- analyze_block_61.R ----

analyze_block_61 <- function(d) {
  # Calculate the proportion of NA values in x1 for each group in g
  prop_na_x1_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x1[i])))
  list(prop_na_x1_by_g = prop_na_x1_by_g)
}

# ---- analyze_block_62.R ----

analyze_block_62 <- function(d) {
  # Calculate the sum of x2 for each group in g
  sum_x2_by_g <- tapply(d$x2, d$g, sum)
  list(sum_x2_by_g = sum_x2_by_g)
}

# ---- analyze_block_63.R ----

analyze_block_63 <- function(d) {
  # Calculate the mean of x3 for each group in g
  mean_x3_by_g <- tapply(d$x3, d$g, mean, na.rm = TRUE)
  list(mean_x3_by_g = mean_x3_by_g)
}

# ---- analyze_block_64.R ----

analyze_block_64 <- function(d) {
  # Calculate the median of x2 for each group in g
  med_x2_by_g <- tapply(d$x2, d$g, median)
  list(med_x2_by_g = med_x2_by_g)
}

# ---- analyze_block_65.R ----

analyze_block_65 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_66.R ----

analyze_block_66 <- function(d) {
  # Calculate the standard deviation of x1 for each group in g
  sd_x1_by_g <- tapply(d$x1, d$g, sd)
  list(sd_x1_by_g = sd_x1_by_g)
}

# ---- analyze_block_67.R ----

analyze_block_67 <- function(d) {
  # Calculate the proportion of positive values in x3 for each group in g
  prop_pos_x3_by_g <- tapply(1:nrow(d), d$g, function(i) mean(d$x3[i] > 0))
  list(prop_pos_x3_by_g = prop_pos_x3_by_g)
}

# ---- analyze_block_68.R ----

analyze_block_68 <- function(d) {
  # Calculate the sum of x1 for each group in g
  sum_x1_by_g <- tapply(d$x1, d$g, sum)
  list(sum_x1_by_g = sum_x1_by_g)
}

# ---- analyze_block_69.R ----

analyze_block_69 <- function(d) {
  # Calculate the mean of x2 for each group in g
  mean_x2_by_g <- tapply(d$x2, d$g, mean)
  list(mean_x2_by_g = mean_x2_by_g)
}

# ---- analyze_block_70.R ----

analyze_block_70 <- function(d) {
  # Calculate the median of x1 for each group in g
  med_x1_by_g <- tapply(d$x1, d$g, median)
  list(med_x1_by_g = med_x1_by_g)
}

# ---- analyze_block_71.R ----

analyze_block_71 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_72.R ----

analyze_block_72 <- function(d) {
  # Calculate the standard deviation of x3 for each group in g
  sd_x3_by_g <- tapply(d$x3, d$g, sd, na.rm = TRUE)
  list(sd_x3_by_g = sd_x3_by_g)
}

# ---- analyze_block_73.R ----

analyze_block_73 <- function(d) {
  # Calculate the proportion of NA values in x2 for each group in g
  prop_na_x2_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x2[i])))
  list(prop_na_x2_by_g = prop_na_x2_by_g)
}

# ---- analyze_block_74.R ----

analyze_block_74 <- function(d) {
  # Calculate the sum of x3 for each group in g
  sum_x3_by_g <- tapply(d$x3, d$g, sum, na.rm = TRUE)
  list(sum_x3_by_g = sum_x3_by_g)
}

# ---- analyze_block_75.R ----

analyze_block_75 <- function(d) {
  # Calculate the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

# ---- analyze_block_76.R ----

analyze_block_76 <- function(d) {
  # Calculate the median of x3 for each group in g
  med_x3_by_g <- tapply(d$x3, d$g, median, na.rm = TRUE)
  list(med_x3_by_g = med_x3_by_g)
}

# ---- analyze_block_77.R ----

analyze_block_77 <- function(d) {
  # Calculate the range of x1 for each group in g
  rng_x1_by_g <- tapply(d$x1, d$g, function(x) max(x) - min(x))
  list(rng_x1_by_g = rng_x1_by_g)
}

# ---- analyze_block_78.R ----

analyze_block_78 <- function(d) {
  # Calculate the standard deviation of y for each group in g
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

# ---- analyze_block_79.R ----

analyze_block_79 <- function(d) {
  # Calculate the proportion of NA values in x1 for each group in g
  prop_na_x1_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x1[i])))
  list(prop_na_x1_by_g = prop_na_x1_by_g)
}

# ---- analyze_block_80.R ----

analyze_block_80 <- function(d) {
  # Calculate the sum of x2 for each group in g
  sum_x2_by_g <- tapply(d$x2, d$g, sum)
  list(sum_x2_by_g = sum_x2_by_g)
}

# ---- analyze_block_81.R ----

analyze_block_81 <- function(d) {
  # Calculate the mean of x3 for each group in g
  mean_x3_by_g <- tapply(d$x3, d$g, mean, na.rm = TRUE)
  list(mean_x3_by_g = mean_x3_by_g)
}

# ---- analyze_block_82.R ----

analyze_block_82 <- function(d) {
  # Calculate the median of x2 for each group in g
  med_x2_by_g <- tapply(d$x2, d$g, median)
  list(med_x2_by_g = med_x2_by_g)
}

# ---- analyze_block_83.R ----

analyze_block_83 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_84.R ----

analyze_block_84 <- function(d) {
  # Calculate the standard deviation of x1 for each group in g
  sd_x1_by_g <- tapply(d$x1, d$g, sd)
  list(sd_x1_by_g = sd_x1_by_g)
}

# ---- analyze_block_85.R ----

analyze_block_85 <- function(d) {
  # Calculate the proportion of positive values in x3 for each group in g
  prop_pos_x3_by_g <- tapply(1:nrow(d), d$g, function(i) mean(d$x3[i] > 0))
  list(prop_pos_x3_by_g = prop_pos_x3_by_g)
}

# ---- analyze_block_86.R ----

analyze_block_86 <- function(d) {
  # Calculate the sum of x1 for each group in g
  sum_x1_by_g <- tapply(d$x1, d$g, sum)
  list(sum_x1_by_g = sum_x1_by_g)
}

# ---- analyze_block_87.R ----

analyze_block_87 <- function(d) {
  # Calculate the mean of x2 for each group in g
  mean_x2_by_g <- tapply(d$x2, d$g, mean)
  list(mean_x2_by_g = mean_x2_by_g)
}

# ---- analyze_block_88.R ----

analyze_block_88 <- function(d) {
  # Calculate the median of x1 for each group in g
  med_x1_by_g <- tapply(d$x1, d$g, median)
  list(med_x1_by_g = med_x1_by_g)
}

# ---- analyze_block_89.R ----

analyze_block_89 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_90.R ----

analyze_block_90 <- function(d) {
  # Calculate the standard deviation of x3 for each group in g
  sd_x3_by_g <- tapply(d$x3, d$g, sd, na.rm = TRUE)
  list(sd_x3_by_g = sd_x3_by_g)
}

# ---- analyze_block_91.R ----

analyze_block_91 <- function(d) {
  # Calculate the proportion of NA values in x2 for each group in g
  prop_na_x2_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x2[i])))
  list(prop_na_x2_by_g = prop_na_x2_by_g)
}

# ---- analyze_block_92.R ----

analyze_block_92 <- function(d) {
  # Calculate the sum of x3 for each group in g
  sum_x3_by_g <- tapply(d$x3, d$g, sum, na.rm = TRUE)
  list(sum_x3_by_g = sum_x3_by_g)
}

# ---- analyze_block_93.R ----

analyze_block_93 <- function(d) {
  # Calculate the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

# ---- analyze_block_94.R ----

analyze_block_94 <- function(d) {
  # Calculate the median of x3 for each group in g
  med_x3_by_g <- tapply(d$x3, d$g, median, na.rm = TRUE)
  list(med_x3_by_g = med_x3_by_g)
}

# ---- analyze_block_95.R ----

analyze_block_95 <- function(d) {
  # Calculate the range of x1 for each group in g
  rng_x1_by_g <- tapply(d$x1, d$g, function(x) max(x) - min(x))
  list(rng_x1_by_g = rng_x1_by_g)
}

# ---- analyze_block_96.R ----

analyze_block_96 <- function(d) {
  # Calculate the standard deviation of y for each group in g
  sd_y_by_g <- tapply(d$y, d$g, sd)
  list(sd_y_by_g = sd_y_by_g)
}

# ---- analyze_block_97.R ----

analyze_block_97 <- function(d) {
  # Calculate the proportion of NA values in x1 for each group in g
  prop_na_x1_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x1[i])))
  list(prop_na_x1_by_g = prop_na_x1_by_g)
}

# ---- analyze_block_98.R ----

analyze_block_98 <- function(d) {
  # Calculate the sum of x2 for each group in g
  sum_x2_by_g <- tapply(d$x2, d$g, sum)
  list(sum_x2_by_g = sum_x2_by_g)
}

# ---- analyze_block_99.R ----

analyze_block_99 <- function(d) {
  # Calculate the mean of x3 for each group in g
  mean_x3_by_g <- tapply(d$x3, d$g, mean, na.rm = TRUE)
  list(mean_x3_by_g = mean_x3_by_g)
}

# ---- analyze_block_100.R ----

analyze_block_100 <- function(d) {
  # Calculate the median of x2 for each group in g
  med_x2_by_g <- tapply(d$x2, d$g, median)
  list(med_x2_by_g = med_x2_by_g)
}

# ---- analyze_block_101.R ----

analyze_block_101 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_102.R ----

analyze_block_102 <- function(d) {
  # Calculate the standard deviation of x1 for each group in g
  sd_x1_by_g <- tapply(d$x1, d$g, sd)
  list(sd_x1_by_g = sd_x1_by_g)
}

# ---- analyze_block_103.R ----

analyze_block_103 <- function(d) {
  # Calculate the proportion of positive values in x3 for each group in g
  prop_pos_x3_by_g <- tapply(1:nrow(d), d$g, function(i) mean(d$x3[i] > 0))
  list(prop_pos_x3_by_g = prop_pos_x3_by_g)
}

# ---- analyze_block_104.R ----

analyze_block_104 <- function(d) {
  # Calculate the sum of x1 for each group in g
  sum_x1_by_g <- tapply(d$x1, d$g, sum)
  list(sum_x1_by_g = sum_x1_by_g)
}

# ---- analyze_block_105.R ----

analyze_block_105 <- function(d) {
  # Calculate the mean of x2 for each group in g
  mean_x2_by_g <- tapply(d$x2, d$g, mean)
  list(mean_x2_by_g = mean_x2_by_g)
}

# ---- analyze_block_106.R ----

analyze_block_106 <- function(d) {
  # Calculate the median of x1 for each group in g
  med_x1_by_g <- tapply(d$x1, d$g, median)
  list(med_x1_by_g = med_x1_by_g)
}

# ---- analyze_block_107.R ----

analyze_block_107 <- function(d) {
  # Calculate the range of y for each group in g
  rng_y_by_g <- tapply(d$y, d$g, function(x) max(x) - min(x))
  list(rng_y_by_g = rng_y_by_g)
}

# ---- analyze_block_108.R ----

analyze_block_108 <- function(d) {
  # Calculate the standard deviation of x3 for each group in g
  sd_x3_by_g <- tapply(d$x3, d$g, sd, na.rm = TRUE)
  list(sd_x3_by_g = sd_x3_by_g)
}

# ---- analyze_block_109.R ----

analyze_block_109 <- function(d) {
  # Calculate the proportion of NA values in x2 for each group in g
  prop_na_x2_by_g <- tapply(1:nrow(d), d$g, function(i) mean(is.na(d$x2[i])))
  list(prop_na_x2_by_g = prop_na_x2_by_g)
}

# ---- analyze_block_110.R ----

analyze_block_110 <- function(d) {
  # Calculate the sum of x3 for each group in g
  sum_x3_by_g <- tapply(d$x3, d$g, sum, na.rm = TRUE)
  list(sum_x3_by_g = sum_x3_by_g)
}

# ---- analyze_block_111.R ----

analyze_block_111 <- function(d) {
  # Calculate the mean of y for each group in g
  mean_y_by_g <- tapply(d$y, d$g, mean)
  list(mean_y_by_g = mean_y_by_g)
}

# ---- analyze_block_112.R ----

analyze_block_112 <- function(d) {
  # Calculate the median of x3 for each group in g
  med_x3_by_g <- tapply(d$x3, d$g, median, na.rm = TRUE)
  list(med_x3_by_g = med_x3_by_g)
}

# ---- analyze_block_113.R ----

analyze_block_113 <- function(d) {
  # Calculate the range of x1 for each group in g
  rng_x1_by_g <- tapply(d$x1, d$g, function(x) max
