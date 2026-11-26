# Sourced by an invisible chunk at the top of every page. The packages are shown
# to readers once, on the home page.
library(lme4)
library(lmerTest)
library(ggplot2)
library(data.table)
library(magrittr)

# P-value at a fixed number of significant digits, so the text can quote it
fmt_p <- function(p, digits = 3) {
  format.pval(p, digits = digits, eps = 0.0001)
}

# Overall p-value of a fitted lm model: the F-test on the last line of summary().
# Intercept-only models have no F-test, and return NA.
p_overall <- function(model) {
  f <- summary(model)$fstatistic
  if (is.null(f)) {
    return(NA_real_)
  }
  pf(f[1], f[2], f[3], lower.tail = FALSE)
}

# Axis styling shared by the tutorial's figures
theme_osc <- function() {
  theme_classic() +
    theme(
      panel.border = element_blank(),
      axis.line = element_line(linewidth = 0.5),
      axis.title = element_text(face = "bold", size = 13),
      axis.text = element_text(size = 10)
    )
}
