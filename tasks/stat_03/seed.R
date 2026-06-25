# Linear modeling for trees
d <- trees
model <- lm(Volume ~ Girth, data = d)
print(coef(model))
