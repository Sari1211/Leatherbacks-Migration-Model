str(penguins_clean)
table(penguins_clean$size_category, penguins_clean$species)

# 6 Empty environment and load cleaned data
rm(list = ls())
load("penguins_clean.RData")
# Visualization
library(ggplot2)
library(dplyr)
#7 relative Häufigkeit der Grössenkategorien pro Spezies Balkenplot
ggplot(penguins_clean, aes(x = species, fill = size_category)) +
  geom_bar(position = "fill") +
  ylab("Proportion") +
  xlab("Species") +
  labs(fill = "Size category")
#8 Dataset teilung nach Art, easier to Analyse per species
penguins_adelie    <- filter(penguins_clean, species == "Adelie")
penguins_chinstrap <- filter(penguins_clean, species == "Chinstrap")
penguins_gentoo    <- filter(penguins_clean, species == "Gentoo")
#9 Boxplots zeigen Median, Quartile und Ausreißer der Körpermasse
ggplot(penguins_clean, aes(x = sex, y = body_mass_kg)) +
  geom_boxplot() +
  facet_wrap(~ species) + #jede Spezies separat
  ylab("Body mass (kg)") +
  xlab("Sex")
#10 ECDF der Schnabellänge + Medianlinien, distribution
p_ecdf <- ggplot(penguins_clean, aes(x = bill_length_mm, colour = species)) +
  stat_ecdf() + #empirische Verteilungsfunktion der Schnabellänge
  xlab("Bill length (mm)") +
  ylab("ECDF")
#Medianlinien zeigen zentrale Tendenz jeder Spezies
medians <- penguins_clean %>%
  group_by(species) %>%
  summarize(med = median(bill_length_mm, na.rm = TRUE))

p_ecdf +
  geom_vline(data = medians, aes(xintercept = med, colour = species),
             linetype = "dashed") #Linien für Adelie, Chinstrap, Gentoo getrennt.
#11 ECDF ohne Median + vertikale Linie bei 40 mm
ggplot(penguins_clean, aes(x = bill_length_mm, colour = species)) +
  stat_ecdf() +
  geom_vline(xintercept = 40, linetype = "dotted") +
  xlab("Bill length (mm)") +
  ylab("ECDF")
#Dotted line bei 40 mm, zeigt welcher Anteil der Pinguine kürzere Schnäbel als 40 mm hat.
#12 Scatterplot Schnabellänge vs Schnabeltiefe
ggplot(penguins_clean,
       aes(x = bill_length_mm, y = bill_depth_mm, colour = species)) +
  geom_point() +
  xlab("Bill length (mm)") +
  ylab("Bill depth (mm)")
#Zeigt Beziehung zwischen Länge und Tiefe des Schnabels.
#Punkte farblich nach Art getrennt.
#Man kann Arten anhand von bill_length_mm und bill_depth_mm unterscheiden.
#Gentoo = lange, flache Schnäbel → rechts oben
#Adelie = kurze, tiefe Schnäbel → links oben
#Chinstrap = mittlere Länge/Tiefe → dazwischen


#Adelie-Pinguine sind fast alle small, Gentoo haben viele large
#Männchen sind generell schwerer als Weibchen (innerhalb jeder Art)
#Gentoo sind schwerer als Adelie und Chinstrap im Mittel
#Gentoo haben die längsten Schnäbel, Adelie die kürzesten
#Fast alle Gentoo > 40 mm. Adelie größtenteils < 40 mm

#Größe (Flipper) → Balkenplot
#Körpermasse → Boxplot
#Schnabellänge → ECDF
#Schnabellänge vs Tiefe → Scatterplot

getwd()
list.files()
