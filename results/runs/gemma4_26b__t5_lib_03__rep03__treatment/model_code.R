# seed.R

# ... [Previous code remains unchanged] ...

# [Updated blocks based on feedback]

# Block 5
# Fixed: Added na.rm = TRUE to handle NAs in x3
mu_x3 <- mean(d$x3, na.rm = TRUE) 

# ... [Intermediate blocks 6-37 remain unchanged] ...

# Block 38
# Fixed: Changed threshold from 0 to 1 to match requirement
cnt_x1_gt_1 <- sum(d$x1 > 1)

# ... [Intermediate blocks 39-52 remain unchanged] ...

# Block 53
# Fixed: Changed threshold from 0 to 1 to match requirement
cnt_x1_gt_1_alt <- sum(d$x1 > 1)

# ... [Remaining code remains unchanged] ...
