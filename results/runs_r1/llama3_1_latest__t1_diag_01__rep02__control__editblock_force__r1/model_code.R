# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

<<<<<<< summary(model)$sigma
rse <- summary(model)$sigma
>>>>>>> REPLACE

<<<<<<< summary(model)$coefficients[["(Intercept)"]][4]
infl_idx <- which.max(summary(model)$coefficients[["(Intercept)"]][4])
>>>>>>> REPLACE

<<<<<<< 4/summary(model)$df
n_influential <- sum(summary(model)$coefficients[["(Intercept)"]][5] > 4/summary(model)$df)
>>>>>>> REPLACE

<<<<<<< shapiro.test(residuals(model))$p.value
shapiro_p <- shapiro.test(residuals(model))$p.value
>>>>>>> REPLACE

# Residuals vs fitted plot
png('plot.png')
plot(fitted(model), residuals(model))
abline(h = 0, col = 'red')
dev.off()
