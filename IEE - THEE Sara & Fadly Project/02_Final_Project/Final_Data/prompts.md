# AI prompts – Sea-Turtle Migration Model

THEE Research Practical 2026 · Fadly Muhammad & Sara Costanzo

This is a selection of the prompts we used, not the full list. Prompts are copied as we wrote them (Italian, Indonesian, German, Englisch). Where the exact wording was not saved, the task is described in brackets.

## Sara: Chatgpt

**Evolutionary rescue – start Model**

- Why do we substract mut_a_to_A from N_a_new and not from N_A_new?

- In the life cycle as defined above, do individuals reproduce first and then mutate, or vice versa?

- Running the test output repeatedly, why do you almost always get mutant individuals in the next generation, even though you start without any mutants?

- What does the function c do?

- What is the difference between pop_vector and pop_new?

- What is the condition that breaks the loop good for? What are its disadvantages?

- What does the function tail do?

- Why does this code block run much more slowly than the others?

- Why is it useful to define the parameters at the beginning (e.g. init_a=100) and use their names rather than the numbers throughout the rest of the code?

- What does the function which do?

- it doesn't work why it says fatal error

- yes it says false

- Error in simulate_one_gen(pop_new[1], pop_new[2], decay_rate, sel_coeff, : could not find function "simulate_one_gen""

- even if I ran all the things before the last one doesn't work it doesn't work why it says fatal error

- primarly migration routes...

- list of variables and parameters

- what are the variables and parameters we need.

- we need the minimum of variables and parameter we need to keep it as simple as possible

- what about the climate rate

**Leatherback migration model**

- Okay we want to do a model about leatherbacks turtle migration...

- How do increasing temperatures and changing food availability affect leatherback turtle population dynamics and migration routes over time, particularly when turtles can no longer reach their usual nesting areas?

- How can changing migration rescue a population?

**Initial idea of the model**

- we want to do a model of leatherbacks migrating and looking at it over changing time and temperatures ou, we would start with an initial population of adults and out variables would be the offspring adding to this population over the years so population changing, but also the migration paths changing (like they usually go back where they hatched to lay eggs but we would look at when they don't get back there and that would be the changing migration path) and the ressources.

- my model Simulating evolutionary rescue in discrete time. In this notebook, we are implementing simulations of evolutionary rescue by a single mutation in discrete time, as discussed and analyzed in the work by Orr & Unckless. The model is as follows: a haploid population starts with a given number of wild-type and mutant individuals. Because of a sudden environmental change, the wild type is unfit and declines in the new environment. The mutant is beneficial and can survive and expand in the new environment, but it starts at a low (or zero) frequency in the total population. In order to rescue the population, it has to outcompete the wild type. If the mutant is not present at time 0, it has to appear through mutation and then spread in the population before extinction occurs.

**Model description and code**

- anhand von dem alles was du über unseren modell weisst brauche ich beschreibungen und erklärungen schritt für schritt

- Hier unser model nochmals und ich brauche die parameter variable liste so wie das was wir da angefangen haben mit code und meaning und ich habe noch eine frage wenn wir ja max_gen haben brauchen wir dann da t_max ?

**No clear path of questions just questions coming up while working**

- so the final ist unser model und das andere ist ein beispiel. kannst du schauen ob das shiny mit dem modell übereinstimmt und wie wir unser final irgendwie spannender machen können ohne es zu verkomplizieren per questo l'esempio del rescue come spunto.

- kannst du das besser formulieren alles zusammen ohne gross meine worte zu verändern

- al codice manca la didascalia in più il totale della populazione non ha senso perchè non capisco se sia un numero assoluto o un mean. i numeri sulle y e sulle x vanno aggiustati non hanno senso. senza cambiare il mio codice correggi un po', migliora o spiegami come aggiustarlo

- metti direttamente immigrati attesi per generazione nella X axis

- questo dove lo metto ?

- cioe adesso cosa fa il mio codice il mean di ogni cosa ?

- prima invece com'era ?

- quindi la popolazione totale che cos'è una media della media ?

- ma non ha così senso no ?

- no intendevo guardando il grafico la gente non capisce non c'e un altro modo ?

- va corretta la shiny app

- ma hai cambiato tutto il mio shiny non è così lungo.

- perchè non va ?

- ridammi il tutto corretto

- ci sono cose inutili ?

- Create image kannst du ein bild von einer gezeichneten schildkröte machen und zwei kreise zum unseren Sea-Turtle Model simpel darzustellen mit pfeilen und so

- aber bei uns gehen nur die einen ins andere habitat und kein vice versa

- so we have a basic model more or less this is the idea but it doesn't sit with me 100 percent well

- but which turtles are migrating ?

- so what do we need to do to fix this

- this isn't working as it should the plot with the migration and adaptation is staying flat.

- what is the function for this line source_new

- Sea turtles have temperature-dependent sex determination (TSD): warm nests produce mostly females, and very warm nests have high embryo mortality. On beaches that are warming fast, the "wild-type" nesting behaviour (laying at the usual time, in open sand) produces too few viable hatchlings and males, so the nesting population declines.

- A heritable trait could rescue the population, earlier nesting in the season or choosing shaded / cooler nest sites. We call carriers of this trait the adapted type A, and the others the wild type a.

- Female sea turtles show strong natal homing: they return to nest on the beach where they hatched. But homing is not perfect — a small fraction strays to other beaches. This straying is migration (gene flow) between nesting populations.

- Question, can gene flow from a cooler beach, where the adapted type already exists, rescue a population on a warming beach? And how does that compare to rescue by new mutation only? and I want to try and fit it in the uploaded file. All the codes that we have, leave them be the same

**Codes, calculations and graphs**

- is this right?

- but I didn't want that generations I only wanted the name on it...

- no migration brings non adapted turtles

- what could I ask my model at the moment as it is

- okay torniamo al plot 2 e 3 perchè dovrei cambiare tutto il codice ?

- no no come mi calcola a ed A ?

- ma perchè la media ? perchè non direttamente ?

- this isn't working as it should the plot with the migration and adaptation is staying flat.

- and here also don't change anything maybe give me a little bit more explanations. here we have to eliminate the carrying

- so what can we say about our outcomes here and what should we ask ourselves ? are the questions we asked going in the right direction ?

- perchè non va ?

- mi aiuti a corregere ?

- ci sono cose inutili ?

- non va ?

**Report and presentation of the model**

- kannst du das besser formulieren alles zusammen ohne gross meine worte zu verändern”

- so the final ist unser model und das andere ist ein beispiel...

**Structure and content of the report**

- Queste sono le sezioni che avevi richiesto esattamente

- Avevi inoltre specificato di utilizzare soltanto i tre articoli scientifici che avevi selezionato per il progetto.

**Image of the Sea-Turtle Model**

- Create image kannst du ein bild von einer gezeichneten schildkröte machen und zwei kreise zum unseren Sea-Turtle Model simpel darzustellen mit pfeilen und so

- Aber bei uns gehen nur die einen ins andere habitat und kein vice versa

- Create image das ist unser Model

- in der einen beach hat es aber nur kleine a

- das gleiche bild aber ohne population im neuen habitat. einfach nichts keine turtles im neuen habitat

**Understanding the model and its purpose**

- so how would it look like and how can we phrase an explanation like better than this Sea turtles have temperature-dependent sex determination (TSD)...

- perfect so these re our variables and our parameters. how would the already existing codes look with our things. explain in detail what every code does.

- explain to me schritt für schritt what this does and what are our results

**Questions about the biological meaning**

- i don't see any sense in our model like I still can't see the usefulness of this whole model I don't even know what questions I can get out of this Model..... it just doesn't make sense because I think that offspring and migration and adaptation should be somehow linked to get an answer but like this they are 3 separate chunks of code and each does something else and it doesn't even make sense to ask if they adapt fast enough or how hatchling success is while warming temperatures get higher... and if population can sustain itself with this increasing temperature

- no migration brings non adapted turtles

- what could I ask my model at the moment as it is

- what would be the best title for our model

**Questions about the model's outcomes and research questions**

- so what can we say about our outcomes here and what should we ask ourselves ?

- explain to me schritt für schritt what this does and what are our results, is my interpretation of the results right ? (screenshot)

- so at the end of the day what are we asking our model ?

- what do we want to know what is our pourpouse ?

- Come collegare il riscaldamento globale alla riproduzione delle tartarughe marine ?

- Come la temperatura influenza il rapporto tra maschi e femmine ?

- Come cambia il successo della schiusa delle uova ?

- Se il cambiamento climatico può influenzare la migrazione verso altre spiagge...

- Come la migrazione da una spiaggia più fredda influenza la popolazione locale ?

- Come distinguere gli individui non adattati (a) da quelli adattati (A) ?

- Come introduco la mutazione da a ad A ?

- Come rappresento il vantaggio selettivo degli individui adattati nel miglior modo possible ?

- Come interpreto il ruolo di decay_rate, sel_coeff, mut_rate e mig_rate ?

- Come introdurre e successivamente eliminare la carrying capacity ?

- Come interpretare i risultati delle simulazioni ?

- Quali domande biologiche posso porre al modello ?

- Come rappresentare i risultati attraverso grafici e probabilità di adattamento o recupero della popolazione ?

**Modifying**

- so we have a basic model more or less this is the idea but it doesn't sit with me 100 percent well

- Can gene flow from a cooler beach, where the adapted type already exists, rescue a population on a warming beach? And how does that compare to rescue by new mutation only? can u help us also formulate better and maybe more exciting

- what is all this its too complicated I want the code chunks of the file on one side and directly near it the same code with the changes I did on our model on the other side. Do you think it works ?

- like what do you mean by refuge ? is there a way to only change the second code and not the whole thing ?

- no I am not understanding so this is our model okay and I want the second chunk code in this file to be merged with that other file I gave you in the beginning to make the model a little bit more exciting so can you explain to me how to do all this ???

- I want one whole code chunk with the names we gave in the first chunk of this file.

- And I want detailed explanations in the code chunks what every thing does.

- okay no I want simulation on trajectory merged but I don't want the whole codes to change

- can you write me this code chunk here I want to see what you would change

- wir müssen auf irgendwelche concrete resultate kommen und im moment siehts für mich boring aus unser final

**Questions on the differences of the Models and its combination**

- what is the difference between this 2 models

- is there a way to merge them ?

- like what do you mean by refuge ? is there a way to only change the second code and not the whole thing ?

- no I am not understanding so this is our model okay and I want the second chunk code in this file to be merged with that other file I gave you in the beginning to make the model a little bit more exciting. I want one whole code chunk with the names we gave in the first chunk of this file. And I want detailed explanations in the code chunks what every thing does.

- okay no I want simulation on trajectory merged but I don't want the whole codes to change

- but why four ?

- but we also want a carrying capacitiy

- like let me ask this what does the other model that ours doesn't do ?

- kannst du nicht ohne alles zu ändern einfach die sachen einfügen die herein müssen die ich geschrieben habe. weil ich verstehe nichts und ich denke die explanations sind zu lang ich kann dann selbst ergänzen.

- this doesn't work togheter. why?

- does this make sense?

- explain to me what every part does and why we need it

**Changes at each Code-Chunk**

- So basically what I want you to do is eliminate the carrying capacity from the second code chunk and put it in the frist code chunk that would be the simulation of one generation. then in the second chunk eliminate the migration cost and see if you can put migration survival and migrations attempts in one thing so that they aren't two things anymore. and I want the X axis to be the migration and the Y something else something more interesting.

- I think you mixed the whole thing to much, I want to do it myself

- so basically what you need to do here is add the carrying capacity. And help me separate the code chunk with the total and frequencies.

- no at the end of this I want two separate code chunks the simulation one generation with K and eliminate the tot and frequencies I already put those in a separate one.


## Fadly: Claude (Anthropic)

**Model and code**

- there are several question in this r notebook model, please answer it also

- [Review and fix our R Markdown notebook: check that it knits, find bugs in the code and labels, and explain each change.]

- [Is there an easier way to compare parameter scenarios than reading them from a CSV file?]

- ini tuh jadi model base tanpa migrasi dan initial populationnya gmn ?

**Report**

- om bisa ga yang part latex dkk ini gausah ada, bikin simple aja kaya gini nih

- [Final review: check that the report, README and presentation use the same numbers and point out what to correct.]

**Understanding the results and the presentation**

- How to explain this model in simple biological terms?

- grafik atau plot ini tuh sebenernya jelasin apa sih

- Om yg ini garis putus putusnya si A kemana ya ?

- can i say the local beach also warmed ?

- so 100 or 200 generation ?

- make me the speaker notes for this slide

- om coba cari quotes from claudia bank in this paper to bridge our presentation


## Sara: Claude

**No clear path of questions just questions coming up while working**

- all deine ratschläge und so lieber so wie du mir am anfang einfach erklärt hattest was jeder chunk macht und halt dazu noch was halt die diagramme für ergebnisse zeigen und was das für uns heisst

- can you explain to me what every chunk of code does ?

- not what you expect how would you present to me each so to speak not so point to point written things

- was fehlt ?

- here (screenshot Fig 3 heatmap)

- (screenshot Fig 4 heatmap, solo immagine)

- which reviewer said it

- what other crowding variants ??

- I mean now that K works on both is there a problem is there something else we should add like a test with other variants or so or like no carrying

- does our model and the presentation align ? (pptx)

- problem again when knitting (screenshot Figure 2 with missing labels)

- es geht doch sicher einfacher ?

- auf den heatmaps fehlt 0.3 auf der X aches wie kann ich das richten ?

- allora ich muss die results von unseren diagrammen unseres modelles erklären können auf englisch ich möchte also die aussagen bei den verschiedenen slides ändern und ich finde einige diagramme die nicht in unserem modell waren sehen zwar cool aus aber passen nicht zu hundert prozent. (pptx_1)

- ich glaube nicht das wir die gleichen folien meinen und ich habe keine ahnung auf was du dich beziehst wenn du von figuren sprichst...

- kurze results die ich zu jeder unseren figuren geben kann auf englisch und ich muss ja erklären können auch was s macht … [long request: explain s, r, K (also on source?), total curve, zoom/X, start population, rescue, code/parameters, why r = warming but only fewer offspring, simple]

- was denkst du ist es besser mit gleich vielen individuen zu starten oder lieber nicht

- denkst du es ist spannend genug ?

- aber irgendwie ist der plot population dynamics contradictory

- nein nein das im model die example simulation dort steht einfach gross A oben und klein a immer so weniger davon braucht es diesen chunk überhaupt ?

- ist es das gleiche was der erste graph in der präsentation macht ? (screenshot)

- kann man das irgenwie in meinem modell implementieren ? brauche ich das ?

- ich möchte aber das es so cool aussieht wie im bild also gleich

- so meinte ich das nicht einfach den chunk ändern I don't know aber denke total und K dürfen bleiben

- ich habe das hinzugefügt mit dem total ohne immigrants und es geht trotzdem hoch

- okay jetzt klappts aber es sieht nicht so schön aus wie hier unser sieht wie rechts aus (screenshots)

- also wird es nie so aussehen wie links ?

- wie mache ich die no immigrants linie glatt und was meinst du mit es wäre ein neues modell ?

- was macht es genau ??

- è sempre uguale non somiglia per niente a questo (screenshot)

- hat die figur 1 überhaupt migration in meiner alten version?

- on the heatmap where there is written simulations shouldn't it be named rescue ?

- bei time until adaptation schneidet es mir den text auf der X achse bei generatio..

- bei time until adaptation steht NA bei mean generation of adaptation das ist nicht gut

- okaygehen wir schritt für schritt durch ich möchte diese zwei auf die folie tun ich möchte meinen text auf englisch übersetzen und stichworte (due screenshot Figure 1)

- kann man es auch simpler erklären auf englisch in einem satz ?

- vielleicht noch die regel die wir überhaupt hatten für rescue brauche ich noch in einem satz

- soo ist das gleiche fürs heatmap und das adaptation model die regel ?

- das auf englisch Typ A erreicht mindestens einmal in den 200 Generationen die Hälfte aller Schildkröten

- okay now that we have everything lets actualize the text don't change my previous text but lets correct it maybe also shorten it a little bit and most important passen wir es an zu den reviews

- was hast du den in meinem text geändert ?

- braucht es author contributions ?

- okay aber das ging mir zu schnell schritt für schritt

- (testo originale dell'Abstract incollato) # Abstract …

- ich weiss nicht wir haben ja vieles geändert in den codes und so vielleicht sollte der abstract hauptsächlich eine ganze summary sein von dem was unser modell macht? oder soll ich meinen text so lassen wie er ist ?

- denkst du wir sollten es kürzen ?

- (testo originale dell'Introduction incollato)

- denkst du auch die introduction sollte kürzer sein im vergleich mit den modellen der anderen.

- (testo originale dell'Introduction incollato di nuovo) okay aber così mi sono persa quindi non lo voglio irriconoscibile

- vielleicht sollten wir die frage nehmen aus der presentation und wir können schon die introduction kürzer machen aber wir sollten die reviews beachten und meine sätze nicht herumkremplen so lange sie sinn machen und natürlich zum modell passen. (pptx)

- nein die genaue frage in der präsentation ist eine Andere

- perchè elimini tutta la nostra idea dal introduction `

- quindi e adatta al modello ed anche ai review ?

- okay ma dici che l'introduction ora ha senso ?

- okay allora miglioriamo ed accorciamo

- okay ma non dicevi che sono distaccati

- dici che ora va benissimo e rispetta tutti i criteri ?

- quindi come faccio io lo voglio nel codice quando faccio il run ma solo nel html no
