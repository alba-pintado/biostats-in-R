invisible(Sys.setlocale("LC_CTYPE", "C.UTF-8"))
suppressPackageStartupMessages({ library(ggplot2); library(dplyr); library(broom) })
knitr::opts_chunk$set(message = FALSE, warning = FALSE, fig.align = "center", fig.width = 7, fig.height = 4, dpi = 120)
PINK <- "#EC6C97"; DEEP <- "#7A2048"; PAL <- c(DEEP, PINK, "#2B4C9B", "#E0A526", "#5BA88F", "#9B6BC4")
theme_set(theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold", colour = DEEP),
                                                panel.grid.minor = element_blank()))
scale_colour_discrete <- function(...) scale_colour_manual(values = PAL, ...)
scale_fill_discrete   <- function(...) scale_fill_manual(values = PAL, ...)
fmt_p <- function(p) ifelse(p < 0.001, "< 0.001", sprintf("%.3f", p))
