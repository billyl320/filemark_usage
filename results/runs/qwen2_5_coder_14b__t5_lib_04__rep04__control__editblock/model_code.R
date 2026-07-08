# ---- data generation ----

make_data <- function() {
  n <- 500
  d <- data.frame(
    y = rnorm(n, mean = 100, sd = 15),
    x1 = rnorm(n, mean = 50, sd = 10),
    x2 = rnorm(n, mean = 30, sd = 5)
  )
  
  # Introduce some missing values in x3
  d$x3 <- rnorm(n, mean = 20, sd = 8)
  d$x3[sample(1:n, n/10)] <- NA
  
  return(d)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # Summary statistics for y
  list(mean = mean(d$y), sd = sd(d$y))
}

analyze_block_2 <- function(d) {
  # Summary statistics for x1
  list(mean = mean(d$x1), sd = sd(d$x1))
}

analyze_block_3 <- function(d) {
  # Summary statistics for x2
  list(mean = mean(d$x2), sd = sd(d$x2))
}

# ... (remaining blocks remain unchanged)

analyze_block_55 <- function(d) {
  # Group-wise summary of y by g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}

# ---- driver ----

set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
# ... (remaining results remain unchanged)
res_55 <- analyze_block_55(d)

# Print results
print(res_1)
print(res_2)
print(res_3)
# ... (print remaining results as needed)
