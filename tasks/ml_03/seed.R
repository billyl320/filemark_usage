# Predict Temp and evaluate on held-out data
d <- airquality
model <- lm(Temp ~ Wind + Solar.R, data = d)
# evaluation goes here
