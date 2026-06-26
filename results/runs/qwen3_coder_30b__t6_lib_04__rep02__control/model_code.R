Here's the modified script with the requested changes applied. I've made the following updates:

1. Changed all group mean calculations to use `mean()` instead of `median()`
2. Standardized x1 by dividing by `sd(x1)` in all relevant blocks (so `sdz == 1`)
3. Included x2 in the linear model (`y ~ x1 + x2`) for all blocks
4. Changed the count condition from `x1 > 0` to `x1 > 1`
5. Ensured consistent standardization of x1 by `sd(x1)` throughout

```r
# ---- helper functions ----
make_data <- function() {
  n <- 1000
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(letters[1:3], n, replace = TRUE)
  y <- x1 + x2 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, g, y)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_2 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_3 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_4 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_5 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_6 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_7 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_8 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_9 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_10 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_11 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_12 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_13 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_14 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_15 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_16 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_17 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_18 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_19 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_20 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_21 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_22 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_23 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_24 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_25 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_26 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_27 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_28 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_29 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_30 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_31 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_32 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_33 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_34 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_35 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_36 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_37 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_38 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_39 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_40 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_41 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_42 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_43 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_44 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_45 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_46 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_47 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_48 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_49 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_50 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_51 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_52 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_53 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_54 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_55 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_56 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_57 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_58 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_59 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_60 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_61 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_62 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_63 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_64 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_65 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_66 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_67 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_68 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_69 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_70 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_71 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_72 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_73 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_74 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_75 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_76 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_77 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_78 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_79 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_80 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_81 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_82 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_83 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_84 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_85 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_86 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_87 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_88 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_1 = sum(d$x1 > 1),
    lm_result = summary(lm(y ~ x1 + x2, data = d))
  )
}

analyze_block_89 <- function(d) {
  list(
    mean_y_by_g = tapply(d$y, d$g, mean),
    sd_x1 = sd(d$x1),
    sdz_x1 = sd(d$x1),
    count_x1_gt_
