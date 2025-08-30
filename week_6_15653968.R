library(rvest)
library(tidyselect)
library(xml2)
library(tidyverse)
library(purrr)
library(readr)
library(lubridate) #added this to help with the ratings section
library(tibble)

uber_link <- "https://www.trustpilot.com/review/ubereats.com"
uber_page <- read_html(uber_link)
# call page to see the HTML structure.

# helper from the lab
extract_rating <- function(rating_text) {
  as.integer(sub(".*?(\\d) out of 5.*", "\\1", rating_text))
}

#work per review card so lengths stay aligned
cards <- html_elements(uber_page, "article[data-service-review-id]")

#dates
review_dates <- uber_page %>%
  html_elements("article time[datetime]") %>%
  html_attr("datetime") %>%
  as_datetime()

#ratings (use aria-label text: "Rated X out of 5 stars")
review_ratings <- uber_page %>%
  html_elements("article img[alt*='Rated']") %>%   # <- key change
  html_attr("alt") %>%
  extract_rating()

reviews_df <- tibble(date = review_dates, rating = review_ratings)


length(review_dates); length(review_ratings)
head(reviews_df); View(reviews_df)
