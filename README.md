# loom-feedback

> Stato e requisiti rinviati: cappello privato loom-works · `architecture/requirements/loom-feedback.md` — un limite del plugin si registra lì.

Il plugin feedback della famiglia loom. Con il plugin, la session che lavora in un progetto consegna come change request ciò che non può decidere dentro il lavoro in corso: un difetto fuori scope, un rischio, un residuo, un fatto di impatto non stimato che potrebbe riguardare altro lavoro, una cosa lasciata com'era, una correzione eseguita di propria iniziativa, una nozione che deve durare oltre il lavoro, le decisioni e le lesson learned di un lavoro chiuso. Quando il lavoro non può procedere, la session emette il segnale di blocco.

## Installazione

```
/plugin marketplace add lamemind/claude-marketplace
/plugin install loom-feedback@lamemind
```

## Che cosa contiene

- **il contratto**, `contract.md`, che l'hook `hooks/inject-contract.sh` stampa all'avvio di ogni session di un progetto con `architecture/INDEX.md`: che cos'è una change request, in quali casi la session la scrive, quando la change request è bloccante e come si emette il segnale di blocco
- **la skill `write-change-request`**, che scrive una change request, la chiude con l'outcome della decisione ricevuta e la committa da sola

## La sede

Il plugin è attivo solo in un progetto che contiene `architecture/INDEX.md` alla root: in un progetto senza quel file l'hook non stampa niente, e la session non riceve il contratto. Le change request vengono scritte sempre in `architecture/change-requests/`, e la sede non è configurabile.

## Il formato

La forma del file è descritta in `skills/write-change-request/SKILL.md`, che è la fonte del formato. In breve, una change request è un file `<AAAA-MM-GG>-<slug>.md` della sede, con questo front matter:

| Chiave | Valore |
| --- | --- |
| `status` | `open`, `proposed` quando la soluzione del triage aspetta la risposta dell'umano, oppure `closed` dopo la decisione |
| `blocking` | `no`, oppure il lavoro che non può procedere |
| `origin` | il progetto, la task e l'unità di lavoro in cui il fatto è emerso |
| `session` | l'id della session che ha scritto la change request |
| `decided-by` | vuoto finché la change request non è chiusa, poi `human`, `delegate` o `session` |

Il corpo contiene le sezioni `## Description`, `## Reason` e `## Impact`, e alla chiusura la sezione `## Outcome`. Una change request esaminata dal triage riporta anche sei field, da `triage-case-type` a `triage-review`, fra cui il tema e il momento in cui serve la decisione, e la sezione `## Proposal` con la soluzione proposta. Chi legge le change request, come cockpit, legge questo formato per significato, senza importare codice del plugin.

## Il segnale di blocco

Davanti a una change request bloccante la session non completa l'unità di lavoro, e scrive nel testo finale una riga propria:

```
⛔ Change request bloccante: architecture/change-requests/<file>.md
```

Chi ha lanciato la session legge il segnale e la change request come legge qualunque altro file.
