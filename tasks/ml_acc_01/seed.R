# Classify binary outcome 'am'
d <- mtcars
d$am <- as.integer(d$am)
model <- glm(am ~ hp + wt, data = d, family = binomial)
# (no held-out accuracy computed)
