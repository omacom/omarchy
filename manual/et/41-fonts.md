# Fondid

Omarchy kasutab kõige jaoks ühte monospace-fonti: terminali, ülemise riba ja kõige muu jaoks, mis seda küsib. Vaikimisi on selleks JetBrainsMono Nerd Font, välja arvatud lihtsustatud hiina keeles paigaldamise korral, mis algab Maple Mono CN-iga (vt allpool).

![Neovim kuvab Ruby koodi fondis JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Muuda seda Omarchy menüüs jaotuses _Appearance > Font_ (`Super + Space`).

Paigalda teisi populaarseid programmeerimisfonte jaotuse _Appearance > Font > Install_ kaudu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN on kõik ühe klõpsu kaugusel. Need tulevad oma Nerd Font versioonides, mis lisavad ikoonide glüüfid, millele ülemine riba ja terminal tuginevad. Ühe paigaldamine lülitab ka kogu süsteemi sellele üle ja sa saad igal ajal tagasi lülituda jaotuses _Appearance > Font_.

## Hiina, jaapani ja korea keel

Hiina, jaapani ja korea keelel on palju ühiseid märke, kuid mõnda neist joonistatakse erinevalt, nii et sama märk tundub ühele lugejale õige ja teisele võõras. Ühe neist keeltest valimine jaotuses _Setup > Region > Language_ või selle sisestusmeetodi valimine määrab sinu jaoks sobivad vormid.

Nende ise valimiseks käivita terminalis `omarchy font cjk` ühega neist:

| Argument | Vormid |
| --- | --- |
| `jp` | Jaapani |
| `kr` | Korea |
| `sc` | Lihtsustatud hiina keel |
| `tc` | Traditsiooniline hiina keel (Taiwan) |
| `hk` | Traditsiooniline hiina keel (Hongkong) |
| `default` | Süsteemi valik, milleks on jaapani vormid |

Kaks asja säilitavad oma vormid sõltumata sellest, mida sa määrad: tekst, mille veebileht või dokument märgib oma keelega, ja kogu töölaud, kuni selle keeleks on üks neist kolmest.

Hiina keelt kuvava terminali jaoks kasuta Maple Mono CN-i. See joonistab Hani märgid ise, igaüks täpselt kahe lahtri laiune, samas stiilis nagu selle ladina tähed ja ikoonid. Lihtsustatud hiina keeles paigaldatud Omarchy alustab sellega ja keele hilisem vahetamine fonti ei muuda.

Maple Mono CN joonistab Hani märgid alati Mandri-Hiina vormides. Nii et kus iganes see on sinu monospace-font, näeb monospace-Hani tekst välja selle moodi ja seda ei muuda ei ülaltoodud vormide seade ega lehe enda keelemärgend. Need ulatuvad ainult teiste fontideni.
