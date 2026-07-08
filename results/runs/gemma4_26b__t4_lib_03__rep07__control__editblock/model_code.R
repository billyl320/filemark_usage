The original code contains significant redundancy because the same logic is repeated for each column. You can refactor this by creating a single, flexible function or by using R's built-in vectorized functions.

Here are the two best ways to refactor this:

### 1. The Flexible Approach (Single Function)
If you want to keep the ability to target specific columns, replace the three separate functions with one function that accepts a `col_index` argument.

```r
# A single, reusable function
get_column_mean <- function(data, col_index) {
  mean(data[[col_index]], na.rm = TRUE
