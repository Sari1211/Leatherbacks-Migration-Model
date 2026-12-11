# 1) URL festlegen (das hast du schon)
url <- "https://raw.githubusercontent.com/allisonhorst/palmerpenguins/master/inst/extdata/penguins.csv"

# 2) Datei in dein aktuelles Arbeitsverzeichnis herunterladen
download.file(url, destfile = "penguins.csv", mode = "wb")

# 3) CSV lokal einlesen
penguins <- read.csv("penguins.csv", stringsAsFactors = TRUE)
#Der Datensatz wird von GitHub heruntergeladen und lokal als penguins.csv gespeichert.Anschließend wird die CSV in R eingelesen.
#penguins enthält alle 344 Beobachtungen mit Variablen wie species, sex, bill_length_mm, etc.

# 1. Read data
penguins <- read.csv("penguins.csv", stringsAsFactors = TRUE)

# 2. body_mass_kg in Aufgabe 9 kilogramm 
penguins$body_mass_kg <- penguins$body_mass_g / 1000
#dataframe$variable(Spalte)

# 3. Missing values in sex, then remove
sum(is.na(penguins$sex))        # how many NAs
penguins_clean <- subset(penguins, !is.na(sex))
#zeigt, wie viele fehlende Werte es gibt (hier 11).
#Alle Zeilen mit NA in sex werden entfernt → sauberer Datensatz

# 4. size_category from flipper_length_mm
penguins_clean$size_category <- with(
  penguins_clean,
  cut(
    flipper_length_mm,
    breaks = c(-Inf, 200, 220, Inf), #länge(kleiner 200,200-220, gösser 220)
    labels = c("small", "medium", "large"),
    right = TRUE
  )
)

# 5. Save cleaned data
save(penguins_clean, file = "penguins_clean.RData")

getwd() # zeigt¨aktuelles Arbeitsverzeichnis
list.files() # zeigt, ob "penguins.csv" darin liegt

