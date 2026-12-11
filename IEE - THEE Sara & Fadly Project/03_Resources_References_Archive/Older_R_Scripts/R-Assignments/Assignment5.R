library(ggplot2) #für die Heatmaps (Grafiken)
library(gridExtra) #um mehrere Plots in einem Raster anzuzeigen
library(scales) #für Farbskalen (rescale)

# Daten einlesen (absoluter Pfad)
fish <- read.csv("C:\\Users\\saraj\\Desktop\\R-Course\\Fish.csv", header = TRUE)
fish$Species <- as.factor(fish$Species) #Species wird als Faktor gespeichert

# Variablen definieren
Y <- fish$Weight
X <- fish$Species
groups <- levels(X) #Alle Fischarten als Vektor
pairs <- combn(groups, 2, simplify = FALSE) #Alle Kombinationen von 2 Gruppen für paarweise Vergleiche

# 1. Wilcoxon tests for all pairs
res_list <- lapply(pairs, function(pr) {
  g1 <- pr[1]
  g2 <- pr[2]
  y1 <- Y[X == g1]
  y2 <- Y[X == g2]
  p_raw <- wilcox.test(y1, y2)$p.value #prüft, ob die Gewichte der zwei Arten unterschiedlich verteilt sind (nicht-parametrisch)
  data.frame(Group1 = g1, Group2 = g2, p_raw = p_raw,
             stringsAsFactors = FALSE)
})
df <- do.call(rbind, res_list)

# Adjust p-values
correction <- "holm"
alpha <- 0.05

if (correction %in% c("holm", "both")) {
  df$p_holm <- p.adjust(df$p_raw, method = "holm")
}
if (correction %in% c("bonferroni", "both")) {
  df$p_bonferroni <- p.adjust(df$p_raw, method = "bonferroni")
}
#verhindern zu viele zufällige Signifikante

# 2. Print comparison of changed conclusions
raw_sig <- df$p_raw < alpha
out <- data.frame(Group1 = df$Group1,
                  Group2 = df$Group2,
                  p_raw = raw_sig)

cols_to_check <- intersect(c("p_holm", "p_bonferroni"), names(df))
if (length(cols_to_check) > 0) {
  for(col in cols_to_check) out[[col]] <- df[[col]] < alpha
  changed <- apply(out[, cols_to_check, drop = FALSE], 1, function(z) any(z != out$p_raw))
  changed_out <- out[changed, , drop = FALSE] #zeigt Paare, bei denen sich das Ergebnis nach p-Wert Anpassung ändert
  if (nrow(changed_out) > 0) print(changed_out)
}

# 3. Heatmaps erstellen
plot_list <- list()
make_plot <- function(df_col, name_col) {
  plot_data <- df[, c("Group1", "Group2", df_col)]
  names(plot_data) <- c("Group1", "Group2", "value")
  ggplot(plot_data, aes(x = Group1, y = Group2, fill = value)) +
    geom_tile(color = "lightgray") +
    scale_fill_gradientn(
      colors = c("green", "white", "red"), #White alpha-schwelle
      values = rescale(c(0, alpha, 1)),
      name = "P-value"
    ) +
    geom_text(aes(label = sprintf("%.3f", value)), size = 3) + #exakter p-Wert
    theme_minimal() +
    labs(title = name_col) +
    theme(axis.title = element_blank(),
          panel.grid.major = element_blank())
}

plot_list[[length(plot_list) + 1]] <- make_plot("p_raw", "Raw p-values")
if ("p_holm" %in% names(df)) plot_list[[length(plot_list)+1]] <- make_plot("p_holm", "Holm-adjusted")
if ("p_bonferroni" %in% names(df)) plot_list[[length(plot_list)+1]] <- make_plot("p_bonferroni", "Bonferroni-adjusted")

do.call(grid.arrange, plot_list) #mehrere Plots nebeneinander

# 4. Dataframe ausgeben,zeigt alle Tests, p-Werte und angepasste p-Werte
df

#Jede Zelle = Vergleich zweier Arten
#Farbe = Signifikanz
#Zahl = p-Wert

