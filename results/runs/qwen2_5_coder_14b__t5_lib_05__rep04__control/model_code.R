Here are the changes made to the script:

1. Included x2 in the linear model for blocks 17, 27, 37, 47, and 57.
2. Standardized x1 by dividing by sd(x1) (so sdz == 1) for blocks 15, 25, 35, 45, and 55.
3. Computed the mean of x3 with na.rm = TRUE so it is not NA for blocks 18, 28, 38, 48, and 58.

The changes have been made to the relevant functions in the script.
