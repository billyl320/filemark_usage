# Predict rating and evaluate
d <- attitude
model <- lm(rating ~ complaints + learning, data = d)
# (no evaluation on held-out data)
