check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_1 <- tapply(dd$y, dd$g, mean)
  e_res_5 <- mean(dd$x3, na.rm = TRUE)
  .add(tryCatch(ex('res_1') && length(g('res_1')$gm) == length(e_res_1) && max(abs(as.numeric(g('res_1')$gm) - as.numeric(e_res_1))) < 1e-6, error = function(e) FALSE), "block 1 (analyze_block_1) incorrect")
  .add(tryCatch(ex('res_2') && is.finite(g('res_2')$sdz) && abs(g('res_2')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 2 (analyze_block_2) incorrect")
  .add(tryCatch(ex('res_5') && is.finite(g('res_5')$mu) && abs(g('res_5')$mu - e_res_5) < 1e-6, error = function(e) FALSE), "block 5 (analyze_block_5) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
