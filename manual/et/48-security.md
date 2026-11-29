# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud olema operatsioonisüsteem, mida saad kasutada _Päris töö_ tegemiseks _Päris maailmas_. Kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Nii et siin on, mida me teeme:

1. *Täielik ketta krüptimine on vaikimisi sisse lülitatud*: See on kõige olulisem samm sinu andmete füüsilise kaitse tagamiseks. Kui sinu arvuti läheb kaotsi või varastatakse, on andmed täielikult krüptitud standardse LUKS-i (Linux Unified Key Setup) abil. Installer laseb sul sellest loobuda äraviskamismasinate puhul (vaata [Alustamine](02-getting-started.md)); krüptimiseta installil seda kaitset ei ole ja igaüks, kelle käes on ketas, saab seda lugeda.
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, mõne erandiga: port 53317 [LocalSendi](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Docker bridge aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis laseb printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida ja teatab seal ka sinu arvuti nime. Nendele lisaks säilitab tulemüür UFW standardsed load pingi jaoks, sinu ruuterilt aadressi saamiseks (DHCP) ja UPnP avastamiseks. Isegi ssh on välja lülitatud, kuni lülitad selle sisse _Seadistamine > Turvalisus > SSHD_ kaudu, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (jõurünnete vastu kiirusepiiranguga). Me lukustame isegi Docker juurdepääsu, kasutades [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et vältida sinu konteinerite kogemata maailmale paljastamist.
3. *Archil on alati uusimad uuendused*: Arch, alusdistributsioon, millele Omarchy on ehitatud, on jooksvalt uuenev distributsioon. See tähendab, et iga turvanõrkus, mis avastatakse ja mis tahes paketis parandatakse, on kiiresti installimiseks saadaval käsuga `omarchy-update`. Nii kasutad sa alati kõige uuemaid, kõige turvalisemaid versioone kõigest.
4. *Omarchy haldab oma pakette ja peeglit*: Omarchy tugineb vaikimisi ainult pakettidele Archi enda core/extra/multilib hoidlatest (ARM-masinatel Arch Linux ARM-i omadest, lisaks Apple Siliconil Asahi ALARM) ja oma Omarchy Package Repositoryst. Sa saad installida tarkvara otse AUR-ist, aga baasinstall seda ei tee — ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, tõmmatakse AUR-ist.
5. *Cloudflare kaitseb meid DDoS-i eest*: Omarchy jaotustaristu — ISO-d, Omarchy paketid, Archi peegel — on kaitstud Cloudflare'i võimsa DDoS-kilbi taga ja majutatud nende CDN-is. See tagab suurepärase kättesaadavuse.

## Paroolide muutmine

Krüptitud installil on sul kaks parooli: üks, mis avab ketta alglaadimisel, ja teine, millega sa sisse logid ja `sudo`t kasutad. Seadistamine teeb need samaks. _Värskendamine > Parool_ Omarchy menüüs muudab mõlemat korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut parooli, muudab ketta oma ja seab seejärel sinu sisselogimisparooli sellega vastavusse. Ilma ketta krüptimiseta muudab see ainult sinu sisselogimisparooli. Kui muudatus katkeb, käivita _Värskendamine > Parool_ uuesti: see küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks. Teise krüptitud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Masina edasiandmine, mida oled juba kasutanud

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Eemalda > Tehaseseadete lähtestamine_, kirjuta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüptimisparool ja taaskäivita. See pühib iga kasutajakonto ja kõik, mis on `/home` all, viskab ära kõik paketid ja süsteemimuudatused, mida oled alates installimisest teinud, ning kustutab masina identiteedi — võrguühendused, hostivõtmed ja kõik. Üles tuleb esimesest alglaadimisest pärit seadistusviisard, mis on valmis selleks, et uus omanik sisestaks oma nime, parooli ja krüptimisparooli.

See toimib, taastades baashetktõmmise, mille installer teeb, nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-lt. Ja krüptimiseta kettal on lähtestamine kustutamine, mitte turvaline ülekirjutamine, nii et kui andmed olid tundlikud, tee selle asemel värske install.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Seadistamine > Turvalisus > Paroolita sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Püsivalt**. Punane hoiatusikoon ilmub teiste menüüriba indikaatorite kõrvale, kuni juurdepääs on aktiivne. Klõpsa sellel või käivita käsk uuesti, et juurdepääs välja lülitada. Sa saad ka edastada oma minutite arvu (1 kuni 1440) käsuga `omarchy-sudo-passwordless 30` või kasutada käsku `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs püsib taaskäivituste üle ja jääb lubatuks, kuni sa selle keelad.

Omarchy seadete paketi värskendamine või eemaldamine lõpetab iga ajutise loa enne, kui selle aegumistoetus muutub. Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne, kui proovid lubada teist luba; viga ei tähenda, et paroolita juurdepääs pole aktiivne.

Ole selle osas selgepilguline: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root'ina, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Allkirjastamisvõtmed

Kõigi ISO allkirjade ja Omarchy repo paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike uuenduste sujuvaks juurutamiseks.

Sa saad leida iga ISO väljalaske allkirja, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
