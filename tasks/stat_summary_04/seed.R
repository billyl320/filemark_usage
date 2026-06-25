# Model and reporting for attitude
d <- attitude
model <- lm(rating ~ complaints, data = d)
print(coef(model))
