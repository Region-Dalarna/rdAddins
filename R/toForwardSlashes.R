# fil: R/toForwardSlashes.R
toForwardSlashes <- function() {
  if (!requireNamespace("rstudioapi", quietly = TRUE)) {
    stop("Paketet 'rstudioapi' behövs.")
  }
  ctx <- rstudioapi::getActiveDocumentContext()
  if (is.null(ctx)) return(invisible())
  
  # Gå igenom alla markeringar (RStudio stödjer flera samtidiga)
  for (sel in ctx$selection) {
    # Vi gör bara något om det faktiskt finns markerad text
    if (nzchar(sel$text)) {
      # Byt alla backslash (\\) mot slash (/)
      new_txt <- gsub("\\\\", "/", sel$text, perl = TRUE)
      # Ersätt markeringen “in place”
      rstudioapi::modifyRange(sel$range, new_txt, id = ctx$id)
    }
  }
  invisible(TRUE)
}
