# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
<<<<<<< 
sigma <- summary(model)$sigma
=======
rse <- summary(model)$sigma
>>>>>>> 

<<<<<<< 
cooks.distance(model)
>>>>>>> 
residuals <- residuals(model)
cooksdist <- cooks.distance(model)
infl_idx <- which(cooksdist == max(cooksdist))[1]
n_influential <- sum(cooksdist > 4/nrow(d)/length(coef(model)))
shapiro_p <- shapiro.test(residuals)$p.value

png('plot.png')
plot(fitted(model), residuals, main = "Residuals vs Fitted", xlab = "Fitted Values", ylab = "Residuals")
abline(h = 0)
dev.off()
