# Ekraanipildid ja salvestamine

Kõik, mida sa ekraanilt haarata saad, ripub Print Screen klahvi küljes. Üks klahv üksi teeb pildi ja modifikaatorid teevad salvestuse, värvi või piirkonna sees oleva teksti. Kui sinu klaviatuuril Print Screen klahvi üldse ei ole, teeb `Super + Ctrl + Alt + C` sama ekraanipildi ja `Super + Ctrl + C` avab kogu komplekti menüüna.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Ekraanipilt |
| `Super + Ctrl + Alt + C` | Ekraanipilt |
| `Alt + Print Screen` | Ekraanisalvestus (või töötava salvestuse peatamine) |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (peatamiseks vajuta uuesti) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Teksti eraldamine piirkonnast |
| `Super + Ctrl + C` | Hõivamismenüü |
| `Super + Ctrl + .` | Pildi või video transkodeerimine |

## Ekraanipildid

Vajuta `Print Screen` (või `Super + Ctrl + Alt + C`) ja Omasnap hõivab fookuses oleva monitori enne, kui selle ülekate ilmub, nii et sihtimise ajal ei nihku sinu all midagi. Lohista vabakujuline piirkond, klõpsa akent selle hõivamiseks või klõpsa tühja kohta kogu monitori hõivamiseks. Keritava piirkonna hõivamiseks vajuta enne joonistamist `S`. Muutsid meelt? Vajuta Omasnap sulgemiseks sama klahvi uuesti.

Pärast piirkonna valimist salvestab Omasnap hõive, kopeerib selle lõikelauale ja näitab pisipildiga teavitust, nagu salvestatud ekraanisalvestus teeb. Vali Open salvestatud pildi vaatamiseks oma pildivaaturis või Edit selle annoteerimiseks.

Annotatsiooniredaktor saab joonistada nooli, jooni, kujundeid, esiletõsteid, nummerdatud tähiseid, teksti ja turvalisi varjamisi; kärpida või välja lõigata osa pildist; OCR-iga selle teksti eraldada; ja lisada tausta. Redaktoris vajuta valmis PNG kopeerimiseks ja salvestamiseks `Enter`, salvestamata kopeerimiseks `Ctrl + C` või kopeerimata salvestamiseks `Ctrl + S`.

Salvestatud ekraanipildid jõuavad vaikimisi kausta `~/Pictures/Screenshots` nimega nagu `screenshot-2026-08-13_14-22-05-firefox.png`. Teise kataloogi kasutamiseks määra `OMASNAP_SCREENSHOT_DIR` — vaata [KKK-d](46-faq.md), kust leiad, kuhu seansi keskkonnamuutujad panna. Omasnap loob kataloogi esimese pildi salvestamisel. Automaatse salvestamise keelamiseks määra failis `~/.config/omasnap/omasnap.conf` `[output] autosave = false`; hõived siis ainult kopeeritakse ja näidatakse 7 sekundit eelvaates, mille saad selle kinnitusnupu või `Ctrl + P` abil ekraanile jätta.

Terminalist avab `omarchy screenshot` sama ülekatte ja saad valida selle algrežiimi: `omarchy capture screenshot region`, `windows`, `fullscreen` või `scroll`. Teine argument `copy` või `save` saadab pildi otse sellesse sihtkohta. Enne väljastamist redigeerimiseks kasuta täisekraani redaktori jaoks `omarchy screenshot --editor=overlay` või eraldi akna jaoks `omarchy screenshot --editor=window`.

### Valija juhtimine klaviatuurilt

Kuni valik on üleval, ei pea sa hiirt üldse kasutama:

| Key | Function |
| --- | -------- |
| `S` | Keritava piirkonna režiimi sisse- ja väljalülitamine |
| `Super + Arrow keys` | Akna režiimis akende vahel liikumine |
| `Return` | Esiletõstetud akna hõivamine |
| `Ctrl + A` | Kogu fookuses oleva monitori hõivamine |
| `R` | Selles seansis viimati joonistatud piirkonna taastamine |
| `Esc` | Omasnap sulgemine |

Need sidumised toimivad ainult siis, kui Omasnap on avatud, nii et need ei saa sinu oma konfiguratsioonis millegagi kokku põrkuda.

## Ekraani salvestamine

`Alt + Print Screen` avab _Trigger > Capture > Ekraanisalvestus_, mis küsib, mida sa heliribale soovid: heli pole, töölaua heli, töölaud pluss mikrofon või töölaud pluss mikrofon pluss veebikaamera. Viimane ilmub ainult siis, kui sul on kaamera tegelikult ühendatud. Vali üks ja Omarchy salvestusvalija laseb sul lohistada piirkonna või klõpsata akent või monitori. Menüü vahelejätmiseks ja kohe ilma helita salvestamiseks vajuta `Super + Shift + Ctrl + Alt + C`.

