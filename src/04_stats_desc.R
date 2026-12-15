numeros <- loto |>
  tidyr::pivot_longer(
    cols = starts_with("boule_"),
    values_to = "numero"
  ) |>
  group_by(numero) |>
  summarise(
    nombre_sorties = n(),
    derniere_sortie = max(date_de_tirage)
  )

rm(list = ls())

numeros |>
  arrange(derniere_sortie)


loto$jour_de_tirage <- (loto |> mutate(jour_de_tirage = str_trim(jour_de_tirage)))$jour_de_tirage


sum(loto$rapport_du_rang1)/nrow(loto)
# 7147574 en moyenne (élevé ?)

min(loto$rapport_du_rang1)
#333334

max(loto$rapport_du_rang1)
#3e+07


sum(loto$nombre_de_gagnant_au_rang1)/nrow(loto)
#o.21

loto$nb_grilles_estime <- 10*loto$nombre_de_gagnant_au_rang9

loto |>
  group_by(jour_de_tirage) |>
  summarise(moyenne_grilles = mean(nb_grilles_estime))

#SAMEDI


library(ggplot2)

loto |>
  mutate(
    moyenne_numeros = rowMeans(across(starts_with("boule_")))
  ) |>
  ggplot(aes(x = moyenne_numeros)) +
  geom_histogram(
    bins = 50,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution de la moyenne des cinq numéros tirés",
    x = "Moyenne des cinq numéros",
    y = "Nombre de tirages"
  ) +
  theme_minimal()

               