library(rvest)
library(tidyselect)
library(xml2)
library(tidyverse)
library(purrr)
library(readr)

link <- "http://books.toscrape.com/"
page <- read_html(link)
# call page to see the HTML structure.

titles <- page %>%
  html_elements("h3")

titles <- page %>%
  html_elements("h3") %>%
  html_text2()

titles <- page %>%
  html_elements("h3") %>% # Select all the headings tagged h3
  html_elements("a") %>% # Select all the links within those h3 tags
  html_attr("title") # Select the title attribute within the link tags

book_price <- page %>%
  html_elements(".price_color") %>%
  html_text2()

book_df <- tibble(
  title = titles,
  price = parse_number(book_price)
)
