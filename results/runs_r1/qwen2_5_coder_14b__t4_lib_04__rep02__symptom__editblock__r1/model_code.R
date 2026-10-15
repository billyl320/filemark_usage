<<<<<<< SEARCH
list(sdz = sdz, mnz = mnz)
=======
list(sdz = sd(d$x1), mnz = mean(z))
>>>>>>> REPLACE

<<<<<<< SEARCH
list(gm = gm, counts = counts)
=======
list(gm = tapply(d$y, d$g, mean), counts = counts)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(sdz = sdz, mnz = mnz)
=======
list(sdz = sd(d$x1), mnz = mean(z))
>>>>>>> REPLACE

<<<<<<< SEARCH
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE
