suppressPackageStartupMessages({ library(ggplot2); library(dplyr); library(broom) })
knitr::opts_chunk$set(message = FALSE, warning = FALSE, fig.align = "center", fig.width = 7, fig.height = 4, dpi = 120)
PINK <- "#EC6C97"; DEEP <- "#7A2048"; PAL <- c(DEEP, PINK, "#F4A6C0", "#B04A73", "#5E1838", "#F8CFDC")
theme_set(theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold", colour = DEEP),
                                                panel.grid.minor = element_blank()))
scale_colour_discrete <- function(...) scale_colour_manual(values = PAL, ...)
scale_fill_discrete   <- function(...) scale_fill_manual(values = PAL, ...)
fmt_p <- function(p) ifelse(p < 0.001, "< 0.001", sprintf("%.3f", p))
