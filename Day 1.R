library(tidyverse)

source('aoc_functions.R')

download_advent(2019,1)


fuel <- function(x) floor(x/3)  -2

df1 <- input %>% 
  tibble(X1 = .) %>% mutate("fuel_1" = fuel(as.numeric(X1)))

sum(df1$fuel_1)



# Part 2 ------------------------------------------------------------------



i=1

while(max(df1[ncol(df1)]) > 0) {
 i <<- i + 1
 
 old_column_var <<- sym(paste0("fuel_", i-1))
 new_column_var <<- sym(paste0("fuel_", i))
  
  
  df1 <- df1 %>%
    mutate(!!new_column_var := fuel(!!old_column_var))
}

df_final <- df1 %>% 
  mutate(across(.fns = ~ifelse(. < 0 , 0, .)))

sum(df_final[-1])
