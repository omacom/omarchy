# Ekraanipildid ja salvestamine

Kõik, mida saad ekraanilt haarata, ripub `Print Screen` klahvi küljes. Üks klahv üksi teeb pildi ja modifikaatorid teevad salvestuse, värvi või piirkonna sees oleva teksti. Kui su klaviatuuril pole üldse `Print Screen` klahvi, teeb `Super + Ctrl + Alt + C` sama ekraanipildi ja `Super + Ctrl + C` avab kogu komplekti menüüna.

| Kiirklahv | Funktsioon |
| ------ | -------- |
| `Print Screen` | Ekraanipilt |
| `Super + Ctrl + Alt + C` | Ekraanipilt |
| `Alt + Print Screen` | Ekraanisalvestus (või peata see, mis käib) |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (uuesti vajutades peatad) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Ekstrakti tekst piirkonnast |
| `Super + Ctrl + C` | Jäädvustamise menüü |
| `Super + Ctrl + .` | Transkoodi pilt või video |

## Ekraanipildid

Vajuta `Print Screen` (või `Super + Ctrl + Alt + C`) ja Omasnap, Omarchy ekraanipilditööriist, jäädvustab fookuses monitori enne, kui selle ülekate ilmub, nii et sihtimise ajal ei nihku midagi su all paigast. Lohista vabakujuline piirkond, klõpsa aknal, et see jäädvustada, või klõpsa tühjal alal, et jäädvustada kogu monitor. Keritava piirkonna jäädvustamiseks vajuta enne joonistamist `S`. Muutsid meelt? Vajuta sama klahvi uuesti, et Omasnap sulgeda.

Pärast ala valimist salvestab Omasnap jäädvustuse, kopeerib selle lõikepuhvrisse ja näitab selle pisipildiga teavitust, nagu salvestatud ekraanisalvestuski teeb. Vali Open, et vaadata salvestatud pilti oma pildivaatajas, või Edit, et seda annoteerida.

Annotatsiooniredaktor oskab joonistada nooli, jooni, kujundeid, esiletõste ja nummerdatud tähiseid, lisada teksti ja turvalisi redaktsioone. See oskab ka pilti kärpida või sellest osa välja lõigata, selle teksti ekstraktida ja tausta lisada. Redaktoris vajuta `Return`, et valmis PNG kopeerida ja salvestada, `Ctrl + C`, et see ilma salvestamata kopeerida, või `Ctrl + S`, et see ilma kopeerimata salvestada.

Salvestatud ekraanipildid jõuavad vaikimisi kausta `~/Pictures/Screenshots` nimega nagu `screenshot-2026-08-13_14-22-05-firefox.png`. Teise kausta kasutamiseks sea keskkonnamuutuja `OMASNAP_SCREENSHOT_DIR`. Vaata [KKK-st](51-faq.md), kuhu keskkonnamuutujaid panna. Omasnap loob kausta, kui salvestab esimese pildi. Automaatse salvestamise keelamiseks sea failis `~/.config/omasnap/omasnap.conf` väärtus `[output] autosave = false`; jäädvustused ainult kopeeritakse ja neid näidatakse seejärel 7 sekundit eelvaates, mille saad selle kinnitusnupu või `Ctrl + P` abil ekraanile jätta.

Terminalist avab `omarchy screenshot` sama ülekatte ja saad valida selle algrežiimi: `omarchy capture screenshot region`, `windows`, `fullscreen` või `scroll`. Teine argument `copy` või `save` saadab pildi otse sellesse sihtkohta. Enne väljundit redigeerimiseks kasuta täisekraaniredaktori jaoks `omarchy screenshot --editor=overlay` või eraldi akna jaoks `omarchy screenshot --editor=window`.

### Valija juhtimine klaviatuuriga

Kui valik on üleval, ei pea sa üldse hiirt kasutama:

| Klahv | Funktsioon |
| --- | -------- |
| `S` | Lülita keritava piirkonna režiimi |
| `Super + Arrow keys` | Liigu aknarežiimis aknade vahel |
| `Return` | Jäädvusta esiletõstetud aken |
| `Ctrl + A` | Jäädvusta kogu fookuses monitor |
| `R` | Taasta selles sessioonis viimati joonistatud piirkond |
| `Esc` | Sulge Omasnap |

Need seosed on olemas ainult siis, kui Omasnap on avatud, nii et need ei saa sinu enda konfiguratsioonis millegagi kokku põrgata.

## Ekraanisalvestus

`Alt + Print Screen` avab _Trigger > Capture > Screenrecord_, mis küsib, mida soovid heliribale: heli pole, töölaua heli, töölaud koos mikrofoniga või töölaud koos mikrofoni ja veebikaameraga. Viimane ilmub ainult siis, kui sul on kaamera tegelikult ühendatud. Vali üks ja Omarchy salvestusvalija laseb sul lohistada piirkonna või klõpsata aknal või monitoril. Menüü vahele jätmiseks ja kohe ilma helita salvestamiseks vajuta `Super + Shift + Ctrl + Alt + C`.

Tulemuseks on MP4 kaustas `~/Videos` nimega `screenrecording-2026-08-13_14-22-05.mp4`. Selle muutmiseks sea `OMARCHY_SCREENRECORD_DIR`, kuid pane tähele, et erinevalt ekraanipiltide kaustast peab see juba olemas olema, muidu salvestus keeldub käivitumast.

Salvestus töötab gpu-screen-recorderiga, mis kodeerib GPU peal 60fps juures ja langeb vajaduse korral CPU peale tagasi. Kõik, mis on suurem kui 4K, salvestatakse 4K-s, nii et fail mängib kõikjal. GPU-del, mida see ei toeta, näiteks Apple Siliconi omadel, salvestab Omarchy selle asemel wf-recorderiga.

Salvestamise ajal ilmub ülemisele ribale väike indikaator. Klõpsa sellel, et peatada. Saad peatada ka uuesti `Alt + Print Screen` vajutades või kirje _Stop Screenrecording_ kaudu kohas _Trigger > Capture > Screenrecord_, mis ilmub ainult siis, kui midagi tegelikult salvestatakse.

Peatamine teeb enne faili üleandmist pisut koristustööd: esimene kaader kärbitakse ära ja kui heli on olemas, ühtlustatakse selle valjus (kuni -14 LUFS) ja vaigistatakse plõks päris alguses. Seejärel ilmub salvestuse pisipildiga teavitus. Vali _Open_, et mängida faili Omaview's, või _Cut_, et seda Omacutis kärpida.

### Nähtavad kiirklahvid

Teed ekraanisalvestuse videot? Lülita sisse _Trigger > Toggle > Visible Hotkeys On_ (või käivita `omarchy toggle visible-hotkeys`) ja iga kiirklahv, mida vajutad, ilmub ekraanile klahvide reana. Näidatakse ainult kombinatsioone koos `Super`, `Ctrl` või `Alt` klahviga, mitte kunagi seda, mida sa trükid, nii et parool salvestusse ei satu. _Visible Hotkeys Off_ samas kohas lülitab selle uuesti välja.

### Veebikaamera ülekate

Kui salvestad veebikaameraga, ilmub kaamera kinnitatud, kärbitud portreeaknana selle paremas alanurgas, mida salvestad. Kui see istub millegi peal, mida vajad, muuda selle suurust käigu pealt:

| Kiirklahv | Funktsioon |
| ------ | -------- |
| `Super + Alt + [` | Tee veebikaamera ülekate väiksemaks |
| `Super + Alt + ]` | Tee veebikaamera ülekate suuremaks |

Suurusi on kolm (väike, keskmine ja suur) ja kiirklahvid astuvad nende vahel. Keskmine on vaikimisi. Need on salvestuse suhtes proportsionaalsed, nii et kaamera võtab kaadrist sama osa, kas salvestad 1080p monitori või 6K oma. Ja kui salvestasid terve ekraani asemel piirkonna, ankurdub ülekate selle piirkonna nurka, mitte monitori omasse, nii et see jääb pildi sisse.

Saad seda ka otse kutsuda käsuga `omarchy capture webcam resize small` või `reset`, et minna tagasi keskmise juurde.

## Ekraani jagamine kõnes

Kui vajutad videokõnes jagamisnuppu, olgu see Google Meetis, Zoomis, Teamsis või Slackis brauseris või veebirakendusena, avab Omarchy oma valija ja küsib, mida teine pool peaks nägema. See järgib sinu teemat ja näitab iga valiku eelvaadet.

1. Alusta kõnest jagamist samamoodi nagu igas teises süsteemis.
2. Vali, mida jagada: üks su ekraanidest (see on vahekaart, millel valija avaneb), üks aken või piirkond, mille välja lohistad.
3. Klõpsa eelvaatel. Ühest klõpsust piisab.

Peata jagamine kõnest endast.

Sama valija tuleb ette iga teise rakenduse puhul, mis palub sinu ekraani jäädvustada.

## Tekst, QR-koodid ja värvid

`Super + Ctrl + Print Screen` valib piirkonna ja paneb selles oleva teksti lõikepuhvrisse. Seda käsitletakse [teksti ekstraktimises](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ teeb sama triki QR-koodidega. Vali piirkond, milles kood on, ja dekodeeritud väärtus läheb lõikepuhvrisse. See otsib ainult QR-koode, mitte teisi vöötkoode.

Dekodeeritud väärtus läheb lõikepuhvrisse ja mitte kuskile mujale. Seda ei prindita, see pole teavituses ja see ei jää [lõikepuhvri ajalukku](11-unified-clipboard-history.md#clipboard-history) pidama. QR-koodid kannavad rutiinselt saladusi, nagu kahefaktorilise autentimise seadistuskood, ja sa ei taha seda logisse. Kleepimine töötab endiselt hästi.

`Super + Print Screen` (või _Trigger > Capture > Color_) muudab kursori pipetiks. Klõpsa ükskõik mille peal ekraanil ja värv jõuab lõikepuhvrisse. Väljumiseks ilma valimata vajuta kiirklahvi uuesti.

## Transkodeerimine enne jagamist

4K ekraanisalvestus või töötlemata HEIC sinu telefonist on sageli lihtsalt saatmiseks liiga suur. `Super + Ctrl + .` (või _Trigger > Transcode_) parandab selle. See pakub sulle hägusa failivalija kaustade `~/Pictures` ja `~/Videos` kohal ning küsib seejärel vormingut ja suurust.

Pildid lähevad jpg või png vormingusse kõrge, keskmise või madalana, mis piiravad laiuse vastavalt 3160, 2160 ja 1080 pikslini. Videod lähevad mp4 või animeeritud gif vormingusse 4k, 1080p või 720p juures. Teisendatud fail kirjutatakse originaali kõrvale koos eraldusvõimega nimes (`demo-1080p.mp4`) ja tee kopeeritakse lõikepuhvrisse faili URI-na, nii et saad selle otse rakendusse kleepida, mis võtab vastu failide lohistamist.

See töötab ka terminalist, kui tead juba, mida soovid: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. On ka `omarchy transcode ascii`, mis muudab pildi ASCII kunstiks. See on peamiselt [brändingu](42-branding.md) jaoks.

### Suurendamine ja transkribeerimine

Veel kaks käsku kasutavad [kohalikke mudeleid](32-ai.md#local-models), nii et miski ei lahku sinu masinast:

- `omarchy media upscale photo.png --5k` teeb pildi suuremaks ja salvestab selle originaali kõrvale. Seadista mudel esmalt käsuga `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` prindib, mida salvestuses või videos öeldakse, ja `omarchy media transcribe talk.mp4 -o talk.srt` teeb subtiitrid. Seadista mudel esmalt käsuga `omarchy models use best voice`.

## Kuskile saatmine

Kui sul on fail olemas, avab `Super + Ctrl + S` menüü Share ja saadab selle LocalSendi kaudu teisele seadmele sinu võrgus. Vaata selle kohta [LocalSend](20-guis.md#localsend).
