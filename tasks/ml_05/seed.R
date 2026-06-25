# Predict qsec and evaluate on held-out data
d <- mtcars
model <- lm(qsec ~ wt + hp, data = d)
# evaluation goes here
