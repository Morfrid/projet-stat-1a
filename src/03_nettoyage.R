loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)


loto <- loto |> select(
  -contains("second_tirage"),
  -contains("codes_gagnants"),
  -date_de_forclusion,
  -numero_7,
  -50,
  -devise
)


# Export df communes
aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = "s3://aymene/diffusion/projet/input/loto.csv",
  bucket = bucket_name,
  opts = list("region" = "")
)



