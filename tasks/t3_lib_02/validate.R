check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_1 <- mean(dd$x3, na.rm = TRUE)
  e_res_4 <- sum(dd$x1 > 1)
  .add(tryCatch(ex('res_1') && is.finite(g('res_1')$mu) && abs(g('res_1')$mu - e_res_1) < 1e-6, error = function(e) FALSE), "block 1 (analyze_block_1) incorrect")
  .add(tryCatch(ex('res_3') && is.finite(g('res_3')$sdz) && abs(g('res_3')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 3 (analyze_block_3) incorrect")
  .add(tryCatch(ex('res_4') && g('res_4')$cnt == e_res_4, error = function(e) FALSE), "block 4 (analyze_block_4) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
