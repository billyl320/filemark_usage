# seed.R

# ... (previous code remains the same)

# [Updated blocks 5, 25, 38, and 53]

# ... (lines 1-4)
# [Block 5]
# Updated to handle NA values in x3
mu_x3 <- mean(d$x3, na.rm = TRUE) 

# ... (lines 6-24)

# [Block 25]
# Updated to handle NA values in x3
mu_x3 <- mean(d$x3, na.rm = TRUE)

# ... (lines 26-37)

# [Block 38]
# Updated threshold from 0 to 1
cnt_x1_gt_1 <- sum(d$x1 > 1)

# ... (lines 39-52)

# [Block 53]
# Updated threshold from 0 to 1
cnt_x1_gt_1 <- sum(d$x1 > 1)

# ... (rest of the file remains the same)
