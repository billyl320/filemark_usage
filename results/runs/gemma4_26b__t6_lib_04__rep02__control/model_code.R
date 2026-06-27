# Assuming this applies to a block calculating group statistics
# (e.g., if a previous version used median)
group_means <- aggregate(y ~ g, data = df, FUN = mean) 
