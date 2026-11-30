# Alustamine

Omarchy paigaldatakse ISO abil. Saad valida täisketta paigalduse, mis võtab kogu ketta üle, või vaba ruumi paigalduse, mis paneb Omarchy kettale eraldamata ruumi — nii teed dual boot'i koos Windowsi või mõne muu operatsioonisüsteemiga (vt [dual-boot paigaldus](50-dual-boot-install.md) — pane tähele, et Windowsis tuleb sul esmalt BitLocker välja lülitada). Mõlemal juhul on paigaldus vaikimisi täielikult krüptitud ja täisketta valik kustutab valitud ketta, nii et olemasoleva ketta kasutamisel tee kindlasti enne varukoopia!

Apple Silicon Macil paigaldad selle hoopis macOS-ist, ilma ISO või USB-mälupulgata. Vt [Omarchy Apple Siliconile](44-mac-support.md#omarchy-for-apple-silicon).

[Laadi Omarchy ISO alla](https://omarchy.org/), pane see esmalt USB-mälupulgale (kasuta Windowsis [Rufus](https://rufus.ie/), Macis [balenaEtcher](https://etcher.balena.io/) või Linuxis [caligula](https://github.com/ifd3f/caligula)) ja käivita arvuti pulgalt.

_Sul tuleb BIOS-is Secure Boot ja/või TPM välja lülitada. Omarchy paigaldamiseks pead need välja lülitama. Need on Microsofti turbeskeemid, mis on mõeldud Windowsile ja Microsoftiga seotud Linuxi distributsioonidele._

Seejärel vasta konfiguratsiooniküsimustele ja kinnita need nii:

 ![install-config](images/install-config.webp)

Seejärel vali paigaldamiseks ketas, istu maha ja vaata paigaldusetendust. Kiireimatel tänapäevastel masinatel saab sellega hakkama alla minutiga, aga isegi vanemal arvutil ei tohiks see võtta üle 5 minuti.

 ![install-done](images/install-done.webp)

Nüüd oled Omarchyks valmis!

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Täisketta krüptimine ei lase sul käivitamisel Bluetooth-klaviatuurilt parooli sisestada. Nii nagu sa ei saa PC-l Bluetooth-klaviatuuri kasutada BIOS-i sisenemiseks. Sul läheb vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest nagunii palju parem!). Mulle isiklikult meeldib väga [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Paigaldamine teisele omanikule

Kui seadistad masinat kellelegi teisele — pereliikmele, uuele töötajale, ostjale — ei peaks sa isiklikele küsimustele tema eest vastama. Vajuta paigaldaja kõige esimesel ekraanil (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub selle asemel võimalust valmistada masin ette teisele omanikule. Süsteem paigaldatakse kohe, aga kogu isiklik seadistus — klaviatuuripaigutus, kasutajanimi, parool — lükatakse edasi kuni masina esimese käivitamiseni. Ketas on endiselt vaikimisi krüptitud ja parool, mille uus omanik sellel esimesel käivitamisel valib, saab ka krüptimisparooliks. (Juba kasutatud masina saab ka ilma uuesti paigaldamata üle anda — vt [arvuti lähtestamine](48-security.md).)

### Järelevalveta paigaldused

ISO saab ka täiesti iseseisvalt paigaldada — ilma klaviatuuri ja viisardita — kui sellele antakse konfiguratsioon teisel kettal. Nii saab Omarchyt käsitleda VM-ide ja masinaparkide baaskujutisena. Vt [järelevalveta paigaldused](51-unattended-installs.md).

### Krüptimine

Omarchy paigaldatakse alati krüptimisega. See on turvaline ja vastutustundlik valik iga arvuti puhul, mis võib kaduda või varastatud saada. Sa ei taha, et keegi, kellel on juurdepääs su riistvarale, saaks su andmetele ligi!

Masina puhul, mis peab käivituma nii, et keegi pole kettaparooli sisestamas, näiteks kaugmasin või masin, mille oled agentile üle andnud, lülita selle asemel sisse [Paroolita sisselogimine](48-security.md#passwordless-login).

### Keel

Omarchy räägib 50 keelt — sama valik nagu omarchy.org — ja vaikekeel on inglise keel. Vahetamiseks ava Omarchy menüü ja mine _Seadistus > Piirkond > Keel_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ja iga rakendus, mille sa pärast avad, järgib seda samuti. Juba avatud rakendused vahetavad keelt, kui sa need taaskäivitad.

Et keel alles jätta, aga kirjutada kuupäevi, kellaaegu, numbreid, raha, ühikuid ja paberiformaate nii, nagu seda tehakse mõnes muus piirkonnas (näiteks inglise keel Euroopa kuupäevade ja 24-tunnise kellaga), vali _Seadistus > Piirkond > Vormingud_ alt piirkond, kus iga valiku juures näidatakse näidist, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Keelega sama_ viib tagasi keele enda vormingute juurde. Nagu keelevahetuski, jõuab see rakendusteni, mille sa pärast avad.

Omarchy tuleb kahes väljaandes. Hiina väljaandes on Omarchy Hiina peeglid ja rakendused, mis töötavad Mandri-Hiinas blokeeritute asemel, koos nende kiirklahvidega; globaalne väljaanne on kõik muu. Paigaldaja valib Hiina väljaande Mandri-Hiina ajavööndi järgi. Vahetamiseks vali _Seadistus > Piirkond > Väljaanne_ alt _Hiina_ või _Globaalne_ või käivita `omarchy region set cn` või `omarchy region set global`. See lisab väljaande rakendused ja kiirklahvid ning uuendab süsteemi kohe selle peeglitest; arendustööriistad nagu npm, pip ja Go järgivad pärast su järgmist taaskäivitust. ARM-masinate puhul tulevad süsteemipaketid endiselt globaalsetest peeglitest, sest Hiina omad kannavad seni ainult x86 pakette.

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on nõus aitama, [kogukonna Discordi](https://omarchy.org/discord) kanalil _#omarchy-help_.
