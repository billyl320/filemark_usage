<<<<<<< model <- lm(mpg ~ wt, data = d)
model <- lm(mpg ~ wt + hp, data = d)
=======
model_summary <- summary(model)
print(model_summary)

adj_r2 <- model_summary$adj.r.squared
>>>>>>> print(coef(model))
