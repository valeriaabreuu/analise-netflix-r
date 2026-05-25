

install.packages("dplyr")
library(dplyr)

install.packages("ggplot2")
library(ggplot2)

install.packages("tidyverse")
library(tidyverse)

netflix=netflix_titles 

head(netflix)
names(netflix)
str(netflix)
dim(netflix)


tipos = netflix %>%
  group_by(type) %>%
  summarise(total=n())

tipos$type = c("Filmes", "Séries")

ggplot(tipos,
       aes(x=type,
           y=total)) +
  geom_col() +
  labs(
    title = "Filmes e séries na Netflix",
    x= NULL,
    y = "Quantidade",
    caption = "Elaborado pela autora com base no Netflix Titles Dataset (2021)") +
  theme(
    plot.title = element_text(hjust = 0.5))
  
  
