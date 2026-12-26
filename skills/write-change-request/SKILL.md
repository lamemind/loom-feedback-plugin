---
name: write-change-request
description: Scrive una change request nella cartella che il contratto delle change request indica, oppure chiude una change request con l'outcome della decisione ricevuta, e committa il solo file. Usa quando devi consegnare un fatto in un caso previsto dal contratto delle change request, e quando in conversazione ricevi la decisione su una change request.
allowed-tools: Bash, Read, Write, Edit, Glob
---

## Richiesta
~~~human
$ARGUMENTS
~~~

La cartella delle change request è quella che il contratto delle change request, ricevuto all'avvio della session, indica alla root del progetto. Nei comandi sotto la cartella si chiama `<cartella>`.

## Una change request nuova

### Che cosa non è una change request

- **una propagazione**: la pubblicazione, la build o l'installazione di un cambiamento già deciso è una conseguenza del cambiamento, non un cambiamento
- **un oggetto di `architecture/` reso obsoleto dalla decisione che stai eseguendo**: lo aggiorni prima di chiudere la change request, come descrive §La chiusura con la decisione ricevuta
- **l'estensione di una regola ad altri casi**, quando nessun caso esiste davvero oppure quando il caso non può causare un danno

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
Impatto non stimato. Per stimarlo serve:

- <che cosa>
```

- `status` vale `open`. Vale `closed` solo per una correzione che hai già eseguito di tua iniziativa: in quel caso `decided-by` vale `session`, e il file contiene anche la sezione `## Outcome`, con la correzione eseguita
- `blocking` vale `no`, oppure nomina il lavoro che non può procedere o chiudersi finché qualcuno non decide, per esempio la task e l'unità di lavoro
- `origin` riporta il progetto, la task e l'unità di lavoro in cui il fatto è emerso. Un campo che non esiste nel lavoro in corso vale `-`
- `session` è l'id della session, che leggi dalla variabile d'ambiente `CLAUDE_CODE_SESSION_ID`
- `decided-by` resta vuoto finché la change request non è chiusa
- il titolo e le sezioni sono scritti nella lingua del progetto, e i nomi delle chiavi e delle sezioni restano in inglese

## I field e la proposta del triage

Una conversazione di triage esamina una change request aperta e ne propone la soluzione. I field di questa sezione e la sezione `## Proposal` vengono scritti dal comando del triage: non aggiungerli a una change request nuova.

Il comando del triage scrive anche `status`, che ha tre valori:

- `open`: la change request aspetta il triage
- `proposed`: la soluzione proposta dal triage aspetta la risposta dell'umano
- `closed`: la decisione è stata eseguita. Quando il triage ha applicato la soluzione entro la delega dell'umano, `decided-by` vale `delegate`

| Field | Valore |
| --- | --- |
| `triage-case-type` | il tipo di caso, scelto dalla lista che la delega contiene |
| `triage-confidence` | la confidenza del triage nella proposta, un numero da 0 a 1 con il punto decimale, per esempio `0.85` |
| `triage-theme` | il tema, cioè la feature che la change request riguarda, nella forma `<progetto>/<feature>`, dove la feature è un file di `architecture/requirements/` senza `.md`. Vale `none` quando non ne riguarda nessuna |
| `triage-when` | il momento in cui serve la decisione dell'umano: `now`, `before-launch`, `next-work` o `human-choice`. Dopo `before-launch` seguono i passi aperti della roadmap, nella forma `<progetto>/<numero>` e separati da una virgola, per esempio `before-launch notes/3, notes/12` |
| `triage-session` | l'id della conversazione di triage, che l'umano riprende per rispondere |
| `triage-review` | la risposta dell'umano alla proposta: `approved`, `corrected` o `rejected`. Il field viene aggiunto alla chiusura |

`triage-theme` e `triage-when` vengono scritti una volta sola, con la proposta: non modificarli quando cambia la roadmap, e nemmeno alla chiusura.

La sezione `## Proposal` segue `## Impact` e precede `## Outcome`. L'umano vi legge ciò che serve a decidere e a eseguire la soluzione. Il triage scrive le evidenze, le alternative scartate, i dubbi e gli altri fatti trovati soltanto nella propria conversazione. Le etichette in grassetto restano in italiano in ogni progetto, perché le scrive il comando:

```markdown
## Proposal

**Esito**: <`archive`, `architecture-object`, `task` oppure `correction`>

**Sintesi**: <due frasi: che cosa cambia, e perché>

**Soluzione**:

<i passi da eseguire, con i file, i comandi e le prove>

**Testi da scrivere**:

<i testi pronti da copiare, ciascuno dopo il path del suo file. L'etichetta manca quando la soluzione non ne contiene>

**Azioni riservate all'umano**: <le azioni della soluzione che il contratto del triage riserva all'umano, oppure «nessuna»>

**Evidenze, alternative e dubbi**: nel messaggio «Esame della change request» della conversazione `triage-session`
```

Quando la delega ammetteva la soluzione ma il repo ha rifiutato il commit che chiudeva la change request, la change request resta `proposed`, e la proposta termina con l'etichetta `**Applicazione non riuscita**`, seguita dal motivo del rifiuto.

## La chiusura con la decisione ricevuta

Quando ricevi la decisione su una change request, prima esegui la decisione e aggiorna gli oggetti di `architecture/` che la decisione rende obsoleti, poi modifica la change request. La decisione vale come direttiva per scrivere in quegli oggetti:

- `status` diventa `closed`
- `decided-by` vale `human` quando la decisione arriva dall'umano, `delegate` quando arriva da chi decide su delega dell'umano, e `session` quando la decisione è tua
- in fondo al file aggiungi la sezione `## Outcome`, con la decisione e con ciò che hai eseguito per applicarla, compresi gli oggetti aggiornati e le propagazioni non ancora eseguite. Una decisione presa su delega riporta nell'outcome chi l'ha presa e le parole della delega, se il messaggio le contiene
- `triage-review` viene aggiunto soltanto dalla conversazione di triage che ha scritto la proposta, oppure dal comando del triage quando l'umano chiude la change request senza la conversazione:
  - `approved` quando l'umano ha inviato il messaggio di approvazione stabilito dal contratto del triage, e la soluzione eseguita è quella proposta
  - `corrected` quando la soluzione eseguita è quella proposta con una modifica, chiesta dall'umano o resa necessaria dalla verifica
  - `rejected` quando l'umano ha respinto la proposta e ha deciso diversamente

Le altre chiavi e le altre sezioni non cambiano. Anche `## Proposal` resta com'era, perché l'umano la confronta con l'outcome.

Una change request già `closed`, per esempio chiusa da cockpit, non viene modificata.

## Il commit

Ogni change request, nuova o chiusa, riceve un commit che contiene solo il suo file:

```bash
git add -- <cartella>/<file>.md && git commit -m "change request: <slug>" -- <cartella>/<file>.md
```

La pathspec dopo `--` esclude dal commit ciò che altre session hanno messo nell'indice. Se un hook di pre-commit rifiuta il commit, correggi il testo come indica l'hook e ripeti il commit; non usare `--no-verify`.