Salvestamine töötab gpu-screen-recorder peal, mis kodeerib GPU peal 60fps juures ja langeb vajadusel CPU peale tagasi. Kõik, mis on suurem kui 4K, salvestatakse 4K-s, nii et fail mängib kõikjal. GPU-del, mida see ei toeta, näiteks Apple Silicon omadel, salvestab Omarchy selle asemel wf-recorderiga. Tulemuseks on MP4 kaustas `~/Videos` nimega `screenrecording-2026-08-13_14-22-05.mp4`. Selle muutmiseks määra `OMARCHY_SCREENRECORD_DIR` — aga pea meeles, et erinevalt ekraanipiltide kataloogist peab see juba olemas olema, muidu keeldub salvestamine käivitumast.

Salvestamise ajal ilmub ribale väike indikaator. Klõpsa seda peatamiseks. Saad peatada ka uuesti `Alt + Print Screen` vajutades või kirjega _Peata ekraanisalvestus_ jaotuse _Trigger > Capture > Ekraanisalvestus_ all, mis ilmub ainult siis, kui midagi tegelikult salvestatakse.

Peatamine teeb enne faili üleandmist pisut koristustööd: esimene kaader kärbitakse ära ja kui heli on, normaliseeritakse see -14 LUFS peale ning PipeWire hõive praksatus päris alguses vaigistatakse välja. Seejärel ilmub salvestuse pisipildiga teavitus. Vali faili Omaview's esitamiseks _Open_ või Omacutis kärpimiseks _Cut_.

### Veebikaamera ülekate

Kui salvestad veebikaameraga, ilmub kaamera kinnitatud, kärbitud portreeaknana selle paremas alanurgas, mida sa salvestad. Kui see istub millegi vajaliku peal, muuda selle suurust käigu pealt:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Veebikaamera ülekatte väiksemaks tegemine |
| `Super + Alt + ]` | Veebikaamera ülekatte suuremaks tegemine |

Suurusi on kolm — väike, keskmine ja suur — ja kiirklahvid liiguvad nende vahel. Keskmine on vaikimisi. Need on salvestusega proportsionaalsed, nii et kaamera võtab sama osa kaadrist, kas salvestad 1080p monitori või 6K monitori. Ja kui salvestasid terve ekraani asemel piirkonna, ankurdub ülekate monitori nurga asemel selle piirkonna nurka, nii et see jääb võtte sisse.

Saad selle ka otse välja kutsuda käsuga `omarchy-capture-webcam-resize small` või keskmise juurde tagasi minekuks käsuga `reset`.

## Tekst, QR koodid ja värvid

`Super + Ctrl + Print Screen` valib piirkonna ja OCR-ib selle lõikelauale. Seda käsitletakse korralikult jaotises [Teksti eraldamine ja dikteerimine](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ teeb QR koodidega sama trikki. Vali koodi sisaldav piirkond ja dekodeeritud väärtus läheb lõikelauale. See otsib ainult QR koode — tihe ekraanisisu kipub muidu vöötkoodina valepositiivseid andma. Tasub teada: dekodeeritud väärtus läheb lõikelauale ja mitte kuhugi mujale. Seda ei prindita, see ei ole teavituses ja see on märgitud tundlikuks, nii et see ei jää [lõikelaua ajalukku](08-unified-clipboard-history.md) pidama. QR koodid kannavad rutiinselt saladusi — näiteks 2FA seadistuskoodi taga olev `otpauth://` URI — ja sa ei taha seda logisse. Kleebimine töötab endiselt hästi.

`Super + Print Screen` (või _Trigger > Capture > Color_) muudab kursori pipetiks. Klõpsa ekraanil ükskõik mida ja värv jõuab lõikelauale. Ilma valimata väljumiseks vajuta kiirklahvi uuesti.

## Transkodeerimine enne jagamist

4K ekraanisalvestus või telefonist tulnud töötlemata HEIC on sageli lihtsalt saatmiseks liiga suur. `Super + Ctrl + .` (või _Trigger > Transcode_) parandab selle. See pakub sulle hägusa failivalija kaustade `~/Pictures` ja `~/Videos` kohal ning küsib seejärel vormingut ja suurust.

Pildid lähevad jpg või png vormingusse kõrge, keskmise või madala juures, mis piiravad laiuse 3160, 2160 ja 1080 pikslini. Videod lähevad mp4 või animeeritud gif vormingusse 4k, 1080p või 720p juures. Teisendatud fail kirjutatakse originaali kõrvale, eraldusvõime nimes — `demo-1080p.mp4` — ja tee kopeeritakse lõikelauale faili URI-na, nii et saad selle otse kleepida rakendusse, mis võtab vastu failide lohistamisi.

See töötab ka terminalist, kui tead juba, mida soovid: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. On ka `omarchy transcode ascii`, mis muudab pildi ASCII kunstiks — see on peamiselt [brändingu](41-branding.md) jaoks.

## Selle kuhugi saatmine

Kui fail on olemas, avab `Super + Ctrl + S` jagamismenüü ja saadab selle LocalSend kaudu sinu võrgus olevale teisele seadmele. Vaata selle kohta [graafilisi liideseid](22-guis.md).
