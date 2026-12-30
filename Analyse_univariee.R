# Compter le nombre de filles et de garçons, 1 = fille et 2 = garçons

sum(stu_qqq$ST004D01T == 1, na.rm = TRUE) # 305759 filles
sum(stu_qqq$ST004D01T == 2, na.rm = TRUE) # 307906 garçons

# Proportions de filles et de garçons : 0.4982507 pour les filles soit 49,83 % et 0.5017493 soit 50,17% pour les garçons

head(stu_qqq$ST345Q09JA, 50)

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
    moyenne = mean(SKIPPING, na.rm = TRUE),
    ecart_type = sd(SKIPPING, na.rm = TRUE)
  )
summary(stu_qqq$SKIPPING)
