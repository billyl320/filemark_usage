# Analyze block 55
analyze_block_55 <- function(d) {
  # Linear model with x2 and x3
  m <- lm(y ~ x1 + x2, data = d)
  
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Compute the mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  
  # Return results
  list(rmse = sqrt(mean((residuals(m))^2)), r2 = summary(m)$r.squared, n = nrow(d), 
       sdz = sdz, mnz = mnz, mu_x3 = mu_x3)
}

# Run the function
set.seed(42)
d <- make_data()
res_55 <- analyze_block_55(d)

print(res_55)
