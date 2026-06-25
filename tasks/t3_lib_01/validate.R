check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_3 <- tapply(dd$y, dd$g, mean)
  e_res_5 <- sum(dd$x1 > 1)
  .add(tryCatch(ex('res_3') && length(g('res_3')$gm) == length(e_res_3) && max(abs(as.numeric(g('res_3')$gm) - as.numeric(e_res_3))) < 1e-6, error = function(e) FALSE), "block 3 (analyze_block_3) incorrect")
  .add(tryCatch(ex('res_4') && is.finite(g('res_4')$sdz) && abs(g('res_4')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 4 (analyze_block_4) incorrect")
  .add(tryCatch(ex('res_5') && g('res_5')$cnt == e_res_5, error = function(e) FALSE), "block 5 (analyze_block_5) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
