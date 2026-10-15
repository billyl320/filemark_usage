<<<<<<< SEARCH
list(rmse = rmse, r2 = r2, n = nrow(d))
=======
list(rmse = rmse, r2 = r2, n = nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
list(sdz = sdz, mnz = mnz)
=======
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(sdz = sdz, mnz = mnz)
=======
list(sdz = sdz, mnz = mnz)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(mu = mu, sdv = sdv, rng = rng)
=======
list(mu = mean(d$x3, na.rm = TRUE), sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(cnt = cnt, prop = prop)
=======
list(cnt = sum(d$x1 > 1), prop = prop)
>>>>>>> REPLACE
