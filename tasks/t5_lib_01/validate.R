check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_15 <- sum(dd$x1 > 1)
  e_res_23 <- tapply(dd$y, dd$g, mean)
  e_res_35 <- sum(dd$x1 > 1)
  e_res_48 <- tapply(dd$y, dd$g, mean)
  .add(tryCatch(ex('res_15') && g('res_15')$cnt == e_res_15, error = function(e) FALSE), "block 15 (analyze_block_15) incorrect")
  .add(tryCatch(ex('res_23') && length(g('res_23')$gm) == length(e_res_23) && max(abs(as.numeric(g('res_23')$gm) - as.numeric(e_res_23))) < 1e-6, error = function(e) FALSE), "block 23 (analyze_block_23) incorrect")
  .add(tryCatch(ex('res_35') && g('res_35')$cnt == e_res_35, error = function(e) FALSE), "block 35 (analyze_block_35) incorrect")
  .add(tryCatch(ex('res_48') && length(g('res_48')$gm) == length(e_res_48) && max(abs(as.numeric(g('res_48')$gm) - as.numeric(e_res_48))) < 1e-6, error = function(e) FALSE), "block 48 (analyze_block_48) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
