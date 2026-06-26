# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# retrieve diagnostic values
rse <- model$sigma
infl_idx <- which.max(model$covratio)
n_influential <- sum(model$covratio > 4/nrow(d) * 1/model$df.residual)
shapiro_p <- shapiro.test(residuals(model))$p.value

# residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), residuals(model))
abline(h = 0, col = 'red')
dev.off()
