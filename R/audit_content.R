#!/usr/bin/env Rscript
# audit_content.R: what information each arm's requested-changes text carries, for all
# 129 change items (referee comments R3.1 and R1.2; revision R1). Automated, heuristic
# classification by regular expressions over the canonical texts in changes.json,
# with the matched evidence written out per item so every call can be checked by hand.
#
#   Rscript R/audit_content.R
#
# Writes results/content_audit_items.csv (one row per item and arm, with evidence) and
# results/content_audit_summary.csv (counts per arm), plus a short report on stdout.
#
# Cue definitions (each applied to the text exactly as one arm sends it):
#   line_number      "line N" / "lines A-B"
#   function_or_tag  analyze_block_N, "block N", or the [block N] tag
#   quoted_line      the item's selected source line appears verbatim
#   replacement_code an explicit fix in code ("Use f(...)", "Change it to f(...)",
#                    "so the formula is ...")
#   code_fragment    any code-like fragment: a call f(...), a $ accessor, <-, ~, or a
#                    comparison between an identifier and a number
#   variable_name    an identifier that also occurs as a symbol in the seed script
#   error_description a diagnosis or contrastive cue ("not X", "instead of", "omits",
#                    "is wrong", "contains NA", "is NA", "insufficient", "missing")
#   anchor_dependent  wording that presupposes an anchor ("This ...", "this block", "here")
# For the control text the script also counts look-alike lines: seed lines with the
# same statement form as the flawed line (same assigned name and called function),
# which content search must tell apart.

setwd(normalizePath("."))
source("R/json_min.R")

seed_symbols <- function(seed) {
  pd <- utils::getParseData(parse(text = seed, keep.source = TRUE))
  unique(pd$text[pd$token %in% c("SYMBOL", "SYMBOL_FUNCTION_CALL", "SYMBOL_SUB", "STR_CONST")])
}
norm <- function(s) gsub("\\s+", " ", trimws(s))
first <- function(m) if (length(m) && !is.na(m[1]) && nzchar(m[1])) m[1] else ""
grab <- function(pattern, s, perl = TRUE) first(regmatches(s, regexpr(pattern, s, perl = perl)))

cues <- function(txt, sel, syms) {
  ids <- unique(regmatches(txt, gregexpr("[A-Za-z_.][A-Za-z0-9_.]*", txt))[[1]])
  ids <- gsub("^'|'$", "", ids)
  common <- c("a", "the", "it", "is", "in", "of", "to", "so", "and", "or", "not", "by",
              "with", "as", "be", "use", "this", "that", "on", "for", "an", "are", "if")
  vars <- setdiff(intersect(ids, gsub("^['\"]|['\"]$", "", syms)), common)
  ev <- c(
    line_number = grab("\\blines? [0-9]+", txt),
    function_or_tag = grab("analyze_block_[0-9]+|\\[block [0-9]+\\]|\\bblock [0-9]+", txt),
    quoted_line = if (nzchar(sel) && grepl(norm(sel), norm(txt), fixed = TRUE)) norm(sel) else "",
    replacement_code = grab("(Use|use|Change it to|so the formula is|Replace [^.]* with)\\s+[^ ,.]*[(~=]?[^.]*", txt),
    code_fragment = grab("[A-Za-z_.][A-Za-z0-9_.]*\\([^)]*\\)|[A-Za-z_]+\\$[A-Za-z_]+|<-|[a-z0-9]+ ~ [a-z0-9]|[A-Za-z_][A-Za-z0-9_]* *[<>]=? *[0-9]+|na\\.rm *= *TRUE", txt),
    variable_name = paste(head(vars, 4), collapse = " "),
    error_description = grab("\\bnot\\b[^.,;)]*|instead of[^.,;)]*|\\bomits\\b[^.,;]*|is wrong|contains NA|is NA|insufficient|missing[^.,;]*", txt),
    anchor_dependent = grab("^This\\b[^.]*|\\bthis block\\b|\\bhere\\b", txt))
  ev
}

