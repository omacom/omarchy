# Ekraanipildid ja salvestamine

Kõik, mida saad ekraanilt haarata, käib `Print Screen` klahvi kaudu. Klahv üksi teeb pildi ning modifikaatoritega saad salvestuse, värvi või piirkonna sees oleva teksti. Kui sinu klaviatuuril `Print Screen` klahvi üldse ei ole, teeb `Super + Ctrl + Alt + C` sama ekraanipildi ja `Super + Ctrl + C` avab kogu komplekti menüüna.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Ekraanipilt |
| `Super + Ctrl + Alt + C` | Ekraanipilt |
| `Alt + Print Screen` | Ekraanisalvestus (või peata käimasolev salvestus) |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (peatamiseks vajuta uuesti) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Võta piirkonnast tekst välja |
| `Super + Ctrl + C` | Hõivamise menüü |
| `Super + Ctrl + .` | Transkodeeri pilti või videot |

## Ekraanipildid

Vajuta `Print Screen` (või `Super + Ctrl + Alt + C`) ja Omasnap, Omarchy ekraanipilditööriist, hõivab fookuses oleva monitori enne, kui selle kiht ilmub, nii et sihtimise ajal ei nihku midagi su all paigast. Lohista vabakujuline piirkond, klõpsa selle hõivamiseks akent või klõpsa terve monitori hõivamiseks tühja kohta. Keritava piirkonna hõivamiseks vajuta enne joonistamist `S`. Muutsid meelt? Omasnapi sulgemiseks vajuta sama klahvi uuesti.

Pärast ala valimist salvestab Omasnap hõive, kopeerib selle lõikelauale ja näitab selle pisipildiga teatist, nagu salvestatud ekraanisalvestuski. Vali Ava, et vaadata salvestatud pilti oma pildivaaturis, või Redigeeri, et sellele märkusi lisada.

Märkuste redaktor oskab joonistada nooli, jooni, kujundeid, esiletõste, nummerdatud tähiseid, teksti ja turvalisi varjamisi. See oskab ka pilti kärpida või sellest osa välja lõigata, selle teksti välja võtta ja tausta lisada. Redaktoris vajuta valmis PNG kopeerimiseks ja salvestamiseks `Return`, salvestamata kopeerimiseks `Ctrl + C` või kopeerimata salvestamiseks `Ctrl + S`.

Salvestatud ekraanipildid jõuavad vaikimisi kausta `~/Pictures/Screenshots` nimega nagu `screenshot-2026-08-13_14-22-05-firefox.png`. Teise kausta kasutamiseks määra keskkonnamuutuja `OMASNAP_SCREENSHOT_DIR`. Kuhu keskkonnamuutujad panna, vaata [KKK-st](51-faq.md). Omasnap loob kausta esimese pildi salvestamisel. Automaatse salvestamise keelamiseks määra failis `~/.config/omasnap/omasnap.conf` `[output] autosave = false`; hõived siis ainult kopeeritakse ja neid näidatakse 7 sekundit eelvaates, mille saad selle kinnitusnupu või `Ctrl + P` abil ekraanile jätta.

Terminalist avab `omarchy screenshot` sama kihi ja saad valida selle algrežiimi: `omarchy capture screenshot region`, `windows`, `fullscreen` või `scroll`. Teine argument `copy` või `save` saadab pildi otse sellesse sihtkohta. Enne väljastamist redigeerimiseks kasuta täisekraani redaktori jaoks `omarchy screenshot --editor=overlay` või eraldi akna jaoks `omarchy screenshot --editor=window`.

### Valija juhtimine klaviatuurilt

Kuni valik on üleval, ei pea sa hiirt üldse kasutama:

| Key | Function |
| --- | -------- |
| `S` | Lülita keritava piirkonna režiimi |
| `Super + Arrow keys` | Liigu aknarežiimis akende vahel |
| `Return` | Hõiva esiletõstetud aken |
| `Ctrl + A` | Hõiva terve fookuses olev monitor |
| `R` | Taasta selles seansis viimati joonistatud piirkond |
| `Esc` | Sulge Omasnap |

Need seosed on olemas ainult siis, kui Omasnap on avatud, nii et need ei saa sinu enda seadistusega konflikti minna.

## Ekraani salvestamine

`Alt + Print Screen` avab _Käivita > Hõiva > Ekraanisalvestus_, mis küsib, mida soovid heliribale: ilma helita, töölaua heli, töölaua heli pluss mikrofon või töölaua heli pluss mikrofon pluss veebikaamera. Viimane ilmub ainult siis, kui sul on kaamera tegelikult ühendatud. Vali üks ja Omarchy salvestusvalija laseb sul lohistada piirkonna või klõpsata akent või monitori. Menüü vahele jätmiseks ja kohe ilma helita salvestamiseks vajuta `Super + Shift + Ctrl + Alt + C`.

Tulemuseks on MP4 kaustas `~/Videos` nimega `screenrecording-2026-08-13_14-22-05.mp4`. Selle muutmiseks määra `OMARCHY_SCREENRECORD_DIR`, aga pane tähele, et erinevalt ekraanipiltide kaustast peab see kaust juba olemas olema, muidu keeldub salvestus käivitumast.

Salvestamine töötab gpu-screen-recorderiga, mis kodeerib GPU peal kiirusega 60fps ja läheb vajadusel CPU peale tagasi. Kõik, mis on suurem kui 4K, salvestatakse 4K-s, nii et fail mängib kõikjal. GPU-del, mida see ei toeta, näiteks Apple Siliconi omadel, salvestab Omarchy selle asemel wf-recorderiga.

