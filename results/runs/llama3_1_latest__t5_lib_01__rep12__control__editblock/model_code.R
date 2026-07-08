# ---- block 5 ----
analyze_block_5 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1))
}

# ---- block 13 ----
analyze_block_13 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm_y_by_g <- tapply(d$y, d$g, mean)
  return(list(gm_y_by_g = gm_y_by_g))
}

# ---- block 15 ----
analyze_block_15 <- function(d) {
  # Count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1))
}

# ---- block 23 ----
analyze_block_23 <- function(d) {
  # Compute group means of y by g (mean, not median)
  gm_y_by_g <- tapply(d$y, d$g, mean)
  return(list(gm_y_by_g = gm_y_by_g))
}
