#' ---
#' title: What's new in v0.3.0
#' author: Kyle Baron
#' output: github_document
#' ---
#' 

#' # What does lastdose do?
#' 
#' `lastdose` calculates time since last dose in your nmtran-like data set
#' 
#+ include = FALSE
knitr::opts_chunk$set(comment = '.')
#' 
#+ message = FALSE, warning = FALSE
library(lastdose)
library(tidyverse)

data <- read_csv(system.file("csv", "data1.csv", package = "lastdose"))

#' Calculate after dose and amount of last dose
data %>% lastdose() 


#+ include=FALSE
data1 <- rename(data, TAFD = TIME)
data2 <- mutate(
  data, 
  USUBJID = paste0("SOME-STUDY-ID-", formatC(ID, width = 3, flag = "0"))
) %>% select(USUBJID,everything()) %>% select(-ID)
origin <- as.POSIXct(0, origin = "2018-02-03", tz = "UTC")
data3 <- mutate(data, DATETIME = origin + TIME * 60 * 60, TIME = NULL)
data3 <- select(data3, ID, DATETIME, everything())
#+ 

#' # User-specified `TIME` column
#' 
#' - Previous requirement was that the column was called `TIME`; now we'll 
#'   ask to use `TAFD` instead
#' 
#' 
data1 %>% lastdose(time_col = "TAFD")

#' # Character ID info
#' 
#' - For example, when you only have `USUBJID`
#' - Previous requirement was `ID` as `numeric`
#' 
data2 %>% lastdose(id_col = "USUBJID")

#' # Use `DATETIME` to calculate time after dose
#' 
#' This hopefully allows you to calculate `TAD` earlier in your DA process, 
#' for example when you are checking how doses and observations fit together
#' 
#' - `DATETIME` should be `POSIXct`
#' - you have to specify the time unit

data3 %>% lastdose(time_col = "DATETIME", time_unit = "hours")
