check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  tmean <- mean(airquality$Solar.R, na.rm = TRUE)
  tsd <- sd(airquality$Solar.R, na.rm = TRUE)
  .add(tryCatch(ex('col_mean') && is.finite(g('col_mean')) && abs(g('col_mean') - tmean) < 1e-6, error = function(e) FALSE), "col_mean missing/incorrect")
  .add(tryCatch(ex('col_sd') && is.finite(g('col_sd')) && abs(g('col_sd') - tsd) < 1e-6, error = function(e) FALSE), "col_sd missing/incorrect")
  .add(tryCatch(file.exists('plot.png') && file.info('plot.png')$size > 0, error = function(e) FALSE), "plot.png missing/empty")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
