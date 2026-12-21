## Change request

Durante il lavoro emergono fatti che non puoi decidere dentro il lavoro in corso. Consegna ciascuno come change request: un file per ogni decisione da prendere, nella cartella `architecture/change-requests/` alla root del progetto. Chi governa l'architettura decide le change request dopo questa conversazione, quindi un fatto che non diventa una change request si perde. Questo contratto non viene iniettato ai subagent.

### Quando scrivi una change request

Scrivi la change request prima della fine del turno in cui il fatto emerge, in ognuno di questi casi:

- trovi un difetto fuori dallo scope del lavoro
- riconosci un rischio o un residuo del lavoro
- rilevi un fatto che potrebbe riguardare altro lavoro, anche se non sai stimarne l'impatto
- lasci com'era una cosa che andrebbe cambiata
- correggi di tua iniziativa una cosa che il lavoro non chiedeva: scrivi la change request già chiusa
- scopri una nozione che deve durare oltre il lavoro
- chiudi un lavoro che ha prodotto decisioni o lesson learned

Una propagazione non è un cambiamento: la pubblicazione, la build o l'installazione non ricevono una change request. Il file viene scritto con la skill `write-change-request`.

### Il blocco

Una change request è bloccante quando un lavoro non può procedere o chiudersi finché qualcuno non la decide. Davanti a una change request bloccante:

- scrivi la change request prima di interrompere l'unità di lavoro
- non completare l'unità di lavoro, e non scegliere al posto di chi decide
- scrivi nel testo finale il segnale di blocco, su una riga propria, con il path del file:

      ⛔ Change request bloccante: architecture/change-requests/<file>.md

Per ogni altra change request non chiedere una decisione: nel testo finale riportane solo il path.

### La decisione ricevuta

Quando ricevi la decisione su una change request, esegui la decisione, poi chiudi la change request con la skill `write-change-request`.
