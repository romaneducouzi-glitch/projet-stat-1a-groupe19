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
