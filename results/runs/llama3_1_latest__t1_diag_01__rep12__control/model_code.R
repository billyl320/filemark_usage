# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below
rse <- summary(model)$sigma
infl_idx <- which.max(summary(model)$cooksd)
n_influential <- sum(summary(model)$cooksd > 4/nrow(d) / nrow(d))
shapiro_p <- shapiro.test(residuals(model))$p.value

png('plot.png')
 plot(fitted(model), residuals(model),
      main = 'Residuals vs Fitted Values',
      xlab = 'Fitted Values', ylab = 'Residuals')
 abline(h = 0)
dev.off()
