---
name: write-change-request
description: Scrive una change request nella cartella che il contratto delle change request indica, oppure chiude una change request con l'outcome della decisione ricevuta, e committa il solo file. Usa quando il contratto delle change request chiede di consegnare un fatto, e quando in conversazione arriva la decisione su una change request che hai scritto.
allowed-tools: Bash, Read, Write, Edit, Glob
---

## Richiesta
~~~human
$ARGUMENTS
~~~

La cartella delle change request è quella che il contratto delle change request, ricevuto all'avvio della session, indica alla root del progetto. Nei comandi sotto la cartella si chiama `<cartella>`.

## Una change request nuova

### Una sola decisione per file

In ogni change request poni una sola question. Quando chi decide può rispondere a una question e lasciare aperta l'altra, scrivi due change request: in ciascuna valuta `blocking` per la sola question che contiene, e riporta in `## Description` il path dell'altra.

### Il nome del file

Il file si chiama `<cartella>/<AAAA-MM-GG>-<slug>.md`, con la data di oggi e uno slug breve in inglese, in minuscolo, con le parole separate da trattini. Lo slug identifica la change request anche senza la data, quindi non deve comparire in nessun altro file della cartella:

```bash
ls <cartella>/*-<slug>.md 2>/dev/null
```

Se il comando stampa un file, scegli un altro slug. La cartella viene creata con il primo file.

### Il contenuto

```markdown
---
status: open
blocking: no
origin: <progetto> · <task> · <unità di lavoro>
session: <id della session>
decided-by:
---

# <la change request, in una frase>

## Description

<il fatto, con i path, i comandi e i dati che servono a chi decide senza aver letto questa conversazione>

## Reason

<perché il fatto non può essere deciso dentro il lavoro in corso>

## Impact

<che cosa succede se nessuno decide, e che cosa cambia con ciascuna scelta possibile>
```

Quando non sai stimare l'impatto, non inventarlo: la sezione `## Impact` comincia con questa formula, che resta in italiano in ogni progetto:

```markdown
Impatto non stimato. Per stimarlo serve: <che cosa>
```

- `status` vale `open`. Vale `closed` solo per una correzione che hai già eseguito di tua iniziativa: in quel caso `decided-by` vale `session`, e il file contiene anche la sezione `## Outcome`, con la correzione eseguita
- `blocking` vale `no`, oppure nomina il lavoro che non può procedere o chiudersi finché qualcuno non decide, per esempio la task e l'unità di lavoro
- `origin` riporta il progetto, la task e l'unità di lavoro in cui il fatto è emerso. Un campo che non esiste nel lavoro in corso vale `-`
- `session` è l'id della session, che leggi dalla variabile d'ambiente `CLAUDE_CODE_SESSION_ID`
- `decided-by` resta vuoto finché la change request è aperta
- il titolo e le sezioni sono scritti nella lingua del progetto, e i nomi delle chiavi e delle sezioni restano in inglese

## La chiusura con la decisione ricevuta

Quando ricevi la decisione su una change request che hai scritto, prima esegui la decisione, poi modifica la change request:

- `status` diventa `closed`
- `decided-by` vale `human` quando la decisione arriva dall'umano, `delegate` quando arriva da chi decide su delega dell'umano, e `session` quando la decisione è tua
- in fondo al file aggiungi la sezione `## Outcome`, con la decisione e con ciò che hai eseguito per applicarla. Una decisione presa su delega riporta nell'outcome chi l'ha presa e le parole della delega, se il messaggio le contiene

Le altre chiavi e le altre sezioni non cambiano.

## Il commit

Ogni change request, nuova o chiusa, riceve un commit che contiene solo il suo file:

```bash
git add -- <cartella>/<file>.md && git commit -m "change request: <slug>" -- <cartella>/<file>.md
```

La pathspec dopo `--` esclude dal commit ciò che altre session hanno messo nell'indice. Se un hook di pre-commit rifiuta il commit, correggi il testo come indica l'hook e ripeti il commit; non usare `--no-verify`.
