### Analyse univariée
# Compter le nombre de filles et de garçons, 1 = fille et 2 = garçons

sum(stu_qqq$ST004D01T == 1, na.rm = TRUE) # 305759 filles
sum(stu_qqq$ST004D01T == 2, na.rm = TRUE) # 307906 garçons

# Proportions de filles et de garçons : 0.4982507 pour les filles soit 49,83 % et 0.5017493 soit 50,17% pour les garçons

#### Variables de vécu ####

sum(is.na(stu_qqq$ST345Q09JA)) # 364115 de NA

table(Genre = stu_qqq$ST004D01T, Stress = stu_qqq$ST345Q09JA) #       Genre     1     2     3     4     5
#                                                                     1         21690 30692 35817 30033  9391
#                                                                     2         10378 17410 36330 40783 17074

sum(is.na(stu_qqq$ST265Q04JA)) # 97531 de NA

table(Genre = stu_qqq$ST004D01T, Safety = stu_qqq$ST265Q04JA)

#  Safety      1      2      3      4
#  1          88432 139293  25812   7467
#  2        115605 107516  20453  11566


sum(is.na(stu_qqq$ST268Q01JA)) # 102716 de NA

table(Genre = stu_qqq$ST004D01T, Goût_Maths = stu_qqq$ST268Q01JA)

#   Goût Maths   1     2     3     4
#           1 73239 86400 71510 29765
#           2 58000 73115 79506 39426

sum(is.na(stu_qqq$ST295Q02JA)) # 51894 de NA
table(Genre = stu_qqq$ST004D01T, DM = stu_qqq$ST295Q02JA)

# DM     1      2      3      4      5      6
# 1  15423  20651  31908  44926  43696 128384
# 2  34064  30318  37659  43544  34013  97195

sum(is.na(stu_qqq$ST295Q05JA)) # 51674 de NA
table(Genre = stu_qqq$ST004D01T, Sport = stu_qqq$ST295Q05JA)

# SPORT/GENRE          1      2      3      4      5      6 
#                1   78411  34394  46783  43347  24053  57866
#                2  44331  22941  33152  42319  29250 105154

sum(is.na(stu_qqq$ST034Q06TA)) # 139815 de NA
table(Genre = stu_qqq$ST004D01T, LonelinessAtSchool = stu_qqq$ST034Q06TA)

# LonelinessAtSchool
#           1      2      3      4
#     1  14228  30793 114804  79825
#     2  17110  23515  93357 100241

sum(is.na(stu_qqq$ST265Q01JA)) # 86971 de NA
table(Genre = stu_qqq$ST265Q01JA, SecuriteTrajetVersEcole = stu_qqq$ST265Q01JA)



install.packages("dplyr")
library(dplyr)

# à faire pour chaque variable mais flemme, ça prend de la place
stu_qqq |>
  group_by(ST004D01T) |>
  summarise(
    n = n(),
    moyenne = mean(SKIPPING, na.rm = TRUE),
    ecart_type = sd(SKIPPING, na.rm = TRUE)
  )
summary(stu_qqq$SKIPPING)

####### Variables de performance #####
 # 1) LES MATHS

mean(stu_qqq$PV1MATH) # 440,8747
mean(stu_qqq$PV2MATH) # 440,9695
mean(stu_qqq$PV3MATH) # 441,0249
mean(stu_qqq$PV4MATH) # 440,9464
mean(stu_qqq$PV5MATH) # 440,9458
mean(stu_qqq$PV6MATH) # 440,8022
mean(stu_qqq$PV7MATH) # 440,8796
mean(stu_qqq$PV8MATH) # 440,8464
mean(stu_qqq$PV9MATH) # 440,8061
mean(stu_qqq$PV10MATH) # 440,8985

mean(c(440.8747, 440.9695, 441.0249, 440.9464, 440.9458, 440.8022, 440.8796, 440.8464, 440.8061, 440.8985)) # 440.8994


stu_qqq |>
  group_by(ST004D01T) |>
  summarise(
    n = n(),
    moyenne = mean(PV10MATH, na.rm = TRUE) # Moyenne en maths de 438 pour les filles et de 444 pour les garçons quelque soit le PV
  )

# 2) La lecture

mean(stu_qqq$PV1READ) # 438.2247
mean(stu_qqq$PV2READ) # 438.1556
mean(stu_qqq$PV3READ) # 438.0819
mean(stu_qqq$PV4READ) # 438.1346
mean(stu_qqq$PV5READ) # 438.1355
mean(stu_qqq$PV6READ) # 438.0263
mean(stu_qqq$PV7READ) # 437.9437
mean(stu_qqq$PV8READ) # 438.1661
mean(stu_qqq$PV9READ) # 438.0968
mean(stu_qqq$PV10READ) # 438.119

mean(c(438.2247, 438.1556, 438.0819, 438.1346, 438.1355, 438.0263, 437.9437, 438.1661, 438.0968, 438.119)) # 438.1084

stu_qqq |>
  group_by(ST004D01T) |>
  summarise(
    n = n(),
    moyenne = mean(PV10READ, na.rm = TRUE) # Moyenne en lecture de 451 pour les filles et de 426 pour les garçons
  )

# 3) Les sciences

mean(stu_qqq$PV1SCIE) # 450.4625
mean(stu_qqq$PV2SCIE) # 450.3194
mean(stu_qqq$PV3SCIE) # 450.3355
mean(stu_qqq$PV4SCIE) # 450.3793
mean(stu_qqq$PV5SCIE) # 450.325
mean(stu_qqq$PV6SCIE) # 450.4772
mean(stu_qqq$PV7SCIE) # 450.3635
mean(stu_qqq$PV8SCIE) # 450.2728
mean(stu_qqq$PV9SCIE) # 450.5025
mean(stu_qqq$PV10SCIE) # 450.366

mean(c(450.4625, 450.3194, 450.3355, 450.3793,450.325, 450.4772, 450.3635, 450.2728, 450.5025, 450.366)) # 450.3804

stu_qqq |>
  group_by(ST004D01T) |>
  summarise(
    n = n(),
    moyenne = mean(PV10SCIE, na.rm = TRUE) # Moyenne en lecture de 452 pour les filles et de 449 pour les garçons
  )
