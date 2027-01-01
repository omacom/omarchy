# Omarchy paigaldamine

Apple Silicon Macil paigaldad hoopis macOS-ist, ilma ISO või USB-mälupulgata. Vaata [Omarchy Apple Siliconile](05-mac-support.md#omarchy-for-apple-silicon).

Teistel toetatud masinatel paigaldub Omarchy USB-mälupulgalt kõigest mõne sekundiga kõige kiirematel tänapäevastel masinatel ja mitte rohkem kui 30 sekundiga isegi vanemal arvutil. Paigaldus on alati täielikult krüpteeritud ja kogu ketta paigaldus pühib valitud ketta puhtaks, nii et veendu, et teed enne olemasoleva kasutamist varukoopia!

1. [Laadi alla Omarchy ISO](https://omarchy.org/) oma masina jaoks (vaata allpool [milline ISO](#which-iso)).
2. Pane see USB-mälupulgale. Kasuta Windowsis programmi [Rufus](https://rufus.ie/), Macis programmi [balenaEtcher](https://etcher.balena.io/) või Linuxis programmi [caligula](https://github.com/ifd3f/caligula).
3. Lülita oma UEFI sätetes (püsivarakuval, mida vanemad arvutid kutsuvad BIOS-iks) **Secure Boot** välja, aga jäta **TPM 2.0** sisse. Omarchy toetab Secure Boot'i, aga USB-mälupulk ise sellega veel käivituda ei saa, nii et [seadistad selle](49-security.md#secure-boot) siis, kui Omarchy on paigaldatud.
4. Käivita pulgalt.
5. Vasta konfiguratsiooniküsimustele ja kinnita need nii:

   ![Installija ülevaatetabel sinu vastustega, mille all on Jah ja „Ei, muuda seda”](images/install-config.webp)

6. Vali paigalduseks ketas ning istu mugavalt ja vaata paigaldusetendust pealt.

   ![Installija teatab, et Omarchy paigaldati 2.51 sekundiga, koos nupuga Taaskäivita kohe](images/install-done.webp)

Nüüd oled valmis Omarchyt kasutama!

Pole valmis paigaldama? Vajuta installija tervituskuval `Space`, et proovida kogu Omarchy töölauda ilma oma kettaid puutumata. Sinu masina riistvara ja draiverid seadistatakse seansi jaoks, nii et saad Wi-Fi't, heli, teemasid ja rakendusi päriselt proovida.

### Milline ISO

ISO-sid on kolm, nii et vali oma masinale sobiv:

- **x86** Intel või AMD protsessoriga arvutitele.
- **ARM** NVIDIA DGX Sparkile, ASUS-e ja Delli RTX Spark sülearvutitele ning Raspberry Pi 4-le.
- **Snapdragon** Qualcomm Snapdragon protsessoriga sülearvutitele.

Mandri-Hiinas laadi Hiina väljaande ISO-d selle asemel alla saidilt [omarchy.cn](https://omarchy.cn/).

### Kogu ketas või dual boot

Installija pakub kahte liiki paigaldust:

- **Kogu ketta paigaldus** võtab kogu ketta üle ja pühib selle puhtaks.
- **Vaba ruumi paigaldus** paneb Omarchy kettale eraldamata ruumi. Nii saad dual boot'i koos Windowsi või mõne muu OS-iga. Enne pead Windowsis BitLockeri välja lülitama. Vaata [dual-boot paigaldus](04-dual-boot-install.md).

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Kogu ketta krüpteerimine ei luba sul käivitamisel parooli Bluetooth-klaviatuurilt sisestada, täpselt nagu sa ei saa Bluetooth-klaviatuuri kasutada PC-l BIOS-i sisenemiseks. Sul on vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest nagunii palju meeldivam!). Mina isiklikult armastan klaviatuuri [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Paigaldamine teisele omanikule

Kui seadistad masinat kellegi teise jaoks (pereliikmele, uuele töötajale, ostjale), ei tohiks sa isiklikele küsimustele tema eest vastata. Vajuta installija kõige esimesel kuval (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub selle asemel võimalust valmistada masin ette teisele omanikule.

Süsteem paigaldatakse kohe, aga kogu isiklik seadistus (klaviatuuripaigutus, kasutajanimi, parool) lükkub edasi ajani, mil masin esimest korda käivitub. Ketas on endiselt krüpteeritud ja parool, mille uus omanik sellel esimesel käivitamisel valib, saab ka krüpteerimisparooliks.

Masina, mida oled juba kasutanud, saab samuti ilma uuesti paigaldamata üle anda. Vaata [arvuti lähtestamine](49-security.md).

### Järelevalveta paigaldused

ISO saab paigaldada ka täiesti iseseisvalt, ilma klaviatuuri ja viisardita, kui sellele ulatatakse konfiguratsioon teisel kettal. See on viis, kuidas käsitleda Omarchyt VM-ide ja masinapargi masinate baaskujutisena. Vaata [järelevalveta paigaldused](06-unattended-installs.md).

### Krüpteerimine

Ilma krüpteerimiseta paigaldamise võimalust pole. See on turvaline ja vastutustundlik valik iga arvuti jaoks, mis võib üldse kaduma minna või varastatud saada. Sa ei taha, et keegi, kellel on sinu riistvarale juurdepääs, saaks sinu andmetele ligi!

Masina jaoks, mis peab käivituma nii, et keegi pole kohal ketta parooli tippimas, nagu kaugmasin või masin, mille oled agendile üle andnud, lülita selle asemel sisse [Paroolita sisselogimine](49-security.md#passwordless-login).

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on valmis aitama, [kogukonna Discordi](https://omarchy.org/discord) kanalil _#omarchy-help_.
