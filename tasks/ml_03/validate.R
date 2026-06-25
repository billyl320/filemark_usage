check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  p_dataset <- 'airquality'
  .add(tryCatch(ex('test_rmse') && is.finite(g('test_rmse')) && g('test_rmse') > 0, error = function(e) FALSE), "test_rmse missing/invalid")
  .add(tryCatch(ex('baseline_rmse') && is.finite(g('baseline_rmse')) && g('baseline_rmse') > 0, error = function(e) FALSE), "baseline_rmse missing/invalid")
  .add(tryCatch(ex('n_test') && is.numeric(g('n_test')) && g('n_test') > 0, error = function(e) FALSE), "n_test missing/invalid")
  .add(tryCatch(ex('model') && inherits(g('model'),'lm') && length(residuals(g('model'))) < nrow(get(p_dataset)), error = function(e) FALSE), "model not fit on a training subset")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
