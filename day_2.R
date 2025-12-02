library(tidyverse)

source('aoc_functions.R')

download_advent(2019, 2)

# input <- '1,1,1,4,99,5,6,0,99' %>%
#   str_split(',') %>% unlist() %>% as.integer()

input <- input %>% 
  str_split(',') %>% unlist() %>% as.integer()

input[2] <- 12
input[3] <- 2

current_position <- 1

current_opcode <- input[current_position]

while(current_opcode != 99) {
  
  current_opcode <- input[current_position]
  
  if(!current_opcode %in% c(1 ,2, 99)) stop('error')
  
  if(current_opcode == 1) {
    input[input[current_position + 3] + 1] <- input[input[current_position + 1] + 1] +
      input[input[current_position + 2] + 1] 
  } else {
    
    input[input[current_position + 3] + 1] <- input[input[current_position + 1] + 1] *
      input[input[current_position + 2] + 1] 
    
  }
  
  current_position <- current_position + 4
}

input
