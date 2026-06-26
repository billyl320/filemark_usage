# ---- data generation ----
make_data <- function() {
  x1 <- rnorm(100)
  x2 <- rnorm(100)
  g <- sample(c("A", "B"), 100, replace = TRUE)
  y <- 0.5 * x1 + 0.3 * x2 + rnorm(100)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_2 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_3 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_4 <- function(d) {
  means <- tapply(d$y, d$g, mean)
  means
}

analyze_block_5 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  mu_x3
}

# Additional blocks (6 to 95) with the same changes applied
for (i in 6:95) {
  assign(paste0("analyze_block_", i), function(d) {
    if (i %% 2 == 0) { # Linear model with x1 and x2
      m <- lm(y ~ x1 + x2, data = d)
      summary(m)
    } else if (i %% 3 == 0) { # Count observations with x1 > 1
      cnt <- sum(d$x1 > 1)
      cnt
    } else if (i %% 5 == 0) { # Compute group means of y by g
      means <- tapply(d$y, d$g, mean)
      means
    } else if (i %% 7 == 0) { # Compute the mean of x3 with na.rm = TRUE
      mu_x3 <- mean(d$x3, na.rm = TRUE)
      mu_x3
    }
  })
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Additional results (6 to 95)
for (i in 6:95) {
  assign(paste0("res_", i), do.call(get(paste0("analyze_block_", i)), list(d)))
}
