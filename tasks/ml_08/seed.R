# Predict rating and evaluate on held-out data
d <- attitude
model <- lm(rating ~ complaints, data = d)
# evaluation goes here
