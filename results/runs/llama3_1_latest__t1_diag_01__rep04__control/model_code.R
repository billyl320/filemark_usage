# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# extract requested values from summary(model) output
rse <- summary(model)$sigma
infl_idx <- which.max(summary(model)$coefficients[2:nrow(summary(model)$coefficients), "Std. Error"]^2 / 
                      (1 - summary(model)$coefficients[2:nrow(summary(model)$coefficients), "Pr(>|t|)"]))
n_influential <- sum(summary(model)$coefficients[2:nrow(summary(model)$coefficients), "Cook's distance"] > 4/nrow(d))
shapiro_p <- shapiro.test(residuals(model))$p.value

# residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     main = 'Residuals vs Fitted Values',
     xlab = 'Fitted Values', ylab = 'Residuals')
abline(h = 0, col = 'red')
dev.off()
