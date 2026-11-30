# Alustamine

Omarchy paigaldatakse ISO abil. Saad valida täisketta paigalduse, mis võtab kogu ketta üle, või vaba ruumi paigalduse, mis paigutab Omarchy kettale eraldamata ruumi — nii saad topeltbuutida koos Windowsi või mõne muu OS-iga (vt [topeltbuudi paigaldus](50-dual-boot-install.md) — pane tähele, et kõigepealt pead Windowsis BitLockeri välja lülitama). Mõlemal juhul on paigaldus vaikimisi täielikult krüptitud ja täisketta valik pühib valitud ketta puhtaks, nii et tee olemasoleva ketta kasutamisel enne kindlasti varukoopia!

Apple Silicon Macis paigaldad hoopis macOS-ist, ilma ISO või USB-mälupulgata. Vt [Omarchy Apple Siliconile](44-mac-support.md#omarchy-for-apple-silicon).

[Laadi Omarchy ISO alla](https://omarchy.org/), pane see USB-mälupulgale (kasuta Windowsis [Rufus](https://rufus.ie/), Macis [balenaEtcher](https://etcher.balena.io/) või Linuxis [caligula](https://github.com/ifd3f/caligula)) ja buudi pulgalt.

_Pead BIOS-is Secure Boot ja/või TPM välja lülitama. Pead need välja lülitama, et saaksid Omarchy paigaldada. Need on Microsofti turvasüsteemid, mis on mõeldud Windowsi ja Microsoftiga seotud Linuxi distributsioonide jaoks._

Seejärel vasta konfiguratsiooniküsimustele ja kinnita need nii:

 ![install-config](images/install-config.webp)

Seejärel vali paigalduseks ketas ning istu ja vaata paigaldusetendust. Kiireimatel tänapäevastel masinatel võib see valmis saada vähem kui minutiga, kuid isegi vanemal arvutil ei tohiks see võtta kauem kui 5 minutit.

 ![install-done](images/install-done.webp)

Nüüd oled Omarchyks valmis!

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Täisketta krüptimine ei luba sul käivitamisel Bluetoothi klaviatuurilt parooli sisestada. Nii, nagu sa ei saa Bluetoothi klaviatuuri kasutada ka PC-s BIOS-i sisenemiseks. Sul on vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest nagunii palju parem!). Mulle isiklikult meeldib väga [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Paigaldamine teisele omanikule

Kui seadistad masinat kellelegi teisele — pereliikmele, uuele töötajale, ostjale — ei peaks sa isiklikele küsimustele tema eest vastama. Vajuta paigaldaja kõige esimesel ekraanil (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub võimalust valmistada masin ette teisele omanikule. Süsteem paigaldatakse kohe, kuid kogu isiklik seadistus — klaviatuuripaigutus, kasutajanimi, parool — lükatakse edasi kuni masina esimese käivitamiseni. Ketas on endiselt vaikimisi krüptitud ja uue omaniku sellel esimesel käivitamisel valitud paroolist saab ka krüptimisparool. (Juba kasutatud masina saab üle anda ka ilma uuesti paigaldamata — vt [arvuti lähtestamine](48-security.md).)

### Järelevalveta paigaldused

ISO suudab paigaldada ka täiesti iseseisvalt — ilma klaviatuuri ja viisardita — kui sellele ulatatakse konfiguratsioon teisel kettal. Nii tasub Omarchyt käsitleda VM-ide ja masinapargi masinate baaskujutisena. Vt [järelevalveta paigaldused](51-unattended-installs.md).

### Krüptimine

Omarchy paigaldatakse alati krüptimisega. See on turvaline ja vastutustundlik valik iga arvuti puhul, mis võib kaduda või mille võivad varastada. Sa ei taha, et keegi, kellel on juurdepääs sinu riistvarale, saaks kätte sinu andmed!

Masina puhul, mis peab käivituma ilma, et keegi kettaparooli sisestaks, näiteks kaugmasin või masin, mille oled agenti kätte andnud, lülita selle asemel sisse [Paroolita sisselogimine](48-security.md#passwordless-login).

### Keel

Omarchy räägib 50 keelt — sama valikut nagu omarchy.org — ja vaikimisi on inglise keel. Vahetamiseks ava Omarchy menüü ja mine _Setup > Region > Language_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ning iga rakendus, mille pärast seda avad, järgib seda samuti. Juba avatud rakendused vahetavad keelt, kui need taaskäivitad.

Kui tahad keele säilitada, kuid kirjutada kuupäevi, kellaaegu, numbreid, raha, ühikuid ja paberiformaate nii, nagu seda tehakse teises piirkonnas (näiteks inglise keel Euroopa kuupäevade ja 24-tunnise kellaga), vali _Setup > Region > Formats_ all piirkond, kus iga valiku juures on näidis, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Same as language_ läheb tagasi keele enda vormingute juurde. Nagu keelevahetus, jõuab see rakendusteni, mille pärast seda avad.

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on nõus aitama, [kogukonna Discordi](https://omarchy.org/discord) kanalil _#omarchy-help_.
