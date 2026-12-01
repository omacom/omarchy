# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _Päris Töö_ tegemiseks _Päris Maailmas_. Kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Nii et siin on, mida me teeme:

1. *Kogu ketta krüpteerimine on alati sisse lülitatud*: See on kõige olulisem samm sinu andmete füüsiliseks kaitsmiseks. Kui sinu arvuti läheb kaduma või varastatakse, on andmed täielikult krüpteeritud standardse LUKS-i (Linux Unified Key Setup) abil.
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, välja arvatud mõned erandid: port 53317 [LocalSend](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Docker bridge'i aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis laseb printeritel ja muudel sinu võrgus olevatel seadmetel üksteist leida ning teatab seal ka sinu arvuti nime. Lisaks neile säilitab tulemüür UFW standardsed load pingi, ruuterilt aadressi saamise (DHCP) ja UPnP avastamise jaoks. Isegi ssh on väljas, kuni lülitad selle sisse valiku _Seadistus > Turvalisus > SSHD_ kaudu, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirusepiiranguga jõurünnete vastu). Me isegi lukustame Docker juurdepääsu [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistuse abil, et sinu konteinerid kogemata maailmale paljastuks ei saaks.
3. *Arch'il on alati uusimad värskendused*: Arch, alusdistro, millele Omarchy on ehitatud, on rolling distribution. See tähendab, et iga turvanõrkus, mis avastatakse ja mis tahes paketis parandatakse, on kiiresti installimiseks saadaval käsuga `omarchy-update`. Nii kasutad alati kõige uuemaid ja turvalisemaid versioone kõigest.
4. *Omarchy hooldab oma pakette ja peeglit*: Omarchy toetub vaikimisi ainult Arch'i enda core/extra/multilib hoidlate pakettidele (ARM-masinate puhul Arch Linux ARM-i omadele) ja oma Omarchy Package Repository'le. Tarkvara saad installida otse AUR-ist, kuid põhinstall seda ei tee — ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, võtavad AUR-ist.
5. *Cloudflare kaitseb meid DDoS-i eest*: Omarchy levitamise infrastruktuur — ISO-d, Omarchy paketid, Arch'i peegel — on kaitstud Cloudflare'i tugeva DDoS-kilbi taga ja majutatud nende CDN-is. See tagab suurepärase kättesaadavuse.

## Paroolide muutmine

Krüpteeritud installil on sul kaks parooli: üks, mis avab käivitamisel ketta, ja teine, millega sisse logid ja `sudo` kasutad. Seadistus teeb need samaks. Omarchy menüüs _Uuendamine > Parool_ muudab mõlemat korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut parooli, muudab ketta parooli ja seab seejärel sinu sisselogimisparooli sellega vastavusse. Ilma kettakrüpteerimiseta muudab see ainult sinu sisselogimisparooli. Kui muutmine katkeb, käivita _Uuendamine > Parool_ uuesti: see küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks. Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Eemalda > Tehase lähtestamine_, kirjuta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteerimisparool ja taaskäivita. See pühib iga kasutajakonto ja kõik, mis asub kaustas `/home`, viskab minema kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ning kustutab masina identiteedi — võrguühendused, hostivõtmed ja kõik. Tagasi tuleb esimese käivituse seadistusviisard, valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

See toimib, taastades baashetktõmmise, mille installer teeb, nii et see on saadaval ainult Omarchy ISO-lt installitud masinatel. Ja ilma krüpteerimiseta installitud kettal, nagu vanemad installerid lubasid, on lähtestamine kustutamine, mitte turvaline ülekirjutamine, nii et kui andmed olid tundlikud, tee selle asemel uus install.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Seadistus > Turvalisus > Paroolita Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Püsivalt**. Punane hoiatusikoon ilmub teiste menüüriba indikaatorite kõrvale, kuni juurdepääs on aktiivne. Klõpsa seda või käivita käsk uuesti, et juurdepääs välja lülitada. Saad ka oma minutite arvu (1 kuni 1440) edastada käsuga `omarchy-sudo-passwordless 30` või kasutada käsku `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs jääb taaskäivituste korral alles ja püsib lubatuna, kuni selle keelan.

Omarchy seadete paketi värskendamine või eemaldamine lõpetab iga ajutise loa enne, kui selle aegumise tugi muutub. Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne, kui proovid teist luba lubada; viga ei tähenda, et paroolita juurdepääs pole aktiivne.

Ole selle osas selgepeaga: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root'ina ilma küsimata. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõni masin peab käivituma nii, et keegi pole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Seadistus > Turvalisus > Paroolita Sisselogimine_ paneb ketta avava võtme käivituspilti, nii et masin käivitub otse sinu töölauale — **Järgmine käivitus**, **Järgmised 3 käivitust** või **Alati**. Unerežiimist ärkamine lõpetab samuti sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüpteerimine enam masinat selle eest, kes selle võtab: võti reisib sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on.

## Allkirjastamisvõtmed

Kõigi ISO allkirjade ja Omarchy repo paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike värskenduste sujuvaks levitamiseks.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
