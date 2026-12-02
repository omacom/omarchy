# Fondid

Omarchy kasutab vaikimisi nii terminali- kui ka süsteemifondina JetBrainsMono Nerd Fonti, välja arvatud lihtsustatud hiina keeles tehtud installi puhul, mis algab Maple Mono CN-iga (vt allpool).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Saad seda muuta Omarchy menüüs (`Super + Space`) valiku _Appearance > Font_ kaudu. See määrab monospace-fondi kõikjal: terminalis, ribal ja kõikjal mujal, kus seda küsitakse.

Teisi populaarseid programmeerimisfonte saad installida Omarchy menüüst valiku _Install > Style > Font_ kaudu: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN on kõik ühe klõpsu kaugusel, nende Nerd Font versioonides, nii et ribal ja terminalis olevad glüüfid töötavad edasi. Ühe installimine lülitab ka kogu süsteemi sellele üle ja saad igal ajal valiku _Appearance > Font_ kaudu tagasi lülituda.

## Hiina, jaapani ja korea keel

Hiina, jaapani ja korea keelel on palju ühiseid märke, kuid mõnda neist joonistatakse erinevalt, nii et sama märk tundub ühele lugejale õige ja teisele võõras. Ühe neist keeltest valimine valiku _Setup > Region > Language_ kaudu või selle sisestusmeetodi valimine määrab sobivad vormid. Nende ise valimiseks käivita terminalis `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) või `hk` (Hongkong); `omarchy font cjk default` läheb tagasi süsteemi valiku juurde, milleks on jaapani vormid. Tekst, millele veebileht või dokument märgib oma keele, ja kogu töölaud ajal, mil see on ühes neist keeltest, säilitab selle keele vormid.

Hiina keelt kuvava terminali puhul joonistab Maple Mono CN Han-märgid ise, igaüks täpselt kahe lahtri laiune, samas stiilis kui selle ladina tähed ja ikoonid. Lihtsustatud hiina keeles installitud Omarchy algab sellega; keele hilisem vahetamine fonti ei muuda. Kuna see joonistab Han-märgid ise, Mandri-Hiina vormides, jõuab ülaltoodud vormide säte ning keel, millega leht või dokument oma teksti tähistab, ainult varufontideni: kõikjal, kus Maple Mono on monospace-font, joonistatakse monospace-tekstis Han selle viisil.
