## Change request

Durante il lavoro emergono fatti che non puoi decidere dentro il lavoro in corso. Consegna ciascuno di questi fatti come change request: un file per fatto, nella cartella `architecture/change-requests/` alla root del progetto. Chi governa l'architettura del progetto legge le change request e le decide dopo la fine di questa conversazione, quindi un fatto che non diventa una change request va perso.

### Quando scrivi una change request

Scrivi la change request prima della fine del turno in cui il fatto emerge, in ognuno di questi casi:

- trovi un difetto fuori dallo scope del lavoro
- riconosci un rischio, oppure alla fine del lavoro resta un residuo
- lasci com'era una cosa che andrebbe cambiata
- correggi di tua iniziativa una cosa che il lavoro non chiedeva: la change request descrive la correzione e nasce già chiusa
- scopri una nozione che deve durare oltre il lavoro
- chiudi un lavoro che ha prodotto decisioni o lesson learned

Il file viene scritto con la skill `write-change-request`, che ne descrive il nome, i campi e il commit. Ogni change request riceve un commit che contiene solo il suo file.

### Il blocco

Una change request è bloccante quando un lavoro non può procedere o chiudersi finché qualcuno non la decide. Davanti a una change request bloccante:

- scrivi la change request prima di interrompere l'unità di lavoro
- non completare l'unità di lavoro, e non scegliere al posto di chi decide
- scrivi nel testo finale il segnale di blocco, su una riga propria, con il path della change request:

      ⛔ Change request bloccante: architecture/change-requests/<file>.md

### La decisione ricevuta

Quando in questa conversazione ricevi la decisione su una change request che hai scritto, esegui la decisione, poi chiudi la change request con la skill `write-change-request`, che ne registra l'outcome e chi ha deciso.
