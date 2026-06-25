check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_29 <- sum(dd$x1 > 1)
  e_res_41 <- mean(dd$x3, na.rm = TRUE)
  e_res_44 <- sum(dd$x1 > 1)
  e_res_47 <- tapply(dd$y, dd$g, mean)
  .add(tryCatch(ex('res_29') && g('res_29')$cnt == e_res_29, error = function(e) FALSE), "block 29 (analyze_block_29) incorrect")
  .add(tryCatch(ex('res_41') && is.finite(g('res_41')$mu) && abs(g('res_41')$mu - e_res_41) < 1e-6, error = function(e) FALSE), "block 41 (analyze_block_41) incorrect")
  .add(tryCatch(ex('res_44') && g('res_44')$cnt == e_res_44, error = function(e) FALSE), "block 44 (analyze_block_44) incorrect")
  .add(tryCatch(ex('res_47') && length(g('res_47')$gm) == length(e_res_47) && max(abs(as.numeric(g('res_47')$gm) - as.numeric(e_res_47))) < 1e-6, error = function(e) FALSE), "block 47 (analyze_block_47) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
