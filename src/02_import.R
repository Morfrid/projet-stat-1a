library(aws.s3)

bucket_name <- "aymene"
file_path <- "s3://aymene/diffusion/projet/input/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

summary(loto_raw)

