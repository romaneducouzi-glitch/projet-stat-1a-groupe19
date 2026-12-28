# Installer le package si nécessaire
install.packages("aws.s3")

# Charger le package
library(aws.s3)

# Afficher les fichiers du bucket
aws.s3::get_bucket(
  bucket = "romaneguirardel",
  prefix = "diffusion/projet/input/",
  region = ""
)

library(aws.s3)

save_object(
  object = "diffusion/projet/input/stu_qqq.rds",
  bucket = "romaneguirardel",
  file = "stu_qqq.rds",
  region = ""
)

