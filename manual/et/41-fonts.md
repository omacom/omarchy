# Fondid

Omarchy kasutab kõige jaoks ühte monospace-fondi: terminali, ülariba ja kõigi teiste jaoks, mis seda küsivad. Karbist võttes on selleks JetBrainsMono Nerd Font, välja arvatud lihtsustatud hiina keeles paigaldatud süsteemi korral, mis algab Maple Mono CN-iga (vt allpool).

![Neovim, mis näitab Ruby koodi JetBrainsMono Nerd Font fondis](images/fonts-jetbrainsmono.webp)

Muuda seda Omarchy menüü jaotises _Appearance > Font_ (`Super + Space`).

Loetelus on ka teisi populaarseid programmeerimisfonte: Cascadia Mono (nimega CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (nimega BitstromWera), Iosevka ja Maple Mono CN. Vali üks, mida sul veel pole, ja Omarchy laadib selle alla enne sellele lülitumist. Need on saadaval nende Nerd Font versioonides, mis lisavad ikooniglüüfid, millele ülariba ja terminal tuginevad.

## Hiina, jaapani ja korea keel

Hiina, jaapani ja korea keel jagavad paljusid märke, kuid joonistavad mõnda neist erinevalt, nii et sama märk näeb ühe lugeja jaoks õige välja ja teise jaoks võõras. Ühe neist keeltest valimine jaotises _Setup > Region > Language_ või selle sisestusmeetodi valimine seab sulle sobivad vormid.

Et neid ise valida, käivita terminalis käsk `omarchy font cjk` ühega järgmistest:

| Argument | Vormid |
| --- | --- |
| `jp` | Jaapani |
| `kr` | Korea |
| `sc` | Lihtsustatud hiina |
| `tc` | Traditsiooniline hiina (Taiwan) |
| `hk` | Traditsiooniline hiina (Hongkong) |
| `default` | Süsteemi valik, milleks on jaapani vormid |

Kaks asja säilitavad oma vormid sõltumata sellest, mida seadistad: tekst, mille veebileht või dokument märgib oma keelega, ja kogu töölaud, kui selle keeleks on üks neist kolmest.

Hiina keelt kuvava terminali jaoks kasuta Maple Mono CN-i. See joonistab Hani märgid ise, igaüks täpselt kahe lahtri laiusena, samas stiilis kui selle ladina tähed ja ikoonid. Lihtsustatud hiina keeles paigaldatud Omarchy alustab sellega ja hilisem keele vahetamine fonti ei muuda.

Maple Mono CN joonistab Hani märgid alati Mandri-Hiina vormides. Nii et kus iganes see on sinu monospace-font, näeb monospace Hani tekst välja selle moodi ning seda ei muuda ei ülalolev vormide seadistus ega lehe enda keelemärgend. Need mõjutavad ainult teisi fonte.
