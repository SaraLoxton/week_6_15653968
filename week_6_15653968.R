library(rvest)
library(tidyselect)
library(xml2)
library(tidyverse)
library(purrr)
library(readr)
library(lubridate) #added this to help with the ratings section

uber_link <- "https://www.trustpilot.com/review/ubereats.com"
uber_page <- read_html(link)
# call page to see the HTML structure.


# Selecting the <time> tag from the page, then pulling the timestamp
review_dates <- uber_page %>%
  html_nodes("article time[datetime]") %>% 
  html_attr("datetime") %>%
  as_datetime()

#adding this to help with the ratings extraction
extract_rating <- function(rating_text) {
  as.integer(sub(".*?(\\d) out of 5.*", "\\1", rating_text))
}

#Collects the rating from the sight then converts them to intergers
review_ratings <- uber_page %>%
  html_nodes("[aria-label*='Rated']") %>%
  html_attr("aria-label") %>%
  .[grepl("Rated", .)] %>%
  extract_rating()  

