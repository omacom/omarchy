# Alustamine

Omarchy paigaldatakse ISO abil. Saad valida täisketta paigalduse, mis võtab üle kogu ketta, või vaba ruumi paigalduse, mis paneb Omarchy kettale jaotamata ruumi — nii saad topeltbuutida Windowsi või mõne muu OS-i kõrval (vt [topeltbuutimisega paigaldus](50-dual-boot-install.md) — pane tähele, et Windowsis tuleb esmalt BitLocker välja lülitada). Mõlemal juhul on paigaldus alati täielikult krüptitud ja täisketta valik pühib valitud ketta puhtaks, nii et tee olemasolevat ketast kasutades kindlasti enne varukoopia!

Apple Silicon Macil paigaldad macOS-ist, ilma ISO või USB-mälupulgata. Vt [Omarchy Apple Siliconile](44-mac-support.md#omarchy-for-apple-silicon).

[Laadi alla Omarchy ISO](https://omarchy.org/), pane see kõigepealt USB-mälupulgale (kasuta Windowsis [Rufus](https://rufus.ie/), Macis [balenaEtcher](https://etcher.balena.io/) või Linuxis [caligula](https://github.com/ifd3f/caligula)) ja buudi pulgalt.

ISO-sid on kolm, nii et vali oma masinale sobiv:

- **x86** Intel või AMD protsessoriga PC-dele.
- **ARM** NVIDIA DGX Sparkile, ASUSi ja Delli RTX Spark sülearvutitele ning Raspberry Pi 4-le.
- **Snapdragon** Qualcomm Snapdragon protsessoriga sülearvutitele.

Mandri-Hiinas laadi selle asemel China editioni ISO-d alla saidilt [omarchy.cn](https://omarchy.cn/).

Omarchy toetab Secure Booti ja sa [seadistad selle](48-security.md#secure-boot), kui Omarchy on paigaldatud. USB-mälupulk ise sellega veel käivituda ei saa, nii et lülita UEFI seadetes enne pulgalt buutimist **Secure Boot** välja, aga jäta **TPM 2.0** sisse.

Pole veel valmis paigaldama? Vajuta paigaldaja tervituskuval `Space`, et proovida täielikku Omarchy töölauda ilma oma kettaid puutumata. Sinu masina riistvara ja draiverid seadistatakse seansi jaoks, nii et saad Wi-Fi, heli, teemasid ja rakendusi päriselt katsetada.

Seejärel vasta konfiguratsiooniküsimustele ja kinnita need nii:

 ![install-config](images/install-config.webp)

Seejärel vali paigalduseks ketas, istu maha ja vaata paigaldusetendust. Kiireimatel tänapäevastel masinatel saab see valmis alla minutiga, aga isegi vanemal arvutil ei tohiks see võtta üle 5 minuti.

 ![install-done](images/install-done.webp)

Nüüd oled Omarchyks valmis!

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Täisketta krüptimine ei lase sul käivitamisel parooli Bluetooth-klaviatuurilt sisestada. Nii nagu sa ei saa PC-l Bluetooth-klaviatuuriga BIOS-i siseneda. Sul on vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest nagunii palju meeldivam!). Mulle endale meeldib väga [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Teisele omanikule paigaldamine

Kui seadistad masinat kellelegi teisele — pereliikmele, uuele töötajale, ostjale — ei peaks sa nende eest isiklikele küsimustele vastama. Vajuta paigaldaja kõige esimesel kuval (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub selle asemel masina teisele omanikule ettevalmistamist. Süsteem paigaldatakse kohe, aga kogu isiklik seadistus — klaviatuuripaigutus, kasutajanimi, parool — lükkub edasi ajani, mil masin esimest korda käivitub. Ketas on endiselt krüptitud ja parool, mille uus omanik sellel esimesel buutimisel valib, saab ka krüptimisparooliks. (Juba kasutatud masina saab ka ilma uuesti paigaldamata üle anda — vt [arvuti lähtestamine](48-security.md).)

### Järelevalveta paigaldused

ISO saab paigaldada ka täiesti iseseisvalt — ilma klaviatuuri ja viisardita — kui sellele antakse konfiguratsioon teisel kettal. See on viis käsitleda Omarchyt VM-ide ja masinaparkide baaskujutisena. Vt [järelevalveta paigaldused](51-unattended-installs.md).

### Krüptimine

Omarchy paigaldatakse alati krüptimisega. See on iga arvuti puhul, mis võib üldse kaduma minna või varastatud saada, turvaline ja vastutustundlik valik. Sa ei taha, et keegi sinu riistvarale ligi pääsedes saaks sinu andmed kätte!

Masina puhul, mis peab buutima ilma, et keegi ketta parooli sisestaks, näiteks kaugmasin või masin, mille oled agendile üle andnud, lülita selle asemel sisse [Paroolita sisselogimine](48-security.md#passwordless-login).

### Keel

Omarchy räägib 50 keelt — sama valik nagu omarchy.org — ja vaikekeel on inglise keel. Vahetamiseks ava Omarchy menüü ja mine _Seadistus > Piirkond > Keel_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ja iga rakendus, mille sa pärast seda avad, järgib seda samuti. Juba avatud rakendused vahetavad keelt, kui sa need taaskäivitad.

Kui soovid keele alles jätta, aga kirjutada kuupäevi, kellaaegu, numbreid, raha, ühikuid ja paberiformaate nii, nagu mõnes teises piirkonnas tehakse (näiteks inglise keel Euroopa kuupäevade ja 24-tunnise kellaga), vali piirkond jaotises _Seadistus > Piirkond > Vormingud_, kus iga valiku juures on näidis, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Sama nagu keel_ läheb tagasi keele enda vormingute juurde. Nagu keelevahetuski, jõuab see rakendusteni, mille sa pärast seda avad.

Omarchy on saadaval kahes väljaandes. Hiina väljaandes on Omarchy Hiina peeglid ja rakendused, mis Mandri-Hiinas blokeeritute asemel töötavad, koos nende kiirklahvidega; globaalne väljaanne on kõik muu. Paigaldaja valib Hiina väljaande Mandri-Hiina ajavööndi järgi. Vahetamiseks vali _Hiina_ või _Globaalne_ jaotises _Seadistus > Piirkond > Väljaanne_ või käivita `omarchy region set cn` või `omarchy region set global`. See lisab väljaande rakendused ja kiirklahvid ning uuendab süsteemi kohe selle peeglitest; arendustööriistad nagu npm, pip ja Go järgivad pärast sinu järgmist taaskäivitust.

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on nõus aitama, _#omarchy-help_ kanalis [kogukonna Discordis](https://omarchy.org/discord).
