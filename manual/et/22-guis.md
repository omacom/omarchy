# Graafilised kasutajaliidesed

## Files

Files (Folio) on graafiline failihaldur. `Super + Shift + F` avab selle ja `Super + Shift + Alt + F` avab selle kataloogis, kus teie terminal parajasti asub, mis säästab palju klõpsamist. `Ctrl + L` võimaldab teil tee sisestada ja mis tahes failil `Space` vajutamine kuvab selle täissuuruses eelvaate ilma seda avamata.

Ühendage USB-mälupulk või SD-kaart ja see ühendatakse automaatselt, nii et see ilmub lihtsalt külgribale. Millegi põhjalikuma jaoks — draivi vormindamine, SMART-i seisundi kontrollimine, partitsioonide loomine — käivitage rakenduste käivitajast (`Super + Space`) rakendus _Disks_.

Krüptitud draiv küsib ühendamisel oma parooli. Et draiv avaneks iseenesest, lisage sellele võtmefail käsuga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` ja pange see võtmefail asukohta `~/.config/omarchy/drive-keys/<UUID>`, nimetatuna UUID järgi, mille `lsblk -dno UUID /dev/sdX1` krüptitud partitsiooni kohta väljastab, ja loetavaks ainult teile (`chmod 600`). Kui see võtmefail puudub või see lükatakse tagasi, küsitakse teilt nagu tavaliselt parooli.

Topeltklõps järgib mõistlikke vaikesätteid: pildid, videod ja muusika avanevad rakenduses Omaview, PDF-id rakenduses Document Viewer, Markdown rakenduses Omawrite ja lihttekst teie redaktoris Plain, välja arvatud juhul, kui valite jaotises _Setup > Defaults > Editor_ mõne muu.

## Disktree

Kui draiv saab täis ja teil pole aimugi, mis seda sööb, käivitage rakenduste käivitajast (`Super + Space`) [Disktree](https://github.com/tobi/disktree). See kuvab teie kodukataloogi graafilise puukaardi. Suuremad plokid võtavad rohkem ruumi; liikuge kataloogides klaviatuuri või hiirega, märkige ära, mis peab minema, ja vaadake valikud enne millegi eemaldamist üle. Kogu ketta skannimiseks käivitage `disktree --disk`.

## Obsidian

[Obsidian](https://obsidian.md/) on tasuta ja väga laiendatav märkmete tegemise rakendus, mis kasutab salvestamiseks lihtsaid Markdown faile.

Obsidian on tasuta kõigiks otstarveteks, sealhulgas isiklikuks, äriliseks ja mittetulunduslikuks kasutamiseks.

Obsidian pakub ka [tasulist sünkroonimise lisandit](https://obsidian.md/sync) iOS-i ja Androidi mobiilirakendustega. (https://obsidian.md/pricing).

Obsidiani käivitate klahvikombinatsiooniga `Super + Shift + O`. Teema sünkroonimise kasutamiseks peate seadetes valima `Omarchy` teema.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) on Omarchy enda ülilihtne Markdowni kirjutamise rakendus. Ei hoidlaid ega pistikprogramme, ainult teie ja sõnad.

Omawrite'i käivitate klahvikombinatsiooniga `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) on Omarchy enda ülilihtne tekstiredaktor konfiguratsioonifailide jaoks, tavaliste klahvidega nagu `Ctrl + S`, `Ctrl + Z` ja `Ctrl + F`. See on uutel installidel vaikimisi redaktor, nii et just see avab konfiguratsiooni- ja tekstifailid, välja arvatud juhul, kui valite jaotises _Setup > Defaults > Editor_ mõne muu.

Plaini käivitate klahvikombinatsiooniga `Super + Shift + N` või rakenduste käivitaja (`Super + Space`) kaudu nimega _Text Editor_.

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) teeb teie enda masinas pilte, videoklippe ja laule Omarchy [kohalike mudelite](17-ai.md#local-models) abil. Kirjeldage pilti ja vaadake, kuidas see ilmub, seejärel muutke seda, öeldes, mis peaks muutuma.

Fantasi käivitate rakenduste käivitaja (`Super + Space`) kaudu.

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) mängib lõputult teie valitud žanris muusikat, mille kohalik muusikamudel teie enda masinas loob.

Flowtunes'i käivitate rakenduste käivitaja (`Super + Space`) kaudu.

