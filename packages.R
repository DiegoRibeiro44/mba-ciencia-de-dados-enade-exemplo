# Instala (se necessario) e carrega os pacotes do exemplo.
packages <- c(
  "rmarkdown",
  "readr",
  "ggplot2",
  "rmdformats",
  "plotly",
  "e1071",
  "dplyr",
  "Hmisc",
  "DescTools",
  "esquisse",
  "kableExtra",
  "gridExtra"
)

missing <- packages[!packages %in% installed.packages()[, "Package"]]
if (length(missing) > 0) {
  install.packages(missing, repos = "https://cloud.r-project.org")
}

invisible(lapply(packages, library, character.only = TRUE))
