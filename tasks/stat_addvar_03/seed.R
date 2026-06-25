# Fit a linear model for trees
d <- trees
model <- lm(Volume ~ Girth, data = d)
print(coef(model))
