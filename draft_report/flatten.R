# Builds the single-file Team02-06_project.qmd (in the project folder, next to
# data/ and project_templet.scss) for Canvas by pasting every
# {{< include ... >}} from main.qmd in place. Run from anywhere in the project:
#   source(here::here("draft_report", "flatten.R"))
# Then render Team02-06_project.qmd and check the HTML before uploading.

library(here)

main  <- readLines(here("draft_report", "main.qmd"), warn = FALSE)
regex <- "^\\{\\{<\\s*include\\s+(\\S+)\\s*>\\}\\}\\s*$"

out <- unlist(lapply(main, function(line) {
  m <- regmatches(line, regexec(regex, line))[[1]]
  if (length(m)) c(readLines(here("draft_report", m[2]), warn = FALSE), "") else line
}))

writeLines(out, here("Team02-06_project.qmd"))
message("Wrote Team02-06_project.qmd in the project folder. Now render it and check the HTML.")

