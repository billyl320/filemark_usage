check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_5 <- tapply(dd$y, dd$g, mean)
  e_res_33 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_77 <- sum(dd$x1 > 1)
  .add(tryCatch(ex('res_5') && length(g('res_5')$gm) == length(e_res_5) && max(abs(as.numeric(g('res_5')$gm) - as.numeric(e_res_5))) < 1e-6, error = function(e) FALSE), "block 5 (analyze_block_5) incorrect")
  .add(tryCatch(ex('res_11') && is.finite(g('res_11')$sdz) && abs(g('res_11')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 11 (analyze_block_11) incorrect")
  .add(tryCatch(ex('res_33') && is.finite(g('res_33')$rmse) && abs(g('res_33')$rmse - e_res_33) < 1e-6, error = function(e) FALSE), "block 33 (analyze_block_33) incorrect")
  .add(tryCatch(ex('res_77') && g('res_77')$cnt == e_res_77, error = function(e) FALSE), "block 77 (analyze_block_77) incorrect")
  .add(tryCatch(ex('res_86') && is.finite(g('res_86')$sdz) && abs(g('res_86')$sdz - 1) < 1e-6, error = function(e) FALSE), "block 86 (analyze_block_86) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
