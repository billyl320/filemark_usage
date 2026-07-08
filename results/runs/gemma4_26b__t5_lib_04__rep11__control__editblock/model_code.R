# ... [Previous blocks 1-20 remain unchanged] ...

# Block 21 updated: Standardized x1 (Dividing by sd(x1) instead of subtracting mean)
analyze_block_21 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  list(mean = mean(z_x1), sd = sd(z_x1))
}

# Block 22 updated: Included x2 in the linear model
analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

# Block 23 updated: Included x2 in the linear model
analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

# Block 24 updated: Count observations where x1 > 1 (instead of x1 > 0)
analyze_block_24 <- function(d) {
  count <- sum(d$x1 > 1)
  list(count = count)
}

# ... [Blocks 25-55 remain unchanged] ...
