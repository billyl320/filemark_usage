# Analyze block 16
analyze_block_16 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # Linear model with x2 included
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(z = z, m = summary(m), resid = resid, cnt = cnt, prop = prop)
}

# Analyze block 27
analyze_block_27 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # Linear model with x2 included
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(z = z, m = summary(m), resid = resid, cnt = cnt, prop = prop)
}

# Analyze block 38
analyze_block_38 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # Linear model with x2 included
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(z = z, m = summary(m), resid = resid, cnt = cnt, prop = prop)
}

# Analyze block 47
analyze_block_47 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # Linear model with x2 included
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(z = z, m = summary(m), resid = resid, cnt = cnt, prop = prop)
}

# Analyze block 52
analyze_block_52 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- d$x1 / sd(d$x1, na.rm = TRUE)
  
  # Linear model with x2 included
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  
  list(z = z, m = summary(m), resid = resid, cnt = cnt, prop = prop)
}
