library(rvest)
library(tidyselect)
library(xml2)
library(tidyverse)
library(purrr)
library(readr)
library(lubridate) #added this to help with the ratings section
library(tibble) #added this too for the connection of the datasets section

uber_link <- "https://www.trustpilot.com/review/ubereats.com"
uber_page <- read_html(uber_link)
# call page to see the HTML structure.

# helper from the lab
extract_rating <- function(rating_text) {
  as.integer(sub(".*?(\\d) out of 5.*", "\\1", rating_text))
}

#work per review card so lengths stay aligned
cards <- html_elements(uber_page, "article[data-service-review-id]")

#getting the rating of the Ubereats reviews, making them into ints
rating_from_card <- function(card) {
  x <- card %>% html_element("img[alt*='Rated']") %>% html_attr("alt")
  if (!is.na(x)) return(extract_rating(x))
  
  x <- card %>% html_element("[aria-label*='Rated']") %>% html_attr("aria-label")
  if (!is.na(x)) return(extract_rating(x))
  
  x <- card %>% html_attr("data-service-review-rating")
  if (!is.na(x)) return(as.integer(x))
  
  NA_integer_
}

#getting all the dateTime from the reviews
scrape_page <- function(i) {
  pg    <- read_html(paste0(uber_page, i))   # paste0 stuff
  cards <- html_elements(pg, "article")
  
  dates <- cards %>%
    html_element("time[datetime]") %>%
    html_attr("datetime") %>%
    as_datetime()
  
  ratings <- map_int(cards, rating_from_card)
  
  tibble(page = i, date = dates, rating = ratings)
}

#connecting the ratings and dates into a full dataset
all_reviews <- tibble()
for (i in 1:5) {
  all_reviews <- bind_rows(all_reviews, scrape_page(i))
}

#checking for my own sanity
nrow(all_reviews)
count(all_reviews, rating, sort = TRUE)
head(all_reviews)
view(all_reviews)

# they put a 5-star rating on the tops of all the pages, if this was a report I would love to look into that