# Predict Temp and evaluate
d <- airquality
model <- lm(Temp ~ Wind + Solar.R, data = d)
# (no evaluation on held-out data)
