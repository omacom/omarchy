# Uuendused

Omarchy ja sinu paketid hoitakse ajakohasena Omarchy menüüs valiku _Uuendus > Omarchy_ kaudu (`Super + Space`).

Omarchy ise installitakse tavaliste pacman pakettidena [Omarchy pakettide hoidlast](https://github.com/omacom-io/omarchy-pkgs), nii et uuendus installib [Omarchy uusima väljalaske](https://github.com/omacom/omarchy/releases), käivitab kõik ootel migratsioonid, et sinu süsteem uusimaga sünkrooni viia, ja uuendab kõik süsteemipaketid [Omarchy Arch Mirrorist](https://github.com/omacom-io/omarchy-mirror) ja [AURist](https://aur.archlinux.org/) (kui oled installinud mõne AUR paketi).

Kui uued väljalasked ilmuvad, ilmub sinu kella paremale poole ringnoole ikoon. Klõpsa seda ja uuendusprotsess algab.

![update-available](images/update-available.webp)

### Neli kanalit

Omarchyt uuendatakse nelja kanali kaudu: stable, RC, edge ja dev. Uued installid alustavad stable kanalil (Apple Siliconil edge kanalil, kus saad valiku _Uuendus > Kanal_ all valida stable kanali), mis järgib [ametlikke väljalaskeid](https://github.com/omacom/omarchy/releases/) ning ka [stabiilset Omarchy Arch Mirrorit](https://github.com/omacom-io/omarchy-mirror), mis on uusimast ühe kuu võrra maas, et saaksime kinni püüda kõik uued ühildumatused, mis nõuavad konfiguratsioonimuudatusi, enne kui need inimestele probleeme tekitavad.

Aga kui soovid aidata neid võimalikke probleeme märgata, võid kasutada edge kanalit. See hoiab sinu Omarchy paketid uusimate arendusjärkudega kursis ja laseb sul uuendada uusimatele Arch pakettidele kohe, kui need saadaval on. Tee seda ainult siis, kui oled Linuxiga kogenud ja tead, kuidas probleemidega süsteemi taastada.

Enne iga uut suurt väljalaset teeme lõpliku kontrolli RC kanali abil. Kui oled huvitatud lõpliku lihvi andmise aitamisest, tule Discordis kanalile #omarchy-release-candidates.

Lõpuks on olemas dev kanal, mis seob Omarchy otse lähtekoodi git väljavõttega asukohas `~/omarchy`, kombineerituna edge pakettidega. Kasuta seda kanalit ainult siis, kui oled kogenud Linuxi kasutaja, töötad otse Omarchy kallal ja oled valmis katkestusi taluma.

Kanalite vahel saad vahetada Omarchy menüüs valikuga _Uuendus > Kanal_ (või terminalis käsuga `omarchy channel set <stable|rc|edge|dev>`, käsuga `omarchy channel current` näed, kus sa oled).

### Tuumade vahetamine

Omarchy käivitub oma `linux-omarchy` tuumaga, aga selle kõrvale võid installituna hoida ka teisi, näiteks Arch tavalist `linux` tuuma või katsetatavat eksperimentaalset järku. Kui neid on rohkem kui üks, loetleb Omarchy menüüs valik _Uuendus > Tuum_ need üles ja paneb vaikevalikuna käivituva juurde linnukese. Vali teine, sisesta üks kord oma parool ja see käivitub pärast järgmist taaskäivitust. Teised tuumad jäävad alglaadimismenüüsse, nii et saad ikka käsitsi ühe valida, kui uus vaikevalik sulle probleeme tekitab. Terminalis näitab `omarchy kernel` praegust vaikevalikut, `omarchy kernel list` näitab, mis on installitud, ja `omarchy kernel set <kernel>` vahetab seda.

### Püsivara uuendused

Sinu paketid pole ainsad asjad, mis vananevad. Paljud sülearvutid ja välisseadmed edastavad BIOSi, SSD ja doki püsivara Linux Vendor Firmware Service'i kaudu ning Omarchy menüüs valik _Uuendus > Püsivara_ toob ja installib kõik, mis sinu riistvara ootab. Esimesel käivitamisel installib see `fwupd`. Suurt osa püsivara saab kirjutada ainult taaskäivituse ajal, nii et ära imesta, kui sul palutakse see teha.

Kui sul on vaja muuta mõnda sätet BIOSis endas, hoia süsteemimenüüs (`Super + Escape`) all klahvi `Alt` ja _Taaskäivita_ muutub valikuks _Taaskäivita BIOS-i_, mis taaskäivitub otse püsivara seadistusse, ilma et peaksid käivitamisel õiget klahvi püüdma. Terminalist on see `omarchy system firmware`.

### Hoiatus otseste pacman/yay uuenduste kohta

Kui tunned Archi juba, võib sul tekkida kiusatus käivitada lihtsalt ise `pacman -Syu` või `yay -Syu`, aga kui sa seda teed, jäävad sul vahele hetktõmmis, migratsioonid ja konfiguratsiooniuuendused, mida Omarchy koos uute pakettidega käivitab. Seetõttu peatab Omarchy tegelikult otsese süsteemiuuenduse ja suunab su selle asemel kasutama käsku `omarchy update`. (Kui sa tõesti tead, mida teed, ütleb valvur sulle, kuidas seda ühe tehingu puhul eirata.)

### Vigaste uuenduste tagasivõtmine

Kui sul tekib pärast uuendamist kunagi probleem, saad oma süsteemi tagasi pöörata uuenduse eel tehtud hetktõmmise juurde. Uute installide puhul vali Omarchy menüüs _Süsteem > Hetktõmmised_ või hoia masina käivitumisel all klahvi `Space` ja vali uuenduse eelne hetktõmmis. Vanemate installide puhul, mis käivituvad Limine'iga, vajuta Limine käivitumisel suvalist klahvi ja vali hetktõmmis sealt. Vaata [süsteemi hetktõmmised](47-system-snapshots.md), et hetktõmmisest taas oma süsteem teha.

![bootloader](images/bootloader.webp)

Kui sinu konfiguratsioonifailid on kuidagi rikutud, saad ka terminalis käsuga `omarchy reinstall` teha Omarchy uuestiinstalli. See installib uuesti kõik Omarchy vaikepaketid, paneb su stable kanalile (Apple Siliconil edge kanalile), viib iga liiga uue paketi madalamale versioonile ja lähtestab kõik konfiguratsioonifailid. Pane tähele, et see kirjutab üle kõik sinu tehtud kasutaja konfiguratsioonimuudatused Omarchy vaikeväärtustes!