# seed lines with the same statement form as the flawed line (assigned name + called function)
lookalikes <- function(seed, line) {
  key <- function(s) { s <- sub("#.*$", "", s)
    lhs <- grab("^\\s*[A-Za-z_.][A-Za-z0-9_.]*\\s*<-", s); fn <- grab("[A-Za-z_.][A-Za-z0-9_.]*\\(", sub("^[^<]*<-", "", s))
    if (!nzchar(lhs) || !nzchar(fn)) NA_character_ else paste(norm(lhs), fn) }
  k <- key(seed[line]); if (is.na(k)) return(NA_integer_)
  sum(vapply(seed, key, "") == k, na.rm = TRUE)
}

rows <- list()
for (d in sort(list.dirs("tasks", recursive = FALSE))) {
  ch <- json_read_file(file.path(d, "changes.json")); seed <- readLines(file.path(d, "seed.R"), warn = FALSE)
  syms <- seed_symbols(seed)
  for (i in seq_along(ch$changes)) {
    it <- ch$changes[[i]]; sel <- it$selected_text
    la <- if (it$start_line == it$end_line) lookalikes(seed, it$start_line) else NA_integer_
    # Two layers. Wording cues are read from each arm's own text (control_item or
    # feedback). Anchor cues come from the FileMark comment around the treatment text
    # (line label, quoted selection, and the [block N] tag inside it); the control has
    # none. "As sent" is either layer.
    for (arm in c("control", "treatment")) {
      txt <- if (arm == "control") it$control_item else it$feedback
      ev <- cues(txt, sel, syms)
      anchor <- c(line_number = arm == "treatment", quoted_line = arm == "treatment",
                  function_or_tag = arm == "treatment" && grepl("\\[block [0-9]+\\]", sel))
      sent <- setNames(nzchar(ev), names(ev)); sent[names(anchor)] <- sent[names(anchor)] | anchor
      rows[[length(rows) + 1]] <- data.frame(task_id = ch$task_id, tier = ch$tier, item = i, arm = arm,
        text = txt, lookalike_lines = la,
        as.list(setNames(nzchar(ev), paste0("wording_", names(ev)))),
        as.list(setNames(sent, paste0("sent_", names(ev)))),
        as.list(setNames(ev, paste0("ev_", names(ev)))),
        stringsAsFactors = FALSE, check.names = FALSE)
    }
  }
}
items <- do.call(rbind, rows)
write.csv(items, "results/content_audit_items.csv", row.names = FALSE)

cue_cols <- c("line_number", "function_or_tag", "quoted_line", "replacement_code", "code_fragment",
              "variable_name", "error_description", "anchor_dependent")
summ <- do.call(rbind, lapply(c("control", "treatment"), function(a) do.call(rbind, lapply(c("wording", "sent"),
  function(layer) { x <- items[items$arm == a, ]
    data.frame(arm = a, layer = if (layer == "sent") "as sent" else "wording only", items = nrow(x),
               t(setNames(colSums(x[, paste0(layer, "_", cue_cols)]), cue_cols)),
               mean_chars = round(mean(nchar(x$text))), check.names = FALSE) }))))
write.csv(summ, "results/content_audit_summary.csv", row.names = FALSE)
print(summ, row.names = FALSE)
c0 <- items[items$arm == "control", ]
cat(sprintf("\nidentical wording across arms: %d of %d items\n", sum(c0$text == items$text[items$arm == "treatment"]), nrow(c0)))
cat(sprintf("control items whose flawed line has look-alike lines (same assigned name and call): %d of %d single-line items (median %s lines per form)\n",
            sum(c0$lookalike_lines > 1, na.rm = TRUE), sum(!is.na(c0$lookalike_lines)), median(c0$lookalike_lines, na.rm = TRUE)))
