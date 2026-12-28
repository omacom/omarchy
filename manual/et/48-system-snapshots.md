# Süsteemi hetktõmmised

Hetktõmmis on teie süsteemi salvestatud koopia, millesse saate tagasi käivituda, kui midagi katki läheb. Omarchy teeb ühe automaatselt enne iga värskendust, nii et halva värskenduse tagasivõtmine ei ole kunagi kaugemal kui üks taaskäivitus. Saate oma igal ajal teha käsuga `omarchy snapshot create`.

Hetktõmmis hõlmab süsteemi, mitte teie enda faile. See toob tagasi juurfailisüsteemi, kus elavad operatsioonisüsteem ja selle paketid, kuid mitte `/home`. Nii et see on parandus katkise süsteemivärskenduse jaoks, mitte viis kaotatud isiklike failide taastamiseks. Nende jaoks vajate oma varukoopiat: vt [hetktõmmised ei ole varukoopiad](#snapshots-are-not-backups).

## Milline alglaadur teil on?

Alglaadur on väike programm, mis käivitab Omarchy, kui masin sisse lülitub, ja seal loetletakse ka hetktõmmised käivitamisel. Omarchy kasutab ühte kahest ja sammud erinevad. Käivitage `omarchy boot backend`, et näha, kumb teil on:

| Mida see prindib | Teil on | Leidub |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Uued UEFI installid |
| `limine` | Limine | Vanemad installid, BIOS masinad ja Intel Macid |

## systemd-boot korral

1. **Käivitage hetktõmmis.** Valige Omarchy menüüs (`Super + Space`) _System > Snapshots_ ja valige hetktõmmis, millesse soovite käivituda. Masin taaskäivitub sellesse ühe korra. Kui süsteem ei käivitu selleks piisavalt kaugele, hoidke masina käivitumise ajal `Space` all, et näha alglaadimismenüüd, kus iga hetktõmmis on loetletud uusim esimesena koos selle Omarchy versiooni ja kuupäevaga.
2. **Proovige seda.** Hetktõmmis käivitub peal oleva ajutise kihiga, nii et saate seda tavapäraselt kasutada, kuid kõik, mida muudate, kaob järgmisel taaskäivitamisel.
3. **Tehke sellest oma süsteem.** Klõpsake teavitust, mis ilmub sisselogimisel, valige _System > Snapshots > Restore This Snapshot_ või käivitage `omarchy snapshot restore`. Taastamine toimub masina taaskäivitumise ajal.

Süsteem sellisena, nagu see oli enne taastamist, jääb alglaadimismenüüsse nimega _Before restore_ ja `omarchy snapshot restore backup` paneb selle tagasi.

Terminalist:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy snapshot list` | Loetleb hetktõmmised, millesse saate käivituda |
| `omarchy snapshot boot 12` | Taaskäivitub üks kord hetktõmmisesse 12 |
| `omarchy snapshot restore 12` | Teeb hetktõmmisest 12 järgmisel taaskäivitamisel süsteemi |
| `omarchy snapshot restore --cancel` | Muudab meelt enne seda taaskäivitust |

## Limine korral

1. **Avage alglaadimismenüü.** See jääb vaikimisi peidetuks, seega vajutage kohe, kui Limine käivitub, suvalist klahvi, et see esile tuua.
2. **Käivitage hetktõmmis.** Valige hetktõmmis, millesse soovite käivituda, kuupäeva ja versiooni põhjal. Hetktõmmise tegemise aja Omarchy versioon kuvatakse vasakus alanurgas.

![Limine alglaadimismenüü dateeritud hetktõmmiste loendiga Omarchy all](images/snapshots-bootloader.webp)

3. **Tehke sellest oma süsteem.** Kui olete sisse loginud, hüppab üles teavitus, mis ütleb teile, et olete käivitatavas hetktõmmises. Klõpsake seda taastamise alustamiseks või käivitage `omarchy snapshot restore`.

![Teavitus, mis ütleb, et olete hetktõmmises ja peaksite selle enne taaskäivitamist taastama](images/snapshots-restore.webp)

Limine install liigub systemd-boot juurde, kui käivitate _Setup > Security > Secure Boot_ (vt [Secure Boot](49-security.md#secure-boot)). Seda liigutust ei saa tagasi võtta ja see kustutab enne seda tehtud hetktõmmised, seega veenduge esmalt, et te ei vaja ühtegi neist.

## Mida taastamine ei puuduta

Kuna `/home` ei kerita tagasi, võivad kaks asja teid pärast taastamist üllatada:

- **Teie `~/.config` kataloog säilitatakse sellisena, nagu see on.** Kui kerite tagasi teegi või rakenduse varasema versiooni juurde, mis salvestab oma konfiguratsioonifailid uuemas vormingus, peate selle käsitsi korda ajama.
- **Ka Omarchy kirje selle kohta, millised migratsioonid on käivitatud, säilitatakse.** See elab teie kodukataloogis, nii et migratsioonid, mis käivitusid pärast hetktõmmise tegemist, jäävad tehtuks märgituks, kuigi nende juurfailisüsteemis tehtud muudatused on tagasi keritud, ja järgmine `omarchy update` ei käivita neid uuesti. Nii et kui värskendate pärast taastamist uuesti ja midagi, mida varasem värskendus oli seadistanud, on endiselt puudu, on see tõenäoline põhjus.

## Hetktõmmised ei ole varukoopiad

Hetktõmmised kaitsevad süsteemi, mitte teie tööd. Need ei sisalda teie kodukataloogi ja nad elavad samal draivil kui kõik muu, nii et nad ei saa tagasi tuua faili, mille kustutasite, ja nad on kadunud, kui draiv sureb või sülearvuti varastatakse. Omarchy ei varunda teie faile teie eest. Peate valima viisi ja selle seadistama.

Asjad, mida tasub hoida, on kõik teie kodukataloogis: teie dokumendid, pildid ja projektid, teie seaded kaustas `~/.config` ja teie võtmed kaustas `~/.ssh`. Kolm lihtsat viisi teise koopia hoidmiseks:

- **Sünkroonige pilve.** Installige Dropbox valikuga _Install > Service > Dropbox_ ja hoidke oma dokumente selle kaustas. Vt [kommertsrakendused ja teenused](22-commercial-apps-services.md).
- **Kopeerige välisele draivile.** Ühendage see ja kontrollige, kus see Filesis ilmub. Kui see ühendatakse kausta `/run/media/$USER/Backup`, käivitage `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Hilisemad käivitused kopeerivad muudetud faile ja säilitavad faile, mille olete sülearvutist kustutanud. Kasutage krüptitud draivi, kui kopeerite tundlikke faile, näiteks SSH võtmeid.
- **Kopeerige teise masinasse.** Sama `rsync` töötab SSH kaudu: `rsync -a ~/Work/ nas:Work/`. Kausta jaoks, mida soovite töö käigus pidevalt peegeldada, vt `rsw` jaotises [kestafunktsioonid](28-shell-functions.md).

Kood on kõige turvalisem git kaughoidlasse lükatuna. Selle kohta, millised seadete failid on teie omad hoida, vt [dotfiles](44-dotfiles.md).

Ükskõik kumma valite, varukoopia, mis istub sülearvutiga samas kotis, katab ainult poole sellest, mis võib valesti minna.
