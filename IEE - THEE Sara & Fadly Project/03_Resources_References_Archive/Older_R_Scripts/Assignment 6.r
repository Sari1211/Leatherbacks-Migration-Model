ds <- read.csv("DataSets/questionnaire_responses.csv", sep = ";", header = TRUE)

#Choose of the investigating question: A4 = It is necessary to maintain the wolf in Switzerland for future generations?

#Analyse how the responses to your chosen question vary based on:
# - if the respondent think that having wolf increases tourism in CH (B4)
# - whether the respondent is a livestock owner (D2)
# - if the respondent or somebody he know have ever felt threatened by a wolf (D8)
# - the respondent's sex (E1)
# - the respondent's age (E2)

#Relation between A4 and B4
tab <- table(ds$A4, ds$B4) #le righe rappresentano i valori di A4, le colonne rappresentano i valori di B4, le celle contengono il numero di risposte osservate.
barplot(
  tab,
  beside = FALSE,        #le barre vengono messe una sopra l'altra e non di fianco
  col = rainbow(nrow(tab)),
  xlab = "B4: The wolf increases tourism in CH",
  ylab = "Frequency of answers A4",
  main = "It is necessary to maintain the wolf in Switzerland for future generations? In relation with B4",
  cex.main = 1, #regola la grandezza del titolo
  names.arg = c("Fully applicable", "Applicable", "Neither nor", "Not applicable", "Not applicable at all"),
  las=2, #rende le etichette verticali
  cex.names = 0.5, #regola la grandezza delle etichette dell asse delle x (ces.axis invece per quello delle y)
)
legend("topleft", legend=c("Strongly agree","Agree","Neither nor","Disagree","Strongly disagree"), fill = rainbow(nrow(tab2)))


#Relation between A4 and D2
tab1 <- table(ds$A4, ds$D2) #le righe rappresentano i valori di A4, le colonne rappresentano i valori di D2, le celle contengono il numero di risposte osservate.
barplot(
  tab1,
  beside = FALSE,  
  col = rainbow(nrow(tab1)),
  xlab = "D2: The respondent is a livestock owner",
  ylab = "Frequency of answers A4",
  main = "It is necessary to maintain the wolf in Switzerland for future generations? In relation with D2",
  cex.main = 1, 
  names.arg = c("Yes","No"),
  las=2, 
  cex.names = 1, 
)
legend("topleft", legend=c("Strongly agree","Agree","Neither nor","Disagree","Strongly disagree"), fill = rainbow(nrow(tab2)))


#Relation between A4 and D8
#In questo caso le persone potevano scegliere piu opzioni (quindi nella colonna D8 ci poteva essere scritto 1,2) -> bisogna separare i numeri:
library(tidyr)
ds_expanded <- separate_rows(ds, D8, sep = ",")
tab2 <- table(ds_expanded$A4, ds_expanded$D8) #le righe rappresentano i valori di A4, le colonne rappresentano i valori di D8, le celle contengono il numero di risposte osservate.
barplot(
  tab2,
  beside = FALSE,  
  col = rainbow(nrow(tab2)),
  xlab = "D8: The respondent or somebody he know have ever felt threatened by a wolf",
  ylab = "Frequency of answers A4",
  main = "It is necessary to maintain the wolf in Switzerland for future generations? In relation with D8",
  cex.main = 1,
  names.arg = c("Yes me", "Yes relatives","Yes close friends","No"),
  las=2, 
  cex.names = 0.5, 
)
legend("topleft", legend=c("Strongly agree","Agree","Neither nor","Disagree","Strongly disagree"), fill = rainbow(nrow(tab2)))


#Relation between A4 and E1
tab3 <- table(ds$A4, ds$E1) #le righe rappresentano i valori di A4, le colonne rappresentano i valori di E1, le celle contengono il numero di risposte osservate.
barplot(
  tab3,
  beside = FALSE,  
  col = rainbow(nrow(tab3)),
  xlab = "E1: Sex of the respondent",
  ylab = "Frequency of answers A4",
  main = "It is necessary to maintain the wolf in Switzerland for future generations? In relation with E1",
  cex.main = 1, 
  names.arg = c("Female","Male"),
  las=2, 
  cex.names = 0.8, 
)
legend("topleft", legend=c("Strongly agree","Agree","Neither nor","Disagree","Strongly disagree"), fill = rainbow(nrow(tab2)))


#Relation between A4 and E2
tab4 <- table(ds$A4, ds$E2) #le righe rappresentano i valori di A4, le colonne rappresentano i valori di E2, le celle contengono il numero di risposte osservate.
barplot(
  tab4,
  beside = FALSE,  
  col = rainbow(nrow(tab4)),
  xlab = "E2: Age of the respondent",
  ylab = "Frequency of answers A4",
  main = "It is necessary to maintain the wolf in Switzerland for future generations? In relation with E2",
  cex.main = 1, 
  las=2, 
  cex.names = 0.8, 
)
legend("topleft", legend=c("Strongly agree","Agree","Neither nor","Disagree","Strongly disagree"), fill = rainbow(nrow(tab2)))