Salvestamise ajal ilmub ülemisele ribale väike indikaator. Peatamiseks klõpsa seda. Saad peatada ka uuesti `Alt + Print Screen` vajutades või kirje _Peata ekraanisalvestus_ kaudu jaotuses _Käivita > Hõiva > Ekraanisalvestus_, mis ilmub ainult siis, kui midagi tegelikult salvestatakse.

Peatamine teeb enne faili üleandmist pisut koristustööd: esimene kaader kärbitakse ära ja kui heli on olemas, ühtlustatakse selle valjus (tasemele -14 LUFS) ja päris alguses olev plõks vaigistatakse. Seejärel ilmub salvestusest pärit pisipildiga teatis. Vali _Ava_, et esitada faili Omaview's, või _Lõika_, et kärpida seda Omacutis.

### Veebikaamera kiht

Kui salvestad veebikaameraga, ilmub kaamera kinnitatud, kärbitud portreeaknana selle paremasse alanurka, mida salvestad. Kui see on millegi vajaliku peal, muuda selle suurust käigu pealt:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Tee veebikaamera kiht väiksemaks |
| `Super + Alt + ]` | Tee veebikaamera kiht suuremaks |

Suurusi on kolm (väike, keskmine ja suur) ja kiirklahvid liiguvad nende vahel sammhaaval. Vaikimisi on keskmine. Need on salvestusega proportsionaalsed, nii et kaamera võtab kaadrist sama osa, olenemata sellest, kas salvestad 1080p monitori või 6K monitori. Ja kui salvestasid terve ekraani asemel piirkonna, ankurdub kiht monitori nurga asemel selle piirkonna nurka, nii et see jääb pildi sisse.

Saad seda ka otse kutsuda käsuga `omarchy capture webcam resize small` või keskmise juurde naasmiseks käsuga `reset`.

## Ekraani jagamine kõnes

Kui vajutad videokõnes jagamisnuppu, olgu see Google Meetis, Zoomis, Teamsis või Slackis brauseris või veebirakendusena, avab Omarchy oma valija ja küsib, mida teine pool peaks nägema. See järgib sinu teemat ja näitab iga valiku eelvaadet.

1. Alusta jagamist kõnest samamoodi nagu igas teises süsteemis.
2. Vali, mida jagada: üks sinu ekraanidest (see on vahekaart, millel valija avaneb), üks aken või piirkond, mille välja lohistad.
3. Klõpsa eelvaadet. Ühest klõpsust piisab.

Peata jagamine kõnest endast.

Sama valija ilmub iga teise rakenduse puhul, mis palub sinu ekraani hõivata.

## Tekst, QR-koodid ja värvid

`Super + Ctrl + Print Screen` valib piirkonna ja paneb selles oleva teksti lõikelauale. Seda käsitletakse jaotises [teksti väljavõtmine](15-text-extraction-dictation.md#text-extraction).

_Käivita > Hõiva > QR-kood_ teeb sama trikki QR-koodidega. Vali koodi sisaldav piirkond ja dekodeeritud väärtus läheb lõikelauale. See otsib ainult QR-koode, mitte teisi vöötkoode.

Dekodeeritud väärtus läheb lõikelauale ja mitte kuhugi mujale. Seda ei prindita, seda ei ole teatises ja see ei jää [lõikelaua ajalukku](11-unified-clipboard-history.md#clipboard-history). QR-koodid kannavad rutiinselt saladusi, näiteks kahefaktorilise autentimise seadistuskoodi, ja sa ei taha seda logisse. Kleepimine töötab endiselt hästi.

`Super + Print Screen` (või _Käivita > Hõiva > Värv_) muudab kursori pipetiks. Klõpsa ekraanil ükskõik mida ja värv jõuab lõikelauale. Valimata taganemiseks vajuta kiirklahvi uuesti.

## Transkodeerimine enne jagamist

4K ekraanisalvestus või töötlemata HEIC sinu telefonist on sageli lihtsalt saatmiseks liiga suur. `Super + Ctrl + .` (või _Käivita > Transkodeeri_) parandab selle. See pakub sulle hägusotsinguga failivalija kaustade `~/Pictures` ja `~/Videos` kohal ning küsib seejärel vormingut ja suurust.

Pildid lähevad jpg- või png-vormingusse kõrge, keskmise või madala tasemega, mis piiravad laiuse vastavalt 3160, 2160 ja 1080 piksliga. Videod lähevad mp4- või animeeritud gif-vormingusse 4k, 1080p või 720p juures. Teisendatud fail kirjutatakse originaali kõrvale nii, et nimes on eraldusvõime (`demo-1080p.mp4`), ja tee kopeeritakse lõikelauale faili URI-na, nii et saad selle kleepida otse rakendusse, mis võtab vastu poetatud faile.

See töötab ka terminalist, kui tead juba, mida soovid: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Olemas on ka `omarchy transcode ascii`, mis muudab pildi ASCII kunstiks. See on peamiselt [brändingu](42-branding.md) jaoks.

## Selle kuhugi saatmine

Kui fail on käes, avab `Super + Ctrl + S` Jagamise menüü ja saadab selle LocalSendi kaudu sinu võrgus olevale teisele seadmele. Selle kohta vaata [LocalSend](20-guis.md#localsend).
