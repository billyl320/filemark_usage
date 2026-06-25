# Predict dist and evaluate
d <- cars
model <- lm(dist ~ speed, data = d)
# (no evaluation on held-out data)
