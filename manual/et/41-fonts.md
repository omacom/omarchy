# Fondid

Omarchy kasutab kõige jaoks üht püsilaiusega fonti: terminali, ülariba ja kõige muu jaoks, mis üht sellist küsib. Karbist võttes on see JetBrainsMono Nerd Font, välja arvatud lihtsustatud hiina keeles tehtud paigalduses, mis algab fondiga Maple Mono CN (vt allpool).

![Neovim kuvab Ruby koodi fondiga JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Seda saad muuta Omarchy menüüs kohas _Välimus > Font_ (`Super + Space`).

Teisi populaarseid programmeerimisfonte saad paigaldada kohast _Paigalda > Stiil > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN on kõik ühe klõpsu kaugusel. Need tulevad oma Nerd Font versioonidena, mis lisavad ikooniglüüfid, millele ülariba ja terminal toetuvad. Ühe paigaldamine lülitab ka kogu süsteemi sellele üle ja sa saad igal ajal tagasi lülituda kohas _Välimus > Font_.

## Hiina, jaapani ja korea keel

Hiina, jaapani ja korea keel jagavad paljusid märke, kuid joonistavad mõnda neist erinevalt, nii et sama märk näeb ühe lugeja jaoks õige ja teise jaoks võõras välja. Ühe neist keeltest valimine kohas _Seadistus > Piirkond > Keel_ või selle sisestusmeetodi valimine määrab sulle sobivad vormid.

Nende ise valimiseks käivita terminalis `omarchy font cjk` ühega neist:

| Argument | Vormid |
| --- | --- |
| `jp` | Jaapani |
| `kr` | Korea |
| `sc` | Lihtsustatud hiina keel |
| `tc` | Traditsiooniline hiina keel (Taiwan) |
| `hk` | Traditsiooniline hiina keel (Hong Kong) |
| `default` | Süsteemi valik, milleks on jaapani vormid |

Kaks asja säilitavad oma vormid olenemata sellest, mida sa määrad: tekst, mille veebileht või dokument märgib omaenda keelega, ja kogu töölaud, kui selle keel on üks neist kolmest.

Hiina keele kuvamiseks terminalis kasuta Maple Mono CN-i. See joonistab Hani märgid ise, igaüks täpselt kahe lahtri laiune, samas stiilis kui selle ladina tähed ja ikoonid. Lihtsustatud hiina keeles paigaldatud Omarchy algab sellega ja keele hilisem vahetamine fonti ei muuda.

Maple Mono CN joonistab Hani märgid alati Mandri-Hiina vormides. Nii et kus iganes see on sinu püsilaiusega font, näeb püsilaiusega Hani tekst välja selle moodi ning seda ei muuda ei ülalolev vormide seade ega lehe enda keelemärgend. Need kehtivad ainult teiste fontide kohta.
