# Alustamine

Omarchy installitakse ISO abil. Saad valida täisketta installi, mis võtab üle kogu ketta, või vaba ruumi installi, mis paigutab Omarchy ketta jaotamata ruumi — nii saad topeltkäivituse Windowsi või mõne muu OS-i kõrvale (vt [topeltkäivituse install](50-dual-boot-install.md) — pane tähele, et Windowsis tuleb esmalt BitLocker välja lülitada). Mõlemal juhul on install vaikimisi täielikult krüptitud ja täisketta valik kustutab valitud ketta, seega tee kindlasti varukoopia, enne kui kasutad olemasolevat ketast!

Apple Silicon Macil installid selle asemel macOS-ist, ilma ISO või USB-mälupulgata. Vt [Omarchy Apple Siliconile](44-mac-support.md#omarchy-for-apple-silicon).

[Laadi esmalt alla Omarchy ISO](https://omarchy.org/), pane see USB-mälupulgale (kasuta Windowsis [Rufus](https://rufus.ie/), Macis [balenaEtcher](https://etcher.balena.io/) või Linuxis [caligula](https://github.com/ifd3f/caligula)) ja käivita arvuti pulgalt.

_Pead BIOS-is välja lülitama Secure Boot ja/või TPM. Pead need välja lülitama, et Omarchy installida saaks. Need on Microsofti turvasüsteemid, mis on mõeldud Windowsile ja Microsoftiga seotud Linuxi distributsioonidele._

Seejärel vasta seadistusküsimustele ja kinnita need nii:

 ![install-config](images/install-config.webp)

Seejärel vali installimiseks ketas, istu maha ja vaata installietendust. Kiireimatel tänapäevastel masinatel saab sellega hakkama alla minutiga, kuid isegi vanemal arvutil ei tohiks see võtta kauem kui 5 minutit.

 ![install-done](images/install-done.webp)

Nüüd oled Omarchyks valmis!

### Kasuta juhtmega või 2.4ghz klaviatuuri!

Täisketta krüptimine ei lase sul käivitamisel Bluetooth-klaviatuurilt parooli sisestada. Nii nagu sa ei saa Bluetooth-klaviatuuri kasutada PC-s BIOS-i sisenemiseks. Sul on vaja klaviatuuri, mis kasutab kas 2.4ghz donglit või kaablit (mis on latentsuse poolest nagunii palju parem!). Mulle isiklikult meeldib väga [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installimine teisele omanikule

Kui seadistad masinat kellelegi teisele — pereliikmele, uuele töötajale, ostjale — ei tohiks sa nende eest isiklikele küsimustele vastata. Vajuta installeri kõige esimesel ekraanil (klaviatuuri valik) `Ctrl + C` ja Omarchy pakub selle asemel võimalust valmistada masin ette teisele omanikule. Süsteem installitakse kohe, kuid kogu isiklik seadistus — klaviatuuripaigutus, kasutajanimi, parool — lükatakse edasi ajani, mil masin esimest korda käivitub. Ketas on endiselt vaikimisi krüptitud ja parool, mille uus omanik sellel esimesel käivitamisel valib, saab ka krüptimisparooliks. (Masina, mida oled juba kasutanud, saab üle anda ka ilma uuesti installimata — vt [arvuti lähtestamine](48-security.md).)

### Järelevalveta installid

ISO saab installida ka täiesti iseseisvalt — ilma klaviatuuri ja viisardita — kui sellele antakse seadistus teisel kettal. Nii tasub Omarchyt käsitleda VM-ide ja masinaparkide baaskujutisena. Vt [järelevalveta installid](51-unattended-installs.md).

### Krüptimine

Omarchy installitakse alati krüptimisega. See on turvaline ja vastutustundlik valik iga arvuti puhul, mis võib kaduda või varastatud saada. Sa ei taha, et keegi, kellel on juurdepääs sinu riistvarale, saaks ligi sinu andmetele!

Masina puhul, mis peab käivituma nii, et keegi pole kohal kettaparooli sisestamas, näiteks kaugmasin või masin, mille oled agendile üle andnud, lülita selle asemel sisse [Paroolita sisselogimine](48-security.md#passwordless-login).

### Keel

Omarchy räägib 50 keelt — sama valikut nagu omarchy.org — ja vaikekeel on inglise keel. Vahetamiseks ava Omarchy menüü ja mine _Setup > Region > Language_ või käivita terminalis `omarchy language <code>` (`omarchy language list` näitab koode). Menüü, töölaud ja Omarchy enda teavitused vahetavad keelt kohe ning iga rakendus, mille pärast seda avad, järgib seda samuti. Juba avatud rakendused vahetavad keelt, kui need taaskäivitad.

Et keel alles jätta, kuid kirjutada kuupäevi, kellaaegu, numbreid, raha, ühikuid ja paberiformaate nii, nagu seda tehakse mõnes muus piirkonnas (näiteks inglise keel koos Euroopa kuupäevade ja 24-tunnise kellaga), vali jaotises _Setup > Region > Formats_ piirkond, kus iga valiku juures näidatakse näidist, või käivita `omarchy region formats <code>` (`omarchy region formats list` näitab koode). _Same as language_ viib tagasi keele enda vormingute juurde. Nagu keelevahetuski, jõuab see rakendusteni, mille pärast seda avad.

Omarchy on kahes väljaandes. Hiina väljaandes on Omarchy Hiina peegliserverid ja rakendused, mis töötavad Mandri-Hiinas blokeeritute asemel, koos nende kiirklahvidega; globaalne väljaanne on kõik muu. Installer valib Hiina väljaande Mandri-Hiina ajavööndi põhjal. Vahetamiseks vali jaotises _Setup > Region > Edition_ _China_ või _Global_ või käivita `omarchy region set cn` või `omarchy region set global`. See lisab väljaande rakendused ja kiirklahvid ning uuendab süsteemi selle peegliserveritest kohe; arendustööriistad, nagu npm, pip ja Go, järgivad seda pärast järgmist taaskäivitust.

### Abi, kui jääd hätta

Kui jääd hätta, leiad tavaliselt kellegi, kes on valmis aitama, [kogukonna Discordi](https://omarchy.org/discord) kanalil _#omarchy-help_.
