library(mice)
library(naniar)
library(dplyr)

ds <- read.table("/Users/irenerivera/Documents/R-files/DataSets/diabetes.csv", sep = ",", header = TRUE)
head(ds) #mi fa vedere le prime 6 righe di dati
summary(ds) #restituisce per ogni colonna: minimo, 1°quartile, mediana, media, 3°quartile, massimo


#Sostituire i valori 0 implausibili con NA

# Colonne dove 0 è biologicamente impossibile:
cols_with_zero <- c("Glucose", "BloodPressure", "SkinThickness", "Insulin", "BMI")
# Sostituisci 0 con NA in queste colonne
ds[cols_with_zero] <- lapply(ds[cols_with_zero], function(x) ifelse(x == 0, NA, x)) #alle colonne di cols_with_zero viene applicata una funzione che legge se x è zero oppure no. Se è 0 viene sostituita con NA altrimenti rimane il valore 


#Visualizzare il numero dei valori mancanti per variabile (viene mostrato su un grafico)
gg_miss_var(ds)

#Calcolare le medie per ogni variabile che contiene valori mancanti 
mean_Insulin <- mean(ds$Insulin, na.rm = TRUE)
mean_SkinThickness <- mean(ds$SkinThickness, na.rm = TRUE)
mean_BloodPressure <- mean(ds$BloodPressure, na.rm = TRUE)
mean_BMI <- mean(ds$BMI, na.rm = TRUE)
mean_Glucose <- mean(ds$Glucose, na.rm = TRUE)

#Metodo 1: Eliminazione delle righe con NA
ds_deletion <- na.omit(ds) #è una funzione fatta apposta solo per NA
#Calcolare quante righe sono state tolte 
row_lost <- nrow(ds)-nrow(ds_deletion)
#Calcolare che percentuale sul totale rappresenta
perc_lost <- (row_lost/nrow(ds))*100

#Metodo 2: Rimpiazzo di NA delle rispettive colonne (imputazione) con le rispettive medie calcolate 
ds_imputationMean <- ds #creo una copia del dataframe originale 

ds_imputationMean$Insulin[is.na(ds_imputationMean$Insulin)] <- mean_Insulin # is.na() controlla quali valori della colonna sono NA e li sostituisce con mean_Insulin
ds_imputationMean$SkinThickness[is.na(ds_imputationMean$SkinThickness)] <- mean_SkinThickness 
ds_imputationMean$BloodPressure[is.na(ds_imputationMean$BloodPressure)] <- mean_BloodPressure 
ds_imputationMean$BMI[is.na(ds_imputationMean$BMI)] <- mean_BMI 
ds_imputationMean$Glucose[is.na(ds_imputationMean$Glucose)] <- mean_Glucose 
# Controllare che non ci siano più NA
anyNA(ds_imputationMean) #restituisce TRUE se ce almeno ancora un NA, altrimenti FALSE

#Metodo 3: Imputazione tramite pacchetto MICE -> sostituisce i valori mancanti con valori plausibili, rispettando le relazioni tra le variabili, usando modelli statistici
set.seed(3) #serve per rendere i risultati riproducibili, evitando che i valori cambino se rieseguo il codice. Il numero che si inserisce deve essere un numero intero a caso.
imputazione <- mice(ds, method = "pmm", m = 5) #m=5 significa che mice deve creare 5 dataset, che verranno automaticamente confrontati o combinati per avere stime più stabili. Questo perché ogni dataset sarà leggermente diverso visto che i valori mancanti vengono stimati più volte tenendo conto dell incertezza del modello 
#Estrarre il primo dataset completo
ds_imputationMice <- complete (imputazione, 1) #la funzione complete estrae il primo (1) dataset completo da "imputazione" e lo salva come variabile "imputationMice"
#Controllare che non ci siano più NA
anyNA(ds_imputationMice)

#Comparazione delle medie delle colonne con valori mancanti tra i 3 diversi metodi
compare_means <- data.frame(
  Variable = cols_with_zero,
  Original = sapply(ds[cols_with_zero], mean, na.rm = TRUE),
  Deletion = sapply(ds_deletion[cols_with_zero], mean, na.rm = TRUE),
  ImputationMean = sapply(ds_imputationMean[cols_with_zero], mean, na.rm = TRUE),
  ImputationMice = sapply(ds_imputationMice[cols_with_zero], mean, na.rm = TRUE)
) #Sapply in questo caso applica la funzione mean ai diversi dataframes, ma solo alle colonne dove ci sono valori mancanti (alle quali abbiamo calcolato poi la media)
# N.B Sapply() differische da Lapply() perche restituisce un vettore o una matrice, mentre lapply restituisce una lista

# How do the means from the different methods compare to the original means?
  # The means of the imputationMean (method 2) are perfectly the same values compared to the original. Instead the means of the other two methods have small differences compared with the original.
# Why does the mean from method 2 exactly match the original mean?
  #Because the NA are substituted with the mean of the other values, so the global mean doesent change 
# Why does the mean from method 1 not match the original mean?
  # Because in method 1 the rows with NA have been eliminated, so the total number of elements for the final mean becomes different 

#Visualizzazione dell impatto dell imputazione tramite jitter plot
#Aggiungere la colonna method
ds$method <- "None"
ds_deletion$method  <- "Deletion"
ds_imputationMean$method <- "Mean"
ds_imputationMice$method <- "MICE"
#Combinare i 4 dataframes in uno grande 
ds_combinated <- bind_rows (
  select(ds, all_of(cols_with_zero), method),
  select(ds_deletion, all_of(cols_with_zero), method),
  select(ds_imputationMean, all_of(cols_with_zero), method),
  select(ds_imputationMice, all_of(cols_with_zero), method))
#Convertire la colonna "method" into a factor 
ds_combinated$method <- factor ((ds_combinated$method), levels = c("None", "Deletion", "Mean", "MICE"))
#Plottare solo la colonna insulina 
stripchart(ds_combinated$Insulin~ds_combinated$method, vertical=TRUE, method="jitter",
           main="Variable: Insulin, with 3 imputation's methods",
           col= c("black","red","green","blue"),
           ylab="Values of Insulin", xlab="Method of imputation")
#Aggiungere una linea orizzontale con la media originale
abline(h=mean_Insulin)

# Why the Mean imputation method results in a plot that looks so much more dense?
  # Because all the NA values has been substituted with the same mean, so there are more points with the same values -> more dense 