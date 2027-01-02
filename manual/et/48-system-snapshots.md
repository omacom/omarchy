# Süsteemi hetktõmmised

Hetktõmmis on sinu süsteemi salvestatud koopia, millelt sa saad uuesti käivituda, kui midagi katki läheb. Omarchy teeb ühe automaatselt enne iga uuendust, nii et halb uuendus ei ole kunagi rohkem kui ühe taaskäivituse kaugusel selle tühistamisest. Sa saad oma hetktõmmise igal ajal teha käsuga `omarchy snapshot create`.

Hetktõmmis hõlmab süsteemi, mitte sinu enda faile. See toob tagasi juurfailisüsteemi, kus elavad operatsioonisüsteem ja selle paketid, kuid mitte `/home` kataloogi. Nii et see on lahendus katkise süsteemiuuenduse jaoks, mitte viis kaotatud isiklike failide taastamiseks. Nende jaoks vajad sa omaenda varukoopiat: vaata [hetktõmmised ei ole varukoopiad](#snapshots-are-not-backups).

## Milline alglaadur sul on?

Alglaadur on väike programm, mis käivitab Omarchy, kui masin sisse lülitub, ja seal loetletakse ka hetktõmmised käivitamisel. Omarchy kasutab ühte kahest ja sammud erinevad. Käivita `omarchy boot backend`, et näha, milline sul on:

| Mida see kuvab | Sul on | Kus seda leidub |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Uued UEFI paigaldused |
| `limine` | Limine | Vanemad paigaldused, BIOS-i masinad ja Inteli Macid |

## systemd-booti puhul

1. **Käivita hetktõmmis.** Vali Omarchy menüüs (`Super + Space`) _System > Snapshots_ ja vali hetktõmmis, millelt soovid käivituda. Masin taaskäivitub sellesse üheks korraks. Kui süsteem ei käivitu nii kaugele, hoia masina käivitumisel all `Space` klahvi, et näha käivitusmenüüd, kus iga hetktõmmis on loetletud uusimast vanimani koos selle Omarchy versiooni ja kuupäevaga.
2. **Proovi seda.** Hetktõmmis käivitub nii, et selle peal on ajutine kiht, nii et sa saad seda tavapäraselt kasutada, kuid kõik, mida sa muudad, on järgmisel taaskäivitusel kadunud.
3. **Tee see oma süsteemiks.** Klõpsa teavitust, mis ilmub sisselogimisel, vali _System > Snapshots > Restore This Snapshot_ või käivita `omarchy snapshot restore`. Taastamine toimub masina taaskäivitumise ajal.

Süsteem, nagu see oli enne taastamist, jääb käivitusmenüüsse nimega _Before restore_ ja `omarchy snapshot restore backup` paneb selle tagasi.

Terminalist:

| Käsk | Mida see teeb |
| --- | --- |
| `omarchy snapshot list` | Loetleb hetktõmmised, millelt sa saad käivituda |
| `omarchy snapshot boot 12` | Taaskäivitub üheks korraks hetktõmmisesse 12 |
| `omarchy snapshot restore 12` | Teeb hetktõmmisest 12 järgmisel taaskäivitusel süsteemi |
| `omarchy snapshot restore --cancel` | Võimaldab sul enne seda taaskäivitust meelt muuta |

## Limine'i puhul

1. **Ava käivitusmenüü.** See jääb vaikimisi peidetuks, nii et vajuta kohe, kui Limine käivitub, suvalist klahvi, et see esile tuua.
2. **Käivita hetktõmmis.** Vali hetktõmmis, millelt soovid käivituda, kuupäeva ja versiooni põhjal. Hetktõmmise tegemise ajal kehtinud Omarchy versioon on näidatud vasakus alanurgas.

   ![Limine käivitusmenüü Omarchy all olevate kuupäevaga hetktõmmiste loendiga](images/snapshots-bootloader.webp)

3. **Tee see oma süsteemiks.** Kui oled sisse loginud, ilmub teavitus, mis ütleb sulle, et oled käivitatavas hetktõmmises. Klõpsa seda taastamise alustamiseks või käivita `omarchy snapshot restore`.

   ![Teavitus, mis ütleb, et oled hetktõmmises ja peaksid selle enne taaskäivitust taastama](images/snapshots-restore.webp)

Limine'i paigaldus läheb üle systemd-bootile, kui käivitad _Setup > Security > Secure Boot_ (vaata [Secure Boot](49-security.md#secure-boot)). Seda liigutust ei saa tagasi võtta ja see kustutab enne seda tehtud hetktõmmised, nii et veendu kõigepealt, et sa ei vaja ühtegi neist.

## Mida taastamine ei puuduta

Kuna `/home` kataloogi tagasi ei keerata, võivad kaks asja sind pärast taastamist üllatada:

- **Sinu `~/.config` kataloog säilitatakse sellisena, nagu see on.** Kui keerad tagasi teegi või rakenduse varasema versiooni juurde, mis salvestab oma konfiguratsioonifailid uuemas vormingus, pead sa selle käsitsi korda ajama.
- **Ka Omarchy kirje selle kohta, millised migratsioonid on käivitatud, säilitatakse.** See asub sinu kodukataloogis, nii et pärast hetktõmmise tegemist käivitatud migratsioonid jäävad tehtuks märgituks, kuigi muudatused, mida need juurfailisüsteemis tegid, on tagasi keeratud, ja järgmine `omarchy update` ei käivita neid uuesti. Nii et kui sa pärast taastamist uuesti uuendad ja midagi, mille varasem uuendus oli paika pannud, on endiselt puudu, on see tõenäoline põhjus.

## Hetktõmmised ei ole varukoopiad

Hetktõmmised kaitsevad süsteemi, mitte sinu tööd. Need ei sisalda sinu kodukataloogi ja need asuvad samal kettal kui kõik muu, nii et need ei saa tagasi tuua faili, mille sa kustutasid, ja need kaovad, kui ketas üles ütleb või sülearvuti varastatakse. Omarchy ei varunda sinu faile sinu eest. Sa pead valima viisi ja selle seadistama.

Asjad, mida tasub hoida, on kõik sinu kodukataloogis: sinu dokumendid, pildid ja projektid, sinu seaded `~/.config` kataloogis ja sinu võtmed `~/.ssh` kataloogis. Kolm lihtsat viisi teise koopia hoidmiseks:

- **Sünkrooni pilve.** Paigalda Dropbox valikuga _Install > Service > Dropbox_ ja hoia oma dokumente selle kaustas. Vaata [kommertsrakendused ja teenused](22-commercial-apps-services.md).
- **Kopeeri välisele kettale.** Ühenda see ja vaata rakenduses Files, kuhu see ilmub. Kui selle ühenduskohaks on `/run/media/$USER/Backup`, käivita `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Hilisemad käivitamised kopeerivad muudetud failid ja jätavad alles failid, mille oled sülearvutist kustutanud. Kasuta krüpteeritud ketast, kui kopeerid tundlikke faile, näiteks SSH võtmeid.
- **Kopeeri teise masinasse.** Sama `rsync` töötab üle SSH: `rsync -a ~/Work/ nas:Work/`. Kausta jaoks, mida soovid töötamise ajal pidevalt peegeldada, vaata `rsw` jaotises [kestafunktsioonid](28-shell-functions.md).

Kood on kõige turvalisem, kui see on lükatud git remote'i. Millised seadete failid on sinu omad hoidmiseks, vaata [dotfiles](44-dotfiles.md).

Ükskõik mille sa valid, varukoopia, mis asub sülearvutiga samas kotis, katab ainult poole sellest, mis võib valesti minna.
