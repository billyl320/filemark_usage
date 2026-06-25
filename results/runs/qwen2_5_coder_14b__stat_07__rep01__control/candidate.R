# Linear modeling for airquality
d <- airquality
model <- lm(Wind ~ Temp + Solar.R, data = d)
print(summary(model))

model_summary <- summary(model)
print(model_summary)

adj_r2 <- model_summary$adj.r.squared
print(adj_r2)
