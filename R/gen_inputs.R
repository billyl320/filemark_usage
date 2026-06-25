# gen_inputs.R — derive BOTH arms' inputs from the canonical change list.
#
#   TREATMENT input -> feedback.md   (exact FileMark .feedback.md export format)
#   CONTROL   input -> prompt_control.txt (same changes as a holistic prose list)
#
# Both are produced from the same `changes` so the only difference between arms
# is delivery format. assert_content_parity() guards that invariant.

# Reproduce FileMark's export schema (see textbook-feedback/src/extension.ts).
build_feedback_md <- function(filepath, seed_lines, changes, exported = "EXPORTED") {
  md <- c(
    sprintf("# Feedback: %s", basename(filepath)),
    sprintf("File: `%s`", filepath),
    sprintf("Exported: %s", exported),
    "",
    "---",
    ""
  )
  for (i in seq_along(changes)) {
    it <- changes[[i]]
    sl <- it$start_line; el <- it$end_line
    line_label <- if (sl == el) sprintf("line %d", sl) else sprintf("lines %d–%d", sl, el)
    sel <- trimws(paste(seed_lines[sl:el], collapse = "\n"))
    md <- c(md,
      sprintf("## Comment %d (%s)", i, line_label),
      "",
      "**Selected text:**",
      "```",
      sel,
      "```",
      "",
      sprintf("**Feedback:** %s", it$feedback),
      "",
      "---",
      ""
    )
  }
  md
}

# Holistic plain-prompt rendering of the SAME changes (no line anchoring).
build_control_prompt <- function(changes) {
  bullets <- vapply(seq_along(changes), function(i) {
    sprintf("%d. %s", i, changes[[i]]$control_item)
  }, character(1))
  c("Please make the following changes to the script:", "", bullets)
}

# Guarantee the two arms carry the same number of (non-empty) change items.
assert_content_parity <- function(changes) {
  if (length(changes) < 1L) stop("content parity: no changes")
  for (i in seq_along(changes)) {
    it <- changes[[i]]
    if (is.null(it$feedback)     || !nzchar(trimws(it$feedback)))
      stop(sprintf("content parity: change %d has empty feedback", i))
    if (is.null(it$control_item) || !nzchar(trimws(it$control_item)))
      stop(sprintf("content parity: change %d has empty control_item", i))
  }
  invisible(TRUE)
}
