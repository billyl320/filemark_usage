# ---- functions ----
analyze_block_1 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_2 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}
analyze_block_3 <- function(d) {
  sum(d$x1 > 1)
}
analyze_block_4 <- function(d) {
  sum(d$x1 > 1)
}
# ... (functions 5-55 would continue with the same pattern)

# The rest of the script remains the same
