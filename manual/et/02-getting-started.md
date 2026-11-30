# Alustamine

Omarchy paigaldatakse ISO abil. Saad valida täisketta paigalduse, mis võtab üle kogu ketta, või vaba ruumi paigalduse, mis paigutab Omarchy kettal eraldamata ruumi — nii saadki kahekordselt alglaadida Windowsi või mõne muu OS-i kõrvale (vt [kahekordse alglaadimisega paigaldus](50-dual-boot-install.md) — pea meeles, et pead Windowsis esmalt BitLockeri välja lülitama). Mõlemal juhul on paigaldus vaikimisi täielikult krüpteeritud ja täisketta valik kustutab valitud ketta, nii et tee olemasoleva ketta kasutamisel kindlasti enne varukoopia!

Apple Silicon Macil paigaldad selle hoopis macOS-ist, ilma ISO või USB-mälupulgata. Vt [Omarchy Apple Siliconile](44-mac-support.md#omarchy-for-apple-silicon).

[Laadi Omarchy ISO alla](https://omarchy.org/) esmalt, pane see USB-mälupulgale (kasuta Windowsis [Rufus](https://rufus.ie/), Macis [balenaEtcher](https://etcher.balena.io/) või Linuxis [caligula](https://github.com/ifd3f/caligula)) ja käivita arvuti pulgalt.

_Peate BIOS-is Secure Booti ja/või TPM-i välja lülitama. Peate need välja lülitama, et saaksite Omarchy paigaldada. Need on Microsofti turvasüsteemid, mis on mõeldud Windowsi ja Microsoftiga seotud Linuxi distributsioonide jaoks._

Seejärel vasta konfiguratsiooniküsimustele ja kinnita need nii:

 ![install-config](images/install-config.webp)

Seejärel vali paigaldamiseks ketas, istu mugavalt ja vaata paigalduse vaatemängu. Kiireimatel tänapäevastel masinatel saab see valmis alla minutiga, kuid isegi vanemal arvutil ei tohiks see võtta rohkem kui 5 minutit.

 ![install-done](images/install-done.webp)

Nüüd oled Omarchyks valmis!

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Täisketta krüpteerimine ei luba sul käivitamisel Bluetooth-klaviatuurilt parooli sisestada. Nii nagu sa ei saa Bluetooth-klaviatuuri kasutada PC-l BIOS-i sisenemiseks. Sul on vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest niikuinii palju parem!). Mulle endale meeldib väga [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Paigaldamine teisele omanikule

Kui seadistad masinat kellelegi teisele — pereliikmele, uuele töötajale, ostjale — ei peaks sa nende isiklikele küsimustele nende eest vastama. Vajuta paigaldaja kõige esimesel ekraanil (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub selle asemel võimalust valmistada masin ette teisele omanikule. Süsteem paigaldatakse kohe, kuid kogu isiklik seadistus — klaviatuuripaigutus, kasutajanimi, parool — lükkub edasi ajani, mil masin esimest korda käivitub. Ketas on endiselt vaikimisi krüpteeritud ja parool, mille uus omanik sellel esimesel käivitamisel valib, saab ka krüpteerimisparooliks. (Juba kasutatud masina saab ka ilma uuesti paigaldamata üle anda — vt [arvuti lähtestamine](48-security.md).)

### Järelevalveta paigaldused

ISO saab ka täiesti iseseisvalt paigaldada — ilma klaviatuurita, ilma viisardita — kui sellele antakse konfiguratsioon teisel kettal. Nii tulebki Omarchyt käsitleda VM-ide ja masinaparkide põhikujutisena. Vt [järelevalveta paigaldused](51-unattended-installs.md).

### Krüpteerimine

Omarchy paigaldatakse alati krüpteerimisega. See on turvaline ja vastutustundlik valik iga arvuti puhul, mis võib kaduma minna või varastatud saada. Sa ei taha, et keegi, kellel on juurdepääs sinu riistvarale, saaks ligi sinu andmetele!

Masina puhul, mis peab käivituma nii, et keegi pole kohal kettaparooli sisestamas, näiteks kaugmasin või masin, mille oled agendile üle andnud, lülita selle asemel sisse [Paroolita sisselogimine](48-security.md#passwordless-login).

### Keel

Omarchy räägib 50 keelt — sama komplekt mis omarchy.org — ja vaikekeel on inglise keel. Vahetamiseks ava Omarchy menüü ja mine _Seadistus > Piirkond > Keel_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ja iga rakendus, mille sa pärast avad, järgib seda samuti. Juba avatud rakendused vahetuvad, kui sa need taaskäivitad.

Et keel alles jätta, aga kirjutada kuupäevi, kellaaegu, numbreid, raha, ühikuid ja paberiformaate nii, nagu mõni teine piirkond seda teeb (näiteks inglise keel Euroopa kuupäevade ja 24-tunnise kellaga), vali piirkond _Seadistus > Piirkond > Vormingud_ alt, kus iga valiku juures on näidis, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Sama mis keel_ läheb tagasi keele enda vormingute juurde. Nagu keelevahetuski, jõuab see rakendusteni, mille sa pärast avad.

Omarchy tuleb kahes väljaandes. Hiina väljaandes on Omarchy Hiina peegliserverid ja rakendused, mis Mandri-Hiinas blokeeritud rakenduste asemel töötavad, koos nende kiirklahvidega; globaalne väljaanne on kõik muu. Paigaldaja valib Hiina väljaande Mandri-Hiina ajavööndi põhjal. Vahetamiseks vali _Seadistus > Piirkond > Väljaanne_ alt _Hiina_ või _Globaalne_ või käivita `omarchy region set cn` või `omarchy region set global`. See lisab väljaande rakendused ja kiirklahvid ning uuendab süsteemi selle peegliserveritest kohe; arendajatööriistad nagu npm, pip ja Go järgivad pärast sinu järgmist taaskäivitust. Apple Siliconil tulevad Asahi paketid endiselt GitHubist, nii et seal uuendamiseks peab GitHub olema kättesaadav.

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on nõus aitama, [kogukonna Discordi](https://omarchy.org/discord) _#omarchy-help_ kanalis.
