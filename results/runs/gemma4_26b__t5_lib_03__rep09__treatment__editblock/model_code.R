# seed.R

# ... [previous code remains unchanged] ...

# Updated blocks based on feedback:

# Block 5
# Fixed: added na.rm = TRUE to handle NAs in x3
mu_x3 <- mean(d$x3, na.rm = TRUE) 

# ... [intermediate blocks 6-37 remain unchanged] ...

# Block 38
# Fixed: changed threshold from 0 to 1
cnt_x1_gt_1 <- sum(d$x1 > 1)

# ... [intermediate blocks 39-52 remain unchanged] ...

# Block 53
# Fixed: changed threshold from 0 to 1
cnt_x1_gt_1_alt <- sum(d$x1 > 1)

# ... [remaining code remains unchanged] ...
