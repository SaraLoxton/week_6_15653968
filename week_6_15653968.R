library(rvest)
library(tidyselect)
library(xml2)
library(tidyverse)
library(purrr)
library(readr)

link <- "https://www.trustpilot.com/review/ubereats.com"
page <- read_html(link)
# call page to see the HTML structure.
