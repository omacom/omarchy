# Brauserid

Omarchy tuleb vaikebrauseriga [Google Chrome](https://www.google.com/chrome/). `Super + Shift + Return` (või `Super + Shift + B`) avab selle ja `Super + Shift + Alt + B` avab privaatse akna. See on kujundatud ülejäänud süsteemiga sobima ja selle sees töötavad kõik [veebirakendused](19-web-apps.md).

![Google Chrome Omarchy teemaga, mis näitab saiti omarchy.org](images/browsers-chrome.webp)

Chrome avaneb otse brauseriaknasse: pole ühtegi tervituskuva ega sisselogimisviipa, kasutusstatistikat ja krahhiaruandeid ei saadeta Google'isse ning reklaamide privaatsusviibad on välja lülitatud. Saate soovi korral sünkroonimiseks siiski igal ajal profiilinupust oma Google'i kontole sisse logida.

Kui Chrome pole teie maitse, ei pea te sellega leppima. Omarchy menüüs jaotise _Install > Browser_ alt leiate brauseri [Chromium](https://www.chromium.org/) (lihtne avatud lähtekoodiga versioon, millest Chrome on tehtud), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) ja [Ladybird](https://ladybird.org/) (Edge ainult x86 masinates). Valige üks ja Omarchy installib selle, seadistab mõistlike vaikesätetega ja rakendab sellele teie praeguse teema.

## Ühe vaikebrauseriks määramine

Brauseri installimine ei tee sellest vaikebrauserit. Vahetamiseks minge jaotisse _Setup > Defaults > Browser_ ja valige üks. Praegune vaikeseade on märgitud linnukesega ja sellise brauseri valimine, mida teil veel pole, installib selle esmalt.

Terminalis käib see nii:

```bash
omarchy default browser firefox
```

Käivitage see ilma argumentideta ja see ütleb teile praeguse vaikebrauseri. See määrab vaikevaliku kogu süsteemile, nii et sellega ei kohane ainult Omarchy kiirklahvid. Kõik, mis avab lingi, alates vestlusrakendusest kuni terminalikäsuni, läheb teie valitud brauserisse.

## Copy URL ja Download Video

Chromiumi perekonna brauseritega (Chromium ise, Chrome, Edge, Brave ja Brave Origin) on kaasas kolm Omarchy laiendust: kaks, mis ulatuvad brauserist välja ülejäänud süsteemi, ja üks, mis kohendab WhatsAppi.

**Copy URL** asetab praeguse vahekaardi aadressi `Alt + Shift + L` abil lõikelauale. See on kiirem kui aadressiribale klõpsamine ja kopeerimine ning kuna see käib brauseri oma asemel süsteemi lõikelaua kaudu, saate kinnituseks Omarchy teavituse ja URL on kohe saadaval [lõikelaua ajaloos](11-unified-clipboard-history.md) ja igas teises rakenduses. Kui eelistate klõpsata, on olemas ka tööriistariba nupp.

**Download Video** haarab `Alt + Shift + D` abil video, mis mängib lehel, mida vaatate. See annab URL-i [yt-dlp](https://github.com/yt-dlp/yt-dlp)-le, nii et see töötab palju enama kui ainult YouTube'iga, ja allalaadimine jõuab kausta `~/Videos`. Edenemine kuvatakse samas ekraanikuval, mida kasutavad helitugevus ja heledus, ning see uueneb kohapeal, selle asemel et teavitusi kuhjata. Määrake `OMARCHY_YTDLP_DIR`, kui eelistate, et failid läheksid mujale. Vaadake [KKK-st](51-faq.md), kuhu keskkonnamuutujad panna.

Mõlemad laiendused suhtlevad Omarchyga väikese abiprogrammi kaudu, mis installitakse teie jaoks koos brauseriga. Just see osa võimaldab veebilehe videol jõuda teie kodukataloogi ja URL-il teie lõikelaua ajalukku, mida tavaline laiendus üksi teha ei suuda.

**WhatsApp Slim** paneb WhatsApp Webi järgima teie süsteemi teemat ja ahendab selle vestluste loendi, kui aken on kitsas.

Need on ainult Chromiumi perekonnale. Firefox ja Zen neid ei saa.

## Firefox ja Zen

Firefox ja Zen on teine perekond, nii et neid koheldakse teisiti: Omarchy seadistab need mõistlike vaikesätetega ja lülitab need natiivsesse Wayland režiimi (Wayland on kuvasüsteem, millel Omarchy töötab), mida soovite murdskaleerimise ja sujuva puuteplaadi kerimise jaoks.

Nad ei saa ülaltoodud Chromiumi laiendusi ega ole Omarchy poolt kujundatud, nii et need kogemuse osad tuleb teil endal seadistada.

## Ladybird

Ladybird on nullist kirjutatud brauser, millel on Chromiumi või Firefoxi oma asemel oma mootor. See on endiselt alfafaasis, nii et arvestage saitidega, mis veel ei tööta, ja Omarchy installib selle nii, nagu see on: ei laiendusi, ei teemat, ei poliitikaid. Sellel pole ka privaatset akent, nii et `Super + Shift + Alt + B` avab selle ajutise profiiliga, mis selle sulgemisel kustutatakse. [Veebirakendused](19-web-apps.md) töötavad edasi Chrome'is või Chromiumis.

## Ühe taas eemaldamine

Kõiki neid brausereid, Chrome kaasa arvatud, saab uuesti eemaldada jaotises _Remove > Browser_. Lingid lähevad siis Chrome'i või Chromiumisse, kui teine neist on endiselt installitud.
