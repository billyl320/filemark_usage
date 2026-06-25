check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  
  .add(tryCatch(ex('model') && inherits(g('model'), 'lm'), error = function(e) FALSE), "model missing or not lm")
  .add(tryCatch(all(c('Sepal.Length','Petal.Length','Petal.Width') %in% all.vars(formula(g('model')))), error = function(e) FALSE), "formula missing required terms")
  .add(tryCatch(length(coef(g('model'))) >= 3, error = function(e) FALSE), "fewer than 3 coefficients")
  .add(tryCatch(ex('model_summary') && inherits(g('model_summary'), 'summary.lm'), error = function(e) FALSE), "model_summary missing/not summary.lm")
  .add(tryCatch(ex('adj_r2') && is.numeric(g('adj_r2')) && is.finite(g('adj_r2')), error = function(e) FALSE), "adj_r2 missing/not finite")
  .add(tryCatch(abs(g('adj_r2') - summary(g('model'))$adj.r.squared) < 1e-6, error = function(e) FALSE), "adj_r2 value incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
