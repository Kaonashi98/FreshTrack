# Asset Google Play

## FreshTrack 1.0.2 (15) — 15 dicembre 2026

| Lingua | Screenshot per smartphone | Formato |
| --- | --- | --- |
| Italiano | [8 immagini in ordine di caricamento](Google-Play-1.0.2/Italiano) | PNG RGB, 1080 × 1920 px |
| Inglese | [8 immagini in ordine di caricamento](Google-Play-1.0.2/Inglese) | PNG RGB, 1080 × 1920 px |

Ho acquisito entrambe le serie sull’emulatore Pixel 8 con la build di debug
`1.0.2+15` e il rendering software. Ho escluso le barre di Android senza
ridimensionare l’interfaccia. Le schermate 01–05 mostrano i prodotti di esempio
nel tema scuro e le schermate 06–08 mostrano le impostazioni nel tema chiaro.

Le [note della versione](1.0.2-15.txt) sono disponibili in entrambe le lingue.

## Archivio

Le [catture del 20 ottobre 2026](candidate-2026-10-20/README.md) documentano
la versione `1.0.1+14` a 1080 × 2400 px. Le composizioni in
`screenshots-benefits/` e `screenshots-benefits-en/` e le anteprime
`preview-it.png` e `preview-en.png` appartengono alle versioni precedenti.
La [revisione dell’interfaccia della build 10](../ui_leggibilita_build10_2026-09-08.md)
documenta le prime anteprime del progetto.

## Inventario degli asset preesistenti

Asset locali per la scheda telefono in italiano e inglese:

- `play-store-icon-512.png`: icona 512×512, PNG 32 bit, meno di 1 MB;
- `feature-graphic-1024x500.png`: feature graphic 1024×500, PNG 24 bit;
- `feature-background-source.png`: sfondo sorgente generato per la feature graphic;
- `screenshots-benefits/`: otto composizioni telefono 1080×2400 in italiano;
- `screenshots-benefits-en/`: lo stesso set in inglese;
- `benefit-background-source-v1.png`: sfondo senza testo usato per le
  composizioni degli screenshot.

La feature graphic viene ricostruita in modo deterministico con:

```powershell
python tool/generate_store_assets.py `
  --background docs/play-store/feature-background-source.png `
  --logo assets/images/logo_launcher_foreground.png `
  --icon-source assets/images/logo_launcher.png `
  --output docs/play-store
```

Le composizioni orientate ai benefici si rigenerano in modo deterministico con:

```powershell
python tool/generate_benefit_screenshots.py `
  --background docs/play-store/benefit-background-source-v1.png `
  --output docs/play-store/screenshots-benefits `
  --root . `
  --language it
```

Per l'inglese, eseguire lo stesso comando con `--language en` e
`--output docs/play-store/screenshots-benefits-en`. Le sorgenti di entrambe le
lingue sono indicate nel generatore.

Ordine delle otto immagini: dashboard, inventario, aggiunta rapida, backup,
scelta tra scansione e inserimento manuale, dettaglio prodotto, promemoria,
tema e lingua. Le catture storiche 01, 02, 03 e 05–08 provengono dalla build
`1.0.1+13` sull'emulatore Android nel tema chiaro, con tre prodotti dimostrativi
non medici; la schermata 04 conserva la cattura della build 11, che mostra
ancora le funzioni di creazione, ripristino ed esportazione del backup.
