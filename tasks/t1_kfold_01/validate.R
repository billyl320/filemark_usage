check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  
  .add(tryCatch(ex('k') && as.integer(g('k')) == 5L, error = function(e) FALSE), "k != 5")
  .add(tryCatch(ex('fold_rmse') && is.numeric(g('fold_rmse')) && length(g('fold_rmse')) == 5, error = function(e) FALSE), "fold_rmse not length-5 numeric")
  .add(tryCatch(ex('fold_rmse') && all(is.finite(g('fold_rmse'))) && all(g('fold_rmse') > 0), error = function(e) FALSE), "fold_rmse has non-positive/non-finite values")
  .add(tryCatch(ex('cv_rmse') && is.finite(g('cv_rmse')) && abs(g('cv_rmse') - mean(g('fold_rmse'))) < 1e-6, error = function(e) FALSE), "cv_rmse != mean(fold_rmse)")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
