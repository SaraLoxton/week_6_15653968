library(rvest)
library(tidyselect)
library(xml2)
library(tidyverse)
library(purrr)
library(readr)

uber_link <- "https://www.trustpilot.com/review/ubereats.com"
uber_page <- read_html(link)
# call page to see the HTML structure.


# Selecting the <time> tag from the page, then pulling the timestamp
review_dates <- uber_page %>%
  html_nodes("article time[datetime]") %>% 
  html_attr("datetime") %>%
  as_datetime()
