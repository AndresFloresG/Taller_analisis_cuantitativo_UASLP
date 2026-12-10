local({
  librs <- c(
    "ggplot2",
    "stringi",
    "nortest",
    "lattice",
    "car",
    "olsrr",
    "tidyverse",
    "janitor",
    "psych",
    "lavaan",
    "flextable",
    "officer",
    "officedown"
  )
  invisible(pacman::p_load(char = librs, update = FALSE, install = FALSE, character.only = TRUE))
  invisible(pacman::p_unload(char = librs, character.only = T))
})
