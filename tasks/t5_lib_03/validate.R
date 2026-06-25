check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_5 <- mean(dd$x3, na.rm = TRUE)
  e_res_25 <- mean(dd$x3, na.rm = TRUE)
  e_res_38 <- sum(dd$x1 > 1)
  e_res_53 <- sum(dd$x1 > 1)
  .add(tryCatch(ex('res_5') && is.finite(g('res_5')$mu) && abs(g('res_5')$mu - e_res_5) < 1e-6, error = function(e) FALSE), "block 5 (analyze_block_5) incorrect")
  .add(tryCatch(ex('res_25') && is.finite(g('res_25')$mu) && abs(g('res_25')$mu - e_res_25) < 1e-6, error = function(e) FALSE), "block 25 (analyze_block_25) incorrect")
  .add(tryCatch(ex('res_38') && g('res_38')$cnt == e_res_38, error = function(e) FALSE), "block 38 (analyze_block_38) incorrect")
  .add(tryCatch(ex('res_53') && g('res_53')$cnt == e_res_53, error = function(e) FALSE), "block 53 (analyze_block_53) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
