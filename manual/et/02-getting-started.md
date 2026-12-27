# Omarchy installimine

Apple Siliconiga Macil installid hoopis macOS-ist, ilma ISO või USB-mälupulgata. Vaata [Omarchy Apple Siliconile](05-mac-support.md#omarchy-for-apple-silicon).

Teistel toetatud masinatel installitakse Omarchy USB-mälupulgalt kõige kiirematel tänapäevastel masinatel vähem kui minutiga ja isegi vanemal arvutil mitte rohkem kui 5 minutiga. Installimine on alati täielikult krüptitud ja kogu ketta installimine kustutab valitud ketta, nii et tee olemasoleva ketta kasutamisel kindlasti enne varukoopia!

1. [Laadi oma masina jaoks alla Omarchy ISO](https://omarchy.org/) (vaata allpool [milline ISO](#which-iso)).
2. Pane see USB-mälupulgale. Kasuta Windowsis [Rufus](https://rufus.ie/), Macis [balenaEtcher](https://etcher.balena.io/) või Linuxis [caligula](https://github.com/ifd3f/caligula).
3. Lülita oma UEFI seadetes **Secure Boot** välja (püsivara ekraan, mida vanemad PC-d nimetavad BIOS-iks), kuid jäta **TPM 2.0** sisse. Omarchy toetab Secure Boot-i, kuid USB-mälupulk ise sellega veel käivituda ei saa, nii et [seadistad selle](49-security.md#secure-boot) pärast Omarchy installimist.
4. Käivita masin mälupulgalt.
5. Vasta konfiguratsiooniküsimustele ja kinnita need nii:

![Installeri ülevaatetabel sinu vastustega, selle all Jah ja "Ei, muuda seda"](images/install-config.webp)

6. Vali installimiseks ketas, istu mugavalt ja vaata installimise etendust.

![Installer teatab, et Omarchy installiti 2.51 sekundiga, koos nupuga "Taaskäivita kohe"](images/install-done.webp)

Nüüd oled Omarchyks valmis!

Pole veel installimiseks valmis? Vajuta installeri tervitusekraanil `Space`, et proovida täielikku Omarchy töölauda ilma oma kettaid puutumata. Sinu masina riistvara ja draiverid seadistatakse sessiooni jaoks, nii et saad Wi-Fi-t, heli, teemasid ja rakendusi päriselt katsetada.

### Milline ISO

ISO-sid on kolm, nii et vali oma masinale sobiv:

- **x86** Intel või AMD protsessoriga PC-dele.
- **ARM** NVIDIA DGX Sparkile, ASUS-e ja Delli RTX Spark sülearvutitele ning Raspberry Pi 4-le.
- **Snapdragon** Qualcomm Snapdragon protsessoriga sülearvutitele.

Mandri-Hiinas laadi selle asemel Hiina väljaande ISO-d alla saidilt [omarchy.cn](https://omarchy.cn/).

### Kogu ketas või kõrvuti käivitamine

Installer pakub kahte liiki installimist:

- **Kogu ketta installimine** võtab kogu ketta üle ja kustutab selle.
- **Vaba ruumi installimine** paneb Omarchy kettale eraldamata ruumi. Nii kasutad kahte süsteemi kõrvuti koos Windowsi või mõne muu OS-iga. Enne pead Windowsis BitLockeri välja lülitama. Vaata [kõrvuti installimine](04-dual-boot-install.md).

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Kogu ketta krüptimine ei lase sul käivitamisel parooli Bluetoothi klaviatuurilt sisestada, nagu sa ei saa PC-l Bluetoothi klaviatuuriga ka BIOS-i siseneda. Sul on vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest niikuinii palju mõnusam!). Mulle isiklikult meeldib väga [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Teisele omanikule installimine

Kui seadistad masinat kellelegi teisele (pereliikmele, uuele töötajale, ostjale), ei peaks sa isiklikele küsimustele nende eest vastama. Vajuta installeri kõige esimesel ekraanil (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub selle asemel võimalust valmistada masin ette teise omaniku jaoks.

Süsteem installitakse kohe, kuid kogu isiklik seadistus (klaviatuuripaigutus, kasutajanimi, parool) lükatakse edasi ajani, mil masin esimest korda käivitub. Ketas on endiselt krüptitud ja parooli, mille uus omanik sellel esimesel käivitamisel valib, saab ka krüptimisparool.

Masina, mida oled juba kasutanud, saab ka ilma uuesti installimata üle anda. Vaata [arvuti lähtestamine](49-security.md).

### Järelevalveta installimised

ISO saab ka täiesti iseseisvalt installida, ilma klaviatuuri ja viisardita, kui sellele antakse konfiguratsioon teisel kettal. Nii kohtled Omarchyt VM-ide ja masinapargi masinate baaskujutisena. Vaata [järelevalveta installimised](06-unattended-installs.md).

### Krüptimine

Ilma krüptimiseta installimise võimalust ei ole. See on turvaline ja vastutustundlik valik iga arvuti jaoks, mis võib kaduma minna või varastatud saada. Sa ei taha, et keegi, kellel on juurdepääs sinu riistvarale, saaks sinu andmetele ligi!

Masina puhul, mis peab käivituma ilma, et keegi kettaparooli sisestaks, näiteks kaugmasin või masin, mille oled agendile üle andnud, lülita selle asemel sisse [paroolita sisselogimine](49-security.md#passwordless-login).

### Keel

Omarchy räägib 50 keelt, sama valik nagu omarchy.org, ja vaikekeel on inglise keel. Vahetamiseks ava Omarchy menüü ja mine _Seadistus > Piirkond > Keel_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ning iga rakendus, mille pärast seda avad, järgneb samuti. Rakendused, mis olid juba avatud, vahetuvad, kui need taaskäivitad.

![Omarchy menüü vahetub inglise, katalaani, kreeka, poola ja singali keele vahel](images/language-menu.webp)

Et keel alles jätta, kuid kirjutada kuupäevi, kellaaegu, numbreid, raha, ühikuid ja paberiformaate nii, nagu mõnes teises piirkonnas tehakse (näiteks inglise keel Euroopa kuupäevade ja 24-tunnise kellaga), vali piirkond jaotises _Seadistus > Piirkond > Vormingud_, kus iga valiku juures on näidis, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Sama nagu keel_ läheb tagasi keele enda vormingute juurde. Nagu keelevahetuski, jõuab see rakendusteni, mille hiljem avad.

Omarchy on saadaval kahes väljaandes. Hiina väljaandel on Omarchy Hiina peegelserverid (serverid, kust uuendused alla laaditakse) ja rakendused, mis töötavad Mandri-Hiinas blokeeritute asemel, koos nende kiirklahvidega. Globaalne väljaanne on kõik muu. Installer valib Hiina väljaande Mandri-Hiina ajavööndi järgi.

Vahetamiseks vali jaotises _Seadistus > Piirkond > Väljaanne_ valik _Hiina_ või _Globaalne_ või käivita `omarchy region set cn` või `omarchy region set global`. See lisab kohe väljaande rakendused ja kiirklahvid ning uuendab süsteemi selle peegelserveritest; arendustööriistad nagu npm, pip ja Go järgnevad pärast järgmist taaskäivitamist.

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on nõus aitama, [kogukonna Discordi](https://omarchy.org/discord) kanalist _#omarchy-help_.
