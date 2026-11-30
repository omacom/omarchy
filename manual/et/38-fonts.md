# Fondid

Omarchy kasutab vaikimisi nii terminali- kui ka süsteemifondina JetBrainsMono Nerd Fonti, välja arvatud Mandri-Hiina installi puhul (`cn` piirkond), mis algab Maple Mono CN-iga (vt allpool).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Seda saad muuta Omarchy menüü (`Super + Space`) kaudu menüüs _Välimus > Font_. See määrab monospace-fondi kõikjal: terminalis, ribal ja kõiges muus, mis seda küsib.

Teisi populaarseid programmeerimisfonte saad installida Omarchy menüüs _Installi > Stiil > Font_ kaudu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN on kõik ühe klõpsu kaugusel, oma Nerd Fonti versioonides, nii et glüüfid ribal ja terminalis töötavad edasi. Ühe installimine lülitab ka kogu süsteemi sellele üle ja sa saad igal ajal _Välimus > Font_ all tagasi lülituda.

## Hiina, jaapani ja korea keel

Hiina, jaapani ja korea keel jagavad paljusid märke, kuid joonistavad mõnda neist erinevalt, nii et sama märk näeb ühe lugeja jaoks õige välja ja teise jaoks võõras. Ühe neist keeltest valimine _Seadistus > Piirkond > Keel_ all või selle sisestusmeetodi valimine määrab sobivad vormid. Nende ise valimiseks käivita terminalis `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) või `hk` (Hongkong); `omarchy font cjk default` läheb tagasi süsteemi valiku juurde, milleks on jaapani vormid. Tekst, mille veebileht või dokument märgib oma keelega, ja kogu töölaud, kuni see on ühes neist keeltest, säilitab selle keele vormid.

Terminali jaoks, mis näitab hiina keelt, joonistab Maple Mono CN Hani märgid ise, igaüks täpselt kahe lahtri laiune, samas stiilis nagu selle ladina tähed ja ikoonid. Mandri-Hiina install algab sellega. Kuna see joonistab Hani ise, Mandri-Hiina vormides, jõuab ülaltoodud vormide seadistus ja keel, millega leht või dokument oma teksti sildistab, ainult varufontideni: kõikjal, kus Maple Mono on monospace-font, joonistatakse monospace-tekstis Han tema viisil.
