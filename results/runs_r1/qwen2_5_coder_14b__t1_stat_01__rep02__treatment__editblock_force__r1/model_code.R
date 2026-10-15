<<<<<<< SEARCH
model <- lm(mpg ~ wt, data = d)
=======
model <- lm(mpg ~ wt + hp, data = d)
>>>>>>> REPLACE

<<<<<<< SEARCH
print(coef(model))
=======
model_summary <- summary(model)
print(model_summary)

adj_r2 <- model_summary$adj.r.squared
>>>>>>> REPLACE
