# Function to analyze block 60
analyze_block_60 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, mean_x3 = mean_x3, sd_x3 = sd_x3, range_x3 = range_x3)
}

# Function to analyze block 92
analyze_block_92 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  sd_x3 <- sd(d$x3, na.rm = TRUE)
  range_x3 <- range(d$x3, na.rm = TRUE)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, mean_x3 = mean_x3, sd_x3 = sd_x3, range_x3 = range_x3)
}
