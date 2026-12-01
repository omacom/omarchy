# Alustamine

Omarchy paigaldatakse ISO abil. Saad valida kogu ketta paigalduse, mis võtab üle terve ketta, või vaba ruumi paigalduse, mis paneb Omarchy kettale eraldamata ruumi — nii saadki topeltbuutida Windowsi või mõne muu OS-i kõrvale (vt [topeltbuutimisega paigaldus](50-dual-boot-install.md) — pane tähele, et enne pead Windowsis BitLockeri välja lülitama). Mõlemal juhul on paigaldus vaikimisi täielikult krüptitud ja kogu ketta valik kustutab valitud ketta puhtaks, nii et kui kasutad olemasolevat ketast, tee kindlasti enne varukoopia!

Apple Silicon Macil paigaldad hoopis macOS-ist, ilma ISO ja USB-mälupulgata. Vt [Omarchy Apple Siliconi jaoks](44-mac-support.md#omarchy-for-apple-silicon).

[Laadi alla Omarchy ISO](https://omarchy.org/), pane see USB-mälupulgale (kasuta Windowsis [Rufus](https://rufus.ie/), Macis [balenaEtcher](https://etcher.balena.io/) või Linuxis [caligula](https://github.com/ifd3f/caligula)) ja buudi pulgalt.

_Pead BIOS-is Secure Boot ja/või TPM välja lülitama. Pead need välja lülitama, et saaksid Omarchy paigaldada. Need on Microsofti turvasüsteemid, mis on mõeldud Windowsile ja Microsoftiga seotud Linuxi distributsioonidele._

Seejärel vasta seadistusküsimustele ja kinnita need nii:

 ![install-config](images/install-config.webp)

Seejärel vali paigalduseks ketas, istu maha ja vaata paigaldusetendust. Kiireimates tänapäevastes masinates saab see tehtud alla minutiga, aga isegi vanemal arvutil ei tohiks see võtta üle 5 minuti.

 ![install-done](images/install-done.webp)

Nüüd oled Omarchyks valmis!

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Kogu ketta krüptimine ei lase sul käivitamisel Bluetooth-klaviatuurilt parooli sisestada. Nii nagu sa ei saa Bluetooth-klaviatuuri kasutada ka PC BIOS-i sisenemiseks. Sul läheb vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest nagunii palju mõnusam!). Mulle isiklikult meeldib väga [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Paigaldamine teisele omanikule

Kui seadistad masinat kellelegi teisele — pereliikmele, uuele töötajale, ostjale — ei peaks sa isiklikele küsimustele nende eest vastama. Vajuta paigaldaja päris esimesel ekraanil (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub selle asemel võimalust valmistada masin ette teisele omanikule. Süsteem paigaldatakse kohe, aga kogu isiklik seadistus — klaviatuuripaigutus, kasutajanimi, parool — lükkub edasi ajani, mil masin esimest korda käivitub. Ketas on endiselt krüptitud ja parool, mille uus omanik sellel esimesel käivitamisel valib, saab ka krüptimisparooliks. (Masina, mida oled juba kasutanud, saab üle anda ka ilma uuesti paigaldamata — vt [arvuti lähtestamine](48-security.md).)

### Järelevalveta paigaldused

ISO saab paigaldada ka täiesti iseseisvalt — ilma klaviatuuri ja viisardita — kui sellele antakse seadistus teisel kettal. Nii tasub Omarchyt käsitleda VM-ide ja masinapargi masinate baaskujutisena. Vt [järelevalveta paigaldused](51-unattended-installs.md).

### Krüptimine

Omarchy paigaldatakse alati krüptimisega. See on turvaline ja vastutustundlik valik iga arvuti puhul, mis võib kaduda või mille võivad varastada. Sa ei taha, et keegi, kellel on sinu riistvarale juurdepääs, saaks sinu andmetele ligi!

Masina puhul, mis peab käivituma nii, et keegi pole kohal kettaparooli sisestamas, näiteks kaugmasin või masin, mille oled agendile üle andnud, lülita selle asemel sisse [Paroolita sisselogimine](48-security.md#passwordless-login).

### Keel

Omarchy räägib 50 keelt — sama valikut nagu omarchy.org — ja vaikekeel on inglise keel. Vahetamiseks ava Omarchy menüü ja mine _Seadistus > Piirkond > Keel_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ning iga rakendus, mille pärast seda avad, järgib seda samuti. Juba avatud rakendused vahetavad keelt, kui need taaskäivitad.

Keele säilitamiseks, aga kuupäevade, kellaaegade, arvude, raha, ühikute ja paberiformaatide kirjutamiseks nii, nagu teine piirkond seda teeb (näiteks inglise keel Euroopa kuupäevade ja 24-tunnise kellaga), vali piirkond jaotises _Seadistus > Piirkond > Vormingud_, kus iga valiku juures näidatakse näidist, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Sama nagu keel_ läheb tagasi keele enda vormingute juurde. Nagu keelevahetuski, jõuab see rakendusteni, mille pärast seda avad.

Omarchyl on kaks väljaannet. Hiina väljaandel on Omarchy Hiina peegliserverid ja rakendused, mis Mandri-Hiinas blokeeritud rakenduste asemel töötavad, koos nende kiirklahvidega; globaalne väljaanne on kõik muu. Paigaldaja valib Hiina väljaande Mandri-Hiina ajavööndi järgi. Vahetamiseks vali _Seadistus > Piirkond > Väljaanne_ alt _Hiina_ või _Globaalne_ või käivita `omarchy region set cn` või `omarchy region set global`. See lisab kohe väljaande rakendused ja kiirklahvid ning värskendab süsteemi selle peegliserveritest; arendustööriistad nagu npm, pip ja Go järgivad pärast järgmist taaskäivitust.

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on valmis aitama, [kogukonna Discordi](https://omarchy.org/discord) _#omarchy-help_ kanalil.
