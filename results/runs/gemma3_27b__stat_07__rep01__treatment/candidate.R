# Linear modeling for airquality
d <- airquality
model <- lm(Wind ~ Temp + Solar.R, data = d)
model_summary <- summary(model)
print(model_summary)
adj_r2 <- summary(model)$adj.r.squared
print(adj_r2)
