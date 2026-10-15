<<<<<<< SEARCH
list(cnt = cnt, prop = prop)
=======
list(cnt = sum(d$x1 > 1), prop = cnt / nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
list(mu = mu, sdv = sdv, rng = rng)
=======
list(mu = mean(d$x3, na.rm = TRUE), sdv = sdv, rng = rng)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(sdz = sdz, mnz = mnz)
=======
list(sdz = sd(z), mnz = mnz)
>>>>>>> REPLACE

<<<<<<< SEARCH
list(cnt = cnt, prop = prop)
=======
list(cnt = sum(d$x1 > 1), prop = cnt / nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
list(mu = mu, sdv = sdv, rng = rng)
=======
list(mu = mean(d$x3, na.rm = TRUE), sdv = sdv, rng = rng)
>>>>>>> REPLACE
