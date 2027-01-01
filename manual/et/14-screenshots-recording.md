# Ekraanipildid ja salvestamine

Kõik, mida ekraanilt haarata saab, sõltub `Print Screen` klahvist. Klahv üksi teeb pildi ja modifikaatoritega saad salvestuse, värvi või ala sees oleva teksti. Kui su klaviatuuril `Print Screen` klahvi üldse pole, teeb `Super + Ctrl + Alt + C` sama ekraanipildi ja `Super + Ctrl + C` avab kogu komplekti menüüna.

| Kiirklahv | Funktsioon |
| ------ | -------- |
| `Print Screen` | Ekraanipilt |
| `Super + Ctrl + Alt + C` | Ekraanipilt |
| `Alt + Print Screen` | Ekraanisalvestus (või peata käimasolev) |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüüst mööda minnes (peatamiseks vajuta uuesti) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Võta tekst alast välja |
| `Super + Ctrl + C` | Hõive menüü |
| `Super + Ctrl + .` | Transkodeeri pilt või video |

## Ekraanipildid

Vajuta `Print Screen` (või `Super + Ctrl + Alt + C`) ja Omasnap, Omarchy ekraanipilditööriist, hõivab fookuses monitori enne, kui selle kiht ilmub, nii et sihtimise ajal ei nihku su all midagi paigast. Lohista vabakujuline ala, klõpsa selle hõivamiseks akent või klõpsa kogu monitori hõivamiseks tühja kohta. Keritava ala hõivamiseks vajuta enne joonistamist `S`. Muutsid meelt? Omasnapi sulgemiseks vajuta sama klahvi uuesti.

Pärast ala valimist salvestab Omasnap hõive, kopeerib selle lõikelauale ja näitab selle pisipildiga teatist, nagu teeb salvestatud ekraanisalvestus. Salvestatud pildi vaatamiseks oma pildivaaturis vali Open või selle annoteerimiseks Edit.

Annotatsiooniredaktoriga saab joonistada nooli, jooni, kujundeid, esiletõsteid, nummerdatud tähiseid, teksti ja turvalisi varjamisi. See saab ka pilti kärpida või osa sellest välja lõigata, selle teksti välja võtta ja tausta lisada. Redaktoris vajuta valmis PNG kopeerimiseks ja salvestamiseks `Return`, salvestamata kopeerimiseks `Ctrl + C` või kopeerimata salvestamiseks `Ctrl + S`.

Salvestatud ekraanipildid jõuavad vaikimisi kausta `~/Pictures/Screenshots`, nimega nagu `screenshot-2026-08-13_14-22-05-firefox.png`. Teise kataloogi kasutamiseks määra keskkonnamuutuja `OMASNAP_SCREENSHOT_DIR`. Keskkonnamuutujad kuhu panna, vaata [KKK-st](51-faq.md). Omasnap loob kataloogi esimese pildi salvestamisel. Automaatse salvestamise keelamiseks määra failis `~/.config/omasnap/omasnap.conf` `[output] autosave = false`; hõived siis ainult kopeeritakse ja neid näidatakse 7 sekundit eelvaates, mille saad selle kinnitusnupu või `Ctrl + P` abil ekraanile jätta.

Terminalist avab `omarchy screenshot` sama kihi ja saad valida selle algrežiimi: `omarchy capture screenshot region`, `windows`, `fullscreen` või `scroll`. Teine argument `copy` või `save` saadab pildi otse sellesse sihtkohta. Enne väljastamist muutmiseks kasuta täisekraaniredaktori jaoks `omarchy screenshot --editor=overlay` või eraldi akna jaoks `omarchy screenshot --editor=window`.

### Valija juhtimine klaviatuurilt

Kuni valik on üleval, ei pea sa üldse hiirt kasutama:

| Klahv | Funktsioon |
| --- | -------- |
| `S` | Lülita keritava ala režiimi |
| `Super + Arrow keys` | Liigu aknarežiimis akende vahel |
| `Return` | Hõiva esiletõstetud aken |
| `Ctrl + A` | Hõiva kogu fookuses monitor |
| `R` | Taasta selles seansis viimati joonistatud ala |
| `Esc` | Sulge Omasnap |

Need seosed on olemas ainult seni, kuni Omasnap on avatud, nii et need ei saa sinu enda konfiguratsioonis millegagi kokku põrgata.

## Ekraani salvestamine

`Alt + Print Screen` avab _Trigger > Capture > Screenrecord_, mis küsib, mida sa heliribal tahad: heli pole, töölaua heli, töölaud koos mikrofoniga või töölaud koos mikrofoni ja veebikaameraga. See viimane ilmub ainult siis, kui sul on tegelikult kaamera ühendatud. Vali üks ja Omarchy salvestusvalija laseb sul ala lohistada või akent või monitori klõpsata. Menüüst mööda minemiseks ja kohe ilma helita salvestamiseks vajuta `Super + Shift + Ctrl + Alt + C`.

Tulemuseks on MP4 kaustas `~/Videos`, nimega `screenrecording-2026-08-13_14-22-05.mp4`. Selle muutmiseks määra `OMARCHY_SCREENRECORD_DIR`, kuid pane tähele, et erinevalt ekraanipiltide kataloogist peab see juba olemas olema, muidu keeldub salvestus käivitumast.

Salvestamine töötab gpu-screen-recorderiga, mis kodeerib GPU peal 60fps juures ja läheb vajaduse korral üle CPU-le. Kõik, mis on suurem kui 4K, salvestatakse 4K-na, nii et fail mängib kõikjal. GPU-del, mida see ei toeta, nagu Apple Siliconi omadel, salvestab Omarchy selle asemel wf-recorderiga.

