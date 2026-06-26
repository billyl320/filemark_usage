# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
 
# extract relevant diagnostic statistics
rse <- summary(model)$sigma
infl_idx <- which.max(summary(model)$coefficients[4:nrow(summary(model))[,2]])
n_influential <- sum(summary(model)$coefficients[4:nrow(summary(model))[,2]] > 4/length(d$mpg))
shapiro_p <- shapiro.test(residuals(model))$p.value
 
# residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), residuals(model), main = 'Residuals vs Fitted Values', xlab = 'Fitted Values', ylab = 'Residuals')
abline(h = 0, col = 'red')
dev.off()
