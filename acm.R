#### ACM sur les données Canines ####
# Importation du fichier Canine
Canine <- read.csv(file = file.choose(), sep = "", row.names = 1)

# Conversion des variables en facteurs
for (i in 1:ncol(Canine)) {
  Canine[, i] <- as.factor(Canine[, i])
}

# ACM avec FactoMineR
library(FactoMineR)
library(factoextra)

res.mca <- MCA(Canine, quali.sup = 7) # Variable fonction en supplémentaire

# Étude de l'inertie
res.mca$eig
fviz_screeplot(res.mca) # Ébloui des valeurs propres

# Graphiques
plot.MCA(res.mca) # Graphique global
plot.MCA(res.mca, invisible = c("var", "quali.sup")) # Individus uniquement
plot.MCA(res.mca, invisible = c("ind")) # Modalités uniquement

# Coordonnées, contributions et qualité de représentation
res.mca$ind$coord
res.mca$ind$contrib
res.mca$ind$cos2

res.mca$var$coord
res.mca$var$contrib
res.mca$var$cos2

