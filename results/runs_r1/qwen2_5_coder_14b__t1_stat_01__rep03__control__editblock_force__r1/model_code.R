<<<<<<< SEARCH
model <- lm(mpg ~ wt, data = d)
print(coef(model))
=======
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)

adj_r2 <- model_summary$adj.r.squared
>>>>>>> REPLACE