Salvestamise ajal ilmub ülemisele ribale väike indikaator. Peatamiseks klõpsa seda. Peatada saad ka uuesti `Alt + Print Screen` abil või kirje _Stop Screenrecording_ abil jaotuses _Trigger > Capture > Screenrecord_, mis ilmub ainult siis, kui midagi tegelikult salvestatakse.

Peatamine teeb enne faili üleandmist pisut koristustööd: esimene kaader kärbitakse ära ja kui heli on olemas, ühtlustatakse selle valjus (-14 LUFS-ni) ning kohe alguses olev plõks vaigistatakse. Seejärel ilmub salvestusest pärit pisipildiga teatis. Faili esitamiseks Omaview rakenduses vali _Open_ või selle kärpimiseks Omacut rakenduses vali _Cut_.

### Nähtavad kiirklahvid

Teed ekraanisaadet? Lülita sisse _Trigger > Toggle > Visible Hotkeys On_ (või käivita `omarchy toggle visible-hotkeys`) ja iga kiirklahv, mida vajutad, ilmub ekraanile klahvide reana. Näidatakse ainult kombinatsioone `Super`, `Ctrl` või `Alt` klahviga, mitte kunagi seda, mida tipid, nii et parool salvestusse ei satu. _Visible Hotkeys Off_ samas kohas lülitab selle uuesti välja.

### Veebikaamera kiht

Kui salvestad veebikaameraga, ilmub kaamera kinnitatud, kärbitud portreeaknana salvestatava paremas alanurgas. Kui see on millegi vajaliku peal, muuda selle suurust käigu pealt:

| Kiirklahv | Funktsioon |
| ------ | -------- |
| `Super + Alt + [` | Tee veebikaamera kiht väiksemaks |
| `Super + Alt + ]` | Tee veebikaamera kiht suuremaks |

Suurusi on kolm (väike, keskmine ja suur) ja kiirklahvid liiguvad nende vahel astmeliselt. Keskmine on vaikimisi. Need on salvestusega proportsionaalsed, nii et kaamera võtab kaadrist sama osa, olenemata sellest, kas salvestad 1080p monitori või 6K monitori. Ja kui salvestasid terve ekraani asemel ala, ankurdub kiht monitori nurga asemel selle ala nurka, nii et see jääb võtte sisse.

Seda saad ka otse kutsuda käsuga `omarchy capture webcam resize small` või keskmise juurde naasmiseks käsuga `reset`.

## Ekraani jagamine kõnes

Kui vajutad videokõnes jagamisnuppu, olgu see Google Meetis, Zoomis, Teamsis või Slackis brauseris või veebirakendusena, avab Omarchy oma valija ja küsib, mida teine pool peaks nägema. See järgib sinu teemat ja näitab iga valiku eelvaadet.

1. Alusta jagamist kõnest samamoodi, nagu teeksid seda mis tahes muus süsteemis.
2. Vali, mida jagada: üks su ekraanidest (see on vahekaart, millel valija avaneb), üks aken või ala, mille välja lohistad.
3. Klõpsa eelvaadet. Ühest klõpsust piisab.

Lõpeta jagamine kõnest endast.

Sama valija ilmub iga muu rakenduse puhul, mis palub sinu ekraani hõivata.

## Tekst, QR-koodid ja värvid

`Super + Ctrl + Print Screen` valib ala ja paneb selles oleva teksti lõikelauale. Seda käsitletakse jaotuses [teksti ekstraktimine](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ teeb sama trikki QR-koodide puhul. Vali koodi sisaldav ala ja dekodeeritud väärtus läheb lõikelauale. See otsib ainult QR-koode, mitte muid vöötkoode.

Dekodeeritud väärtus läheb lõikelauale ja mitte kuhugi mujale. Seda ei prindita, seda pole teatises ja see ei jää [lõikelaua ajalukku](11-unified-clipboard-history.md#clipboard-history). QR-koodid kannavad tavaliselt saladusi, nagu kahefaktorilise autentimise seadistuskood, ja sa ei taha seda logisse. Kleepimine töötab endiselt hästi.

`Super + Print Screen` (või _Trigger > Capture > Color_) muudab kursori pipetiks. Klõpsa ekraanil ükskõik mida ja värv jõuab lõikelauale. Valimata väljumiseks vajuta kiirklahvi uuesti.

## Transkodeerimine enne jagamist

4K ekraanisalvestus või töötlemata HEIC sinu telefonist on sageli lihtsalt saatmiseks liiga suur. `Super + Ctrl + .` (või _Trigger > Transcode_) parandab selle. See pakub sulle hägusa otsinguga failivalijat kaustade `~/Pictures` ja `~/Videos` kohal ning küsib seejärel vormingut ja suurust.

Pildid lähevad jpg- või png-vormingusse kõrge, keskmise või madalaga, mis piiravad laiuse 3160, 2160 ja 1080 pikslini. Videod lähevad mp4- või animeeritud gif-vormingusse 4k, 1080p või 720p juures. Teisendatud fail kirjutatakse originaali kõrvale, resolutsioon nimes (`demo-1080p.mp4`), ja tee kopeeritakse lõikelauale faili URI-na, nii et saad selle otse kleepida rakendusse, mis võtab vastu failide lohistamisi.

See töötab ka terminalist, kui tead juba, mida tahad: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Olemas on ka `omarchy transcode ascii`, mis muudab pildi ASCII kunstiks. See on peamiselt [brändingu](42-branding.md) jaoks.

## Selle kuhugi saatmine

Kui fail on käes, avab `Super + Ctrl + S` jagamismenüü ja saadab selle LocalSendi kaudu sinu võrgus olevale teisele seadmele. Selle kohta vaata [LocalSendi](20-guis.md#localsend).
