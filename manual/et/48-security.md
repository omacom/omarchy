# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud olema operatsioonisüsteem, mida saad kasutada _Päris Töö_ tegemiseks _Päris Maailmas_. Kus sülearvuti kaotamine ei saa viia turvalisuse hädaolukorrani. Nii et siin on, mida me teeme:

1. *Kogu ketta krüptimine on alati sees*: See on kõige olulisem samm sinu andmete füüsiliseks kaitsmiseks. Kui sinu arvuti kaob või varastatakse, on andmed täielikult krüptitud standardse LUKS-i (Linux Unified Key Setup) abil.
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, välja arvatud mõned erandid: port 53317 [LocalSend](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Docker bridge'i aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis laseb printeritel ja muudel sinu võrgus olevatel seadmetel üksteist leida ning teatab seal ka sinu arvuti nime. Lisaks neile säilitab tulemüür UFW standardsed load pingiks, aadressi saamiseks sinu ruuterilt (DHCP) ja UPnP discovery jaoks. Isegi ssh on välja lülitatud, kuni lülitad selle sisse valikus _Setup > Security > SSHD_, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirusepiiranguga brute force'i vastu). Me paneme lukku isegi Docker access'i, kasutades seadistust [ufw-docker](https://github.com/chaifeng/ufw-docker), et takistada sinu konteinerite juhuslikku maailmale paljastamist.
3. *Archil on alati uusimad värskendused*: Arch, aluseks olev distro, millele Omarchy on ehitatud, on rolling-distributsioon. See tähendab, et iga turvanõrkus, mis avastatakse ja parandatakse mõnes paketis, on kiiresti installimiseks saadaval käsuga `omarchy-update`. Sel viisil kasutad sa alati kõigi uusimaid, kõige turvalisemaid versioone.
4. *Omarchy hooldab oma pakette ja peeglit*: Omarchy tugineb vaikimisi ainult pakettidele Arch'i enda core/extra/multilib repositooriumidest (ARM masinatel Arch Linux ARM omadest) ja oma Omarchy Package Repository'st. Sa saad installida tarkvara otse AUR-ist, aga baasinstall seda ei tee — ainult mõned valikulised installid, nagu kolmandate osapoolte brauserid, tõmbavad AUR-ist.
5. *Cloudflare kaitseb meid DDoS-i eest*: Omarchy levitamise taristu — ISO-d, Omarchy paketid, Arch mirror — on kaitstud Cloudflare'i tugeva DDoS-kaitse taga ja majutatud nende CDN-is. See pakub suurepärast kättesaadavust.

## Paroolide muutmine

Krüptitud installil on sul kaks parooli: üks, mis avab ketta käivitamisel, ja teine, millega sa sisse logid ja `sudo`t kasutad. Seadistus teeb need samaks. _Update > Password_ Omarchy menüüs muudab mõlemad korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja seab seejärel sinu sisselogimisparooli sellega vastavusse. Ilma kettakrüptimiseta muudab see ainult sinu sisselogimisparooli. Kui muutmine katkeb, käivita _Update > Password_ uuesti: see küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks. Teise krüptitud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, kirjuta kinnituseks `reset`, sisesta küsimisel oma ketta krüptimisparool ja taaskäivita. See pühib iga kasutajakonto ja kõik, mis on kaustas `/home`, viskab minema kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ning kustutab masina identiteedi — võrguühendused, host keys ja kõik. Mis uuesti üles tuleb, on esimesel käivitamisel nähtud setup wizard, mis on valmis selleks, et selle uus omanik sisestaks oma nime, parooli ja krüptimisparooli.

See töötab, taastades baseline snapshot'i, mille paigaldaja võtab, seega on see saadaval ainult masinatel, mis on installitud Omarchy ISO-lt. Ja ilma krüptimiseta installitud kettal, nagu vanemad paigaldajad lubasid, on lähtestamine kustutamine, mitte secure erase, seega kui andmed olid tundlikud, tee selle asemel värske install.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka jada süsteemitööd. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 Hour**, **1 Day** või **Permanently**. Juurdepääsu aktiivsuse ajal ilmub teiste menüüriba indikaatorite kõrvale punane hoiatusikoon. Klõpsa sellel või käivita käsk uuesti, et juurdepääs välja lülitada. Sa saad ka oma minutite arvu (1 kuni 1440) edastada käsuga `omarchy-sudo-passwordless 30` või kasutada käsku `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist suspend'ist, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs säilib taaskäivituste korral ja püsib lubatuna, kuni selle keelan.

Omarchy settings package'i värskendamine või eemaldamine lõpetab iga ajutise loa enne, kui selle aegumistugi muutub. Kui käsk teatab autoriseerimis- või cleanup-veast, lahenda see enne, kui proovid teist luba lubada; viga ei tähenda, et paroolita juurdepääs pole aktiivne.

Ole selle osas selge pilguga: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root'ina, ilma et küsitaks. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et pole kedagi, kes kettaparooli kirjutaks: kaugmasin, koduserver või masin, mille oled agendile andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme boot image'isse, nii et masin käivitub otse sinu töölauale, **Next boot**, **Next 3 boots** või **Always**. Unest ärkamine lõpetab samuti sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüptimine masinat enam selle vastu, kes selle võtab: võti rändab koos sellega. Lülita see sisse ainult nii kauaks, kui seda vajad.

## Allkirjastamisvõtmed

Kõigi ISO allkirjade ja Omarchy repo paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike värskenduste sujuvaks levitamiseks.

Sa leiad iga ISO väljalaske allkirja, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
