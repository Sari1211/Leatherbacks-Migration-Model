source("C:\\Users\\saraj\\Desktop\\R-Course\\Assignment5.R")

#2 Fish-Daten einlesen
fish <- read.csv("C:\\Users\\saraj\\Desktop\\R-Course\\Fish.csv", header = TRUE)

#3 Species als Faktor umwandeln
fish$Species <- as.factor(fish$Species)

#4 Pairwise-comparisons Function
pairwise_comparisons <- function(Y, X, alpha=0.05, correction="holm", display=TRUE, print=TRUE) {
  groups <- levels(as.factor(X))
  pairs <- combn(groups, 2, simplify = FALSE)
  res_list <- lapply(pairs, function(pr){
    y1 <- Y[X == pr[1]]
    y2 <- Y[X == pr[2]]
    p <- wilcox.test(y1, y2)$p.value
    data.frame(Group1=pr[1], Group2=pr[2], p_raw=p, stringsAsFactors = FALSE)
  })
  df <- do.call(rbind, res_list)
  
  if(correction %in% c("holm","both")) df$p_holm <- p.adjust(df$p_raw,"holm")
  if(correction %in% c("bonferroni","both")) df$p_bonferroni <- p.adjust(df$p_raw,"bonferroni")
  
  if(display) print(df)
  return(df)
}

#5 Analysen mit verschiedenen Parametern
#Holm, alpha = 0.05
res_holm <- pairwise_comparisons(Y = fish$Weight,
                                 X = fish$Species,
                                 alpha = 0.05,
                                 correction = "holm",
                                 display = TRUE,
                                 print = TRUE)
#Tabelle mit Group1, Group2, rohen p-Werten und Holm-adjusted.

#Bonferroni, alpha = 0.05
res_bonf <- pairwise_comparisons(Y = fish$Weight,
                                 X = fish$Species,
                                 alpha = 0.05,
                                 correction = "bonferroni",
                                 display = TRUE,
                                 print = TRUE)
#Bonferroni ist konservativer, weniger Paare sind signifikant, man sieht welche Paare noch als signifikant gelten

#Both, alpha = 0.01
res_both <- pairwise_comparisons(Y = fish$Weight,
                                 X = fish$Species,
                                 alpha = 0.01,
                                 correction = "both",
                                 display = TRUE,
                                 print = TRUE)

#6 Signifikante Paare extrahieren
#Holm
sig_holm <- res_holm[res_holm$p_holm < 0.05, ]
print("Significant pairs (Holm):")
print(sig_holm)
#Bonferroni
sig_bonf <- res_bonf[res_bonf$p_bonferroni < 0.05, ]
print("Significant pairs (Bonferroni):")
print(sig_bonf)
#Both + alpha = 0.01
sig_both <- res_both[res_both$p_holm < 0.01 | res_both$p_bonferroni < 0.01, ]
print("Significant pairs (Both, alpha = 0.01):")
print(sig_both)
#welche Fischarten sich im Gewicht unterscheiden.
#Man erkennt, wie sich die Signifikanz mit Korrektur und alpha verändert.

#7 Heatmaps für Visualisierung
library(ggplot2)
library(scales)
library(gridExtra)

make_plot <- function(df_col, name_col){
  plot_data <- df[, c("Group1", "Group2", df_col)]
  names(plot_data) <- c("Group1","Group2","value")
  ggplot(plot_data, aes(x=Group1, y=Group2, fill=value)) +
    geom_tile(color="lightgray") +
    scale_fill_gradientn(colors=c("green","white","red"),
                         values=rescale(c(0,0.05,1)), name="P-value") +
    geom_text(aes(label=sprintf("%.3f", value)), size=3) +
    theme_minimal() +
    labs(title=name_col) +
    theme(axis.title=element_blank(), panel.grid.major=element_blank())
}

# Heatmaps erzeugen
df <- res_holm  # z.B. für Holm
plot_holm <- make_plot("p_holm", "Holm-adjusted P-values")
grid.arrange(plot_holm)
#So erkennt man auf einen Blick, welche Paare sich unterscheiden
