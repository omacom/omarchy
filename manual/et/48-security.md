# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _Päris Töö_ tegemiseks _Päris Maailmas_. Kus sülearvuti kaotamine ei saa viia turvalisuse hädaolukorrani. Nii et siin on, mida me teeme:

1. *Kogu ketta krüpteerimine on alati sees*: See on kõige olulisem samm sinu andmete füüsiliseks kaitsmiseks. Kui sinu arvuti läheb kaduma või varastatakse, on andmed täielikult krüpteeritud standardse LUKS-iga (Linux Unified Key Setup).
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, mõne erandiga: port 53317 [LocalSend](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Docker bridge'i aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis laseb printeritel ja muudel sinu võrgus olevatel seadmetel üksteist leida ja teatab seal ka sinu arvuti nime. Lisaks neile säilitab tulemüür UFW standardsed load pingi jaoks, aadressi saamiseks sinu ruuterilt (DHCP) ja UPnP avastamiseks. Isegi ssh on välja lülitatud, kuni lülitad selle sisse valiku _Seadistus > Turvalisus > SSHD_ kaudu, mis autoriseerib sinu SSH-võtme, lülitab välja parooliga sisselogimised ja alles seejärel avab pordi 22 (kiirusepiiranguga brute force'i vastu). Me isegi lukustame Docker juurdepääsu [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistuse abil, et vältida sinu konteinerite kogemata maailmale paljastamist.
3. *Archil on alati uusimad värskendused*: Arch, alusdistro, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon. See tähendab, et iga turvanõrkus, mis avastatakse ja mis tahes paketis parandatakse, on kiiresti installimiseks saadaval `omarchy-update` abil. Nii kasutad alati kõige uuemaid ja turvalisemaid versioone kõigest.
4. *Omarchy hooldab oma pakette ja peeglit*: Omarchy tugineb vaikimisi ainult Arch'i enda core/extra/multilib repositooriumide pakettidele (ARM-masinatel Arch Linux ARM-i omadele, lisaks Apple Siliconil Asahi ALARM) ja oma Omarchy Package Repository-le. Saad tarkvara installida otse AUR-ist, kuid baasinstall seda ei tee — ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, võtavad AUR-ist.
5. *Cloudflare kaitseb meid DDoS-i eest*: Omarchy levitamise taristu — ISO-d, Omarchy paketid, Arch peegel — on kaitstud Cloudflare'i hirmuäratava DDoS-kilbi taga ja majutatud nende CDN-is. See pakub suurepärast kättesaadavust.

## Paroolide muutmine

Krüpteeritud installil on sul kaks parooli: üks, mis avab ketta alglaadimisel, ja üks, millega logid sisse ja kasutad `sudo`-t. Seadistus teeb need samaks. Omarchy menüüs olev _Värskenda > Parool_ muudab mõlemat korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut, muudab ketta parooli ja seab seejärel sinu sisselogimisparooli sellega vastavusse. Ilma ketta krüpteerimiseta muudab see ainult sinu sisselogimisparooli. Kui muutmine katkeb, käivita uuesti _Värskenda > Parool_: see küsib parooli, mis ketta nüüd avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks. Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Eemalda > Tehase lähtestamine_, kirjuta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteerimisparool ja taaskäivita. See pühib iga kasutajakonto ja kõik, mis on kaustas `/home`, viskab minema kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ning kustutab masina identiteedi — võrguühendused, host keys ja kõik. Mis uuesti käivitub, on esimeselt käivituselt tuttav seadistusviisard, valmis selleks, et selle uus omanik sisestaks oma nime, parooli ja krüpteerimisparooli.

See toimib, taastades baasmomendipildi, mille installer teeb, nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-st. Ja krüpteerimiseta installitud kettal, nagu vanemad installerid lubasid, on lähtestamine kustutamine, mitte turvaline ülekirjutamine, nii et kui andmed olid tundlikud, tee selle asemel värske install.

## Paroolita sudo

Mõnikord soovid, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Seadistus > Turvalisus > Paroolita sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Püsivalt**. Juurdepääsu aktiivsuse ajal ilmub teiste menüüriba indikaatorite kõrvale punane hoiatusikoon. Klõpsa sellel või käivita käsk uuesti, et juurdepääs välja lülitada. Võid anda ka oma minutite arvu (1 kuni 1440) käsuga `omarchy-sudo-passwordless 30` või kasutada käsku `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle varakult. Püsiv juurdepääs säilib taaskäivituste korral ja jääb lubatuks, kuni selle keelad.

Omarchy seadistuspaketi värskendamine või eemaldamine lõpetab iga ajutise loa, enne kui selle aegumistoes midagi muutub. Kui käsk annab autoriseerimis- või puhastusvea, lahenda see enne, kui proovid uut luba lubada; viga ei tähenda, et paroolita juurdepääs on mitteaktiivne.

Ole selle osas selge pilguga: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root'ina, ilma et küsitaks. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et keegi pole kohal kettaparooli kirjutamas: kaugmasin, koduserver või üks, mille oled agendile andnud. _Seadistus > Turvalisus > Paroolita sisselogimine_ paneb ketta avava võtme alglaadimispilti, nii et masin käivitub otse sinu töölauale, **Järgmiseks käivituseks**, **Järgmiseks 3 käivituseks** või **Alati**. Unest ärkamine lõpetab ka sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüpteerimine enam masinat selle vastu, kes selle võtab: võti rändab sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on.

## Allkirjastamisvõtmed

Kõigi ISO allkirjade ja Omarchy repo paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-s](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike värskenduste sujuvaks levitamiseks.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