## Pinta

[Pinta](https://www.pinta-project.com/) on lihtne pilditöötlustööriist, mis sobib suurepäraselt kärpimiseks, suuruse muutmiseks ja muudeks põhilisteks toiminguteks. Ärge lihtsalt oodake Photoshopi alternatiivi. Aga sellel on siiski olemas Magic Wand ja kihid!

Pinta käivitate rakenduste käivitaja (`Super + Space`) kaudu.

## Aether

[Aether](https://github.com/bjarneo/aether) on teemarakendus, mis suudab taustapildilt värvid eraldada ja neist täieliku, ühtse teema moodustada. See on lihtsaim viis [oma teema loomiseks](43-making-your-own-theme.md).

Aetheri käivitate rakenduste käivitaja (`Super + Space`) kaudu.

## LocalSend

[LocalSend](https://localsend.org/) võimaldab teil saata faile teistesse sama võrgu seadmetesse, kus rakendus töötab, sarnaselt Apple'i AirDropiga. See on siiski mitmeplatvormiline, nii et saate faile saata Windowsi, macOS-i, Androidi, iOS-i ja muidugi Linuxi seadmetesse ning neist vastu võtta.

Jagamismenüü saate avada klahvikombinatsiooniga `Super + Ctrl + S` või Omarchy menüüs jaotises _Trigger > Share_. See annab teile neli valikut:

- **Clipboard** saadab kõik, mille olete kopeerinud, tekstifailina. Suurepärane võimalus lingi või koodijupi telefoni saamiseks ilma endale e-kirja saatmata.
- **File** avab failivalija, kus saate korraga valida mitu faili.
- **Folder** saadab terve kataloogi.
- **Receive** avab LocalSendi enda, et teine seade saaks teile midagi saata.

Sama asi töötab terminalist käskudega `omarchy share clipboard`, `omarchy share file [path]` ja `omarchy share folder [path]`. Jätke tee ära ja teile avatakse valija.

Saate saata ka otse failihaldurist: paremklõpsake Filesis mis tahes valikul ja jagage seda LocalSendiga.

Omarchy tulemüür on vaikimisi suletud, välja arvatud LocalSendi port, nii et see töötab värskel installil kohe karbist võttes. Vaadake jaotist [turvalisus](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) on täielik kontoripakett tekstitöötluse, tabelarvutuse, esitluste, joonistusrakenduse ja muuga. See ühildub Microsoft Office'i failidega, nii et see on suurepärane võimalus nende Wordi dokumentide avamiseks.

LibreOffice'i käivitate rakenduste käivitaja (`Super + Space`) kaudu.

## Hype

[Hype](https://github.com/omacom/hype) on Omarchy enda ülilihtne esitlusrakendus. Teie esitlus on üks Markdowni fail, mille pildid ja videod asuvad selle kõrval: kirjutage iga slaid reaalajas eelvaate alla, lohistage slaidid õigesse järjestusse, seejärel esitage täisekraanil või eksportige PDF-i ja PowerPointi. See võtab isegi teie Omarchy teema üle.

Hype'i käivitate rakenduste käivitaja (`Super + Space`) kaudu. Kõigi otseteede nägemiseks vajutage selle sees `?`.

## Signed

[Signed](https://github.com/omacom/signed) on Omarchy enda ülilihtne viis PDF-ide allkirjastamiseks ja täitmiseks. Pange oma salvestatud allkiri, tekst ja tänane kuupäev lehel suvalisse kohta, seejärel salvestage allkirjastatud koopia originaali kõrvale. Kuidas seda teha, vaadake jaotisest [PDF-ide täitmine](27-filling-out-pdfs.md).

Signedi käivitate rakenduste käivitaja (`Super + Space`) kaudu või avate sellega PDF-i failihaldurist.

## Game Vibes

Game Vibes, rakenduste käivitajas (`Super + Space`), on koht, kus elavad Omarchy väikesed mängud: Checkmate, 3D malemäng sõbra või sisseehitatud vastase vastu; Cards, Klondike pasjanss; Death Wish, pikslitäpne platvormmäng kümne toaga, mis on täis ogasid ja saage; ja Neon Swarm, arkaadtulistamismäng. Igaüks neist on üksainus veebileht, mis järgib teie teemat. Valige üks noolte ja klahviga `Enter` ning tulge loendisse tagasi mängu tiitelkuvalt klahviga `Esc` või pausi ajal klahviga `Q`. See avaneb täisekraanil: `Super + F` teeb sellest akna ja `Super + W` sulgeb selle. Uue mängu alustamiseks oma agendiga vajutage loendis `N` või mängu juures `V`, et avada see koos selle kõrval oleva agendivestlusega ja jätkata selle kallal otse töötamist.

Mängud, mille te agendiga loote, ilmuvad samuti siia: valige agentide paneelil _Make something cool → Game_ ja kirjeldage ühte või nimetage mõni Game Vibesis juba olev mäng, et sellega edasi töötada. Agent kopeerib selle asukohta `~/Games/vibes`, kus see on teie oma ja saate seda muuta, ning avab selle, kui see valmis saab. Selle koopia saate ise teha käsuga `omarchy games vibes copy <game>`. Mäng, mida keegi teine jagab, installitakse nagu teema: valige _Install > Gaming > Game Vibes_ ja kleepige selle giti aadress või käivitage `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ eemaldab mängu uuesti ja _Update > Game Vibes Games_ toob uued versioonid. Mängud kasutavad Omarchyga kaasas olevat three.js koopiat, nii et need töötavad ilma ühenduseta.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) on Omarchy enda ülilihtne kalkulaator, mis avaneb hõljuvas aknas.

Omacalci käivitate klahvikombinatsiooniga `Super + Shift + Q` (või kalkulaatoriklahviga, kui teie klaviatuuril selline on).

## Signal

[Signal](https://signal.org/) on E2E krüptitud sõnumside pioneer ja suurepärane suhtlusvõimalus kõigile, kes eelistaksid mitte käia läbi mõne suure tehnoloogiakonglomeraadi.

Signali käivitate klahvikombinatsiooniga `Super + Shift + G`. See ei kuulu baasinstalli hulka, nii et esimesel korral, kui seda vajutate, pakub Omarchy selle teie eest installida (see asub ka Omarchy menüüs jaotises _Install > Service_).

## Omaview

[Omaview](https://github.com/omacom/omaview) on Omarchy enda ülilihtne pildivaataja ja meediumipleier: üks aken teie fotode, videote ja muusika jaoks. Avage foto ja nooleklahvid liiguvad läbi ülejäänud selle kausta, `N` ja `P` teevad seda kõige puhul ning `Ctrl + M` kuvab terve kausta ruudustikuna. See kuvab ka HEIC-, AVIF- ja JPEG XL fotosid ning jätkab kõiges pikemas sealt, kus pooleli jäite.

Täisekraani jaoks vajutage `F`, pildi redigeerimiseks Omasnapis või video trimmimiseks Omacutis `E`, pildi printimiseks `Ctrl + P` ja faili prügikasti teisaldamiseks `Delete` (`Ctrl + Z` toob selle tagasi). Kõigi otseteede nägemiseks vajutage selle sees `?`.

Omaview käivitate rakenduste käivitaja (`Super + Space`) kaudu nimega _Media Viewer_ või lihtsalt topeltklõpsake failihalduris pilti, videot või laulu.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) on Omarchy enda ülilihtne videotrimmija. Kui teil on vaja ainult klipi algus ja lõpp ära lõigata, on see parem kui täieliku videoredaktori käivitamine.

Omacuti käivitate rakenduste käivitaja (`Super + Space`) kaudu.

## Monologue

[Monologue](https://github.com/omacom/monologue) on Omarchy enda ülilihtne veebikaamera salvestaja. Valige oma kaamera ja mikrofon üks kord, seejärel vajutage salvestamiseks `Space` ning sama võtte peatamiseks ja jätkamiseks uuesti `Space`. See salvestab alati teie kaamera kõrgeima eraldusvõimega, koos reaalajas mikrofoni mõõdikuga, et saaksite enne alustamist oma tasemeid kontrollida.

Peatage võte ja see avaneb kohe sisseehitatud redaktoris. Klipi poolitamiseks topeltklõpsake seda, iga tüki trimmimiseks lohistage käepidemeid ja eemaldage osad, mida te ei soovi. Seejärel salvestage see MP4-na. Teie algne salvestus säilitatakse seni, kuni selle ära viskate, nii et saate alati tagasi tulla ja seda teisiti lõigata.

Monologue'i käivitate rakenduste käivitaja (`Super + Space`) kaudu.
