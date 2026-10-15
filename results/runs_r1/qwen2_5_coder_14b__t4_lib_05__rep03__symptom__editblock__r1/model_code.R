<<<<<<< SEARCH
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
list(gm = gm, counts = counts)
=======
list(gm = tapply(d$y, d$g, mean), counts = counts)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
list(cnt = cnt, prop = prop)
=======
list(cnt = sum(d$x1 > 1), prop = cnt / nrow(d))
>>>>>>> REPLACE
