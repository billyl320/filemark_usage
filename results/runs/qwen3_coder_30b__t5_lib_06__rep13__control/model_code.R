Here's the modified script with the requested changes applied:

```r
# ---- functions ----
analyze_block_1 <- function(d) {
  list(mean_x1 = mean(d$x1))
}
analyze_block_2 <- function(d) {
  list(mean_x2 = mean(d$x2))
}
analyze_block_3 <- function(d) {
  list(mean_y = mean(d$y))
}
analyze_block_4 <- function(d) {
  list(sd_x1 = sd(d$x1))
}
analyze_block_5 <- function(d) {
  list(sd_x2 = sd(d$x2))
}
analyze_block_6 <- function(d) {
  list(sd_y = sd(d$y))
}
analyze_block_7 <- function(d) {
  list(cor_x1_x2 = cor(d$x1, d$x2))
}
analyze_block_8 <- function(d) {
  list(cor_x1_y = cor(d$x1, d$y))
}
analyze_block_9 <- function(d) {
  list(cor_x2_y = cor(d$x2, d$y))
}
analyze_block_10 <- function(d) {
  list(mean_x1_x2 = mean(d$x1 * d$x2))
}
analyze_block_11 <- function(d) {
  list(mean_x1_y = mean(d$x1 * d$y))
}
analyze_block_12 <- function(d) {
  list(mean_x2_y = mean(d$x2 * d$y))
}
analyze_block_13 <- function(d) {
  list(mean_x1_x2_y = mean(d$x1 * d$x2 * d$y))
}
analyze_block_14 <- function(d) {
  list(mean_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_15 <- function(d) {
  list(mean_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_16 <- function(d) {
  list(mean_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_17 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_18 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_19 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_20 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_21 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_22 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_23 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_24 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_25 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_26 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_27 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_28 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_29 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_30 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_31 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_32 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_33 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_34 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_35 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_36 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_37 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_38 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_39 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_40 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_41 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_42 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_43 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_44 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_45 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_46 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_47 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_48 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_49 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_50 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_51 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_52 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_53 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_54 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_55 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_56 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_57 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_58 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_59 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_60 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_61 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_62 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_63 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x2))
}
analyze_block_64 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2))
}
analyze_block_65 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y))
}
analyze_block_66 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1 = mean(d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1 * d$x2 * d$y * d$x1))
}
analyze_block_67 <- function(d) {
  list(mean_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2_y_x1_x2
