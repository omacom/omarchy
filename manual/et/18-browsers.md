# Brauserid

Omarchy-ga tuleb vaikebrauserina kaasa [Google Chrome](https://www.google.com/chrome/). Klahvikombinatsioon `Super + Shift + Return` (või `Super + Shift + B`) avab selle ja `Super + Shift + Alt + B` avab privaatse akna. See on kujundatud ülejäänud süsteemiga kokku sobima ja selle sees töötavad kõik [veebirakendused](19-web-apps.md).

![Google Chrome Omarchy teemas, kuvamas saiti omarchy.org](images/browsers-chrome.webp)

Chrome avaneb otse brauseriaknasse: tervituskuva ega sisselogimisviipa ei ole, kasutusstatistikat ja krahhiaruandeid Google'isse ei saadeta ning reklaamide privaatsusviibad on välja lülitatud. Sa saad siiski igal ajal profiilinupu kaudu oma Google'i kontole sisse logida, kui soovid sünkroonimist.

Kui Chrome ei ole sinu maitse, ei ole sa sellega lõksus. Omarchy menüü jaotises _Paigalda > Brauser_ leiad brauserid [Chromium](https://www.chromium.org/) (lihtne avatud lähtekoodiga versioon, millest Chrome on tehtud), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) ja [Ladybird](https://ladybird.org/) (Edge ainult x86 masinatel). Vali üks ja Omarchy paigaldab selle, seadistab selle mõistlike vaikesätetega ja rakendab sellele sinu praeguse teema.

## Ühe vaikebrauseriks määramine

Brauseri paigaldamine ei tee sellest vaikebrauserit. Vahetamiseks mine jaotisse _Seadistus > Vaikeseaded > Brauser_ ja vali üks. Praegune vaikebrauser on märgitud linnukesega ja sellise brauseri valimine, mida sul veel ei ole, paigaldab selle esmalt.

Terminalist käib see nii:

```bash
omarchy default browser firefox
```

Käivita see ilma argumendita ja see ütleb sulle praeguse vaikebrauseri. See määrab vaikebrauseri kogu süsteemile, nii et sellega ei kohane ainult Omarchy kiirklahvid. Kõik, mis avab lingi, alates vestlusrakendusest kuni terminalikäskuni, läheb sinu valitud brauserisse.

## URL-i kopeerimine ja video allalaadimine

Chromiumi perekonna brauserid (Chromium ise, Chrome, Edge, Brave ja Brave Origin) tulevad koos kolme Omarchy laiendusega: kaks neist ulatuvad brauserist välja ülejäänud süsteemi ja üks korrastab WhatsAppi.

**Copy URL** paneb praeguse vahekaardi aadressi sinu lõikelauale klahvikombinatsiooniga `Alt + Shift + L`. See on kiirem kui aadressiribale klõpsamine ja kopeerimine ning kuna see käib brauseri asemel süsteemi lõikelaua kaudu, saad sa Omarchy teavituse, mis seda kinnitab, ja URL on kohe saadaval [lõikelaua ajaloos](11-unified-clipboard-history.md) ja igas teises rakenduses. Kui eelistad klõpsamist, on olemas ka tööriistariba nupp.

**Download Video** haarab vaadatavalt lehelt mängiva video klahvikombinatsiooniga `Alt + Shift + D`. See annab URL-i üle rakendusele [yt-dlp](https://github.com/yt-dlp/yt-dlp), nii et see töötab palju enama kui ainult YouTube'iga, ja allalaadimine jõuab kausta `~/Videos`. Teavitus jälgib allalaadimist koos selle nime ja suurusega ning esitab video, kui sa selle lõpus klõpsad. Kui allalaadimine ebaõnnestub, ütleb see, miks, ja pakub uuesti proovimist. Määra `OMARCHY_YTDLP_DIR`, kui eelistad, et failid läheksid kuhugi mujale. Vaata [KKK](51-faq.md) jaotisest, kuhu keskkonnamuutujad panna.

Mõlemad laiendused suhtlevad Omarchy-ga väikese abilise kaudu, mis paigaldatakse sinu jaoks koos brauseriga kaasa. See on tükk, mis laseb veebilehe videol jõuda sinu kodukataloogi ja URL-il sinu lõikelaua ajalukku, mida tavaline laiendus üksi teha ei saa.

**WhatsApp Slim** paneb WhatsApp Webi järgima sinu süsteemiteemat ja ahendab selle vestluste loendi, kui aken on kitsas.

Need on ainult Chromiumi perekonnal. Firefox ja Zen neid ei saa.

## Firefox ja Zen

Firefox ja Zen on teine perekond, nii et neid koheldakse teisiti: Omarchy seadistab need mõistlike vaikesätetega ja lülitab need natiivsesse Wayland režiimi (Wayland on kuvasüsteem, millel Omarchy töötab), mida sa tahad murdosalise skaleerimise ja sujuva puuteplaadi kerimise jaoks.

Nad ei saa ülaltoodud Chromiumi laiendusi ja Omarchy ei kujunda neid teemaga, nii et need kogemuse osad tuleb sul endal seadistada.

## Ladybird

Ladybird on nullist kirjutatud brauser, millel on Chromiumi või Firefoxi mootori asemel oma mootor. See on endiselt alfafaasis, nii et oota saite, mis veel ei tööta, ja Omarchy paigaldab selle sellisena, nagu see on: ilma laiendusteta, ilma teemata, ilma reegliteta. Sellel ei ole ka privaatset akent, nii et `Super + Shift + Alt + B` avab selle ajutise profiiliga, mis selle sulgemisel kustutatakse. [Veebirakendused](19-web-apps.md) töötavad edasi Chrome'is või Chromiumis.

## Ühe uuesti eemaldamine

Kõiki neid brausereid, Chrome kaasa arvatud, saab uuesti eemaldada jaotises _Eemalda > Brauser_. Lingid lähevad siis Chrome'i või Chromiumi, kui teine on endiselt paigaldatud.
