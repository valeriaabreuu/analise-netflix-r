
head(netflix$listed_in)

#categorias = netflix %>%
  #group_by(listed_in) %>%
  #summarise(total=n()) %>%
  #arrange(desc(total))

#1.categorias dos filmes e séries

Filme_categoria=netflix %>%
  filter(type == "Movie") %>%
  group_by(listed_in) %>%
  summarise(total=n())

Série_categoria=netflix %>%
  filter(type == "TV Show") %>%
  group_by(listed_in) %>%
  summarise(total=n())

#2.Top10

top10_cat_filmes= Filme_categoria %>%
  arrange(desc(total)) %>%
  slice_head(n=10)
 
top10_cat_series= Série_categoria %>%
  arrange(desc(total)) %>%
  slice_head(n=10)

#3. categoria_portugues

#3.1.series

top10_cat_series=top10_cat_series %>%
  mutate(
    categoria_pt =case_when(
      listed_in == "Kids' TV" ~ "Séries infantis",
      
      listed_in == "International TV Shows, TV Dramas" ~
        "Séries internacionais de drama",
      
      listed_in == "Crime TV Shows, International TV Shows, TV Dramas" ~
        "Séries internacionais de crime e drama",
      
      listed_in == "Kids' TV, TV Comedies" ~
        "Comédias infantis",
      
      listed_in == "Reality TV" ~
        "Reality Shows",
      
      listed_in == "International TV Shows, Romantic TV Shows, TV Comedies" ~
        "Séries internacionais de romance e comédia",
      
      listed_in == "International TV Shows, Romantic TV Shows, TV Dramas" ~
        "Séries internacionais de romance e drama",
      
      listed_in == "Anime Series, International TV Shows" ~
        "Anime e Séries Internacionais",
      
      listed_in == "Docuseries" ~
        "Docusséries",
      
      listed_in == "TV Comedies" ~
        "Séries de Comédia"))

#3.2.filmes

top10_cat_filmes=top10_cat_filmes %>%
  mutate(
    categoria_pt2 =case_when(
      listed_in == "Dramas, International Movies" ~ "Dramas internacionais",
      
      listed_in == "Documentaries" ~
        "Documentários",
      
      listed_in == "Stand-Up Comedy" ~
        "Comédia stand-up",
      
      listed_in == "Comedies, Dramas, International Movies" ~
        "Comédias dramáticas internacionais",
      
      listed_in == "Dramas, Independent Movies, International Movies" ~
        "Dramas independentes internacionais",
      
      listed_in == "Children & Family Movies" ~
        "Filmes infantis e para família",
      
      listed_in == "Children & Family Movies, Comedies" ~
        "Comédias infantis e familiares",
      
      listed_in == "Documentaries, International Movies" ~
        "Documentários internacionais",
      
      listed_in == "Dramas, International Movies, Romantic Movies" ~
        "Dramas românticos internacionais",
      
      listed_in == "Comedies, International Movies" ~
        "Comédias internacionais"))




#4.Gráficos

#4.1 series

ggplot(top10_cat_series,
       aes(x = reorder(categoria_pt,total),
           y =total )) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 categorias entre séries da Netflix",
    x= "Categorias",
    y = "Quantidade") +
  theme(
      plot.title = element_text(hjust = 0.5))

# 4.2 Filmes

ggplot(top10_cat_filmes,
       aes(x = reorder(categoria_pt2,total),
           y =total )) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 categorias entre filmes da Netflix",
    x= "Categorias",
    y = "Quantidade",
    caption = "Elaborado pela autora com base no Netflix Titles Dataset (2021)") +
  theme(
    plot.title = element_text(hjust = 0.5))

ggsave("grafico_top10_series.png")
ggsave("grafico_top10_filmes.png")

getwd()
