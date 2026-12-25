# Macist või Windowsist tulles

Kui oled aastaid macOS-is või Windowsis veetnud, teavad su sõrmed sadat asja, mille su aju on unustanud, et ta neid üldse kunagi õppis. See peatükk on tõlkekiht: kuhu need instinktid Omarchys lähevad. Funktsioonid ise on mujal põhjalikult kaetud. See on lihtsalt kaart.

### Super on kõige keskmes

Kogu lihasmälu, mille oled Cmd või Windowsi klahvi ümber üles ehitanud, kandub üle ühele klahvile: Super. See on PC-klaviatuuril Windowsi klahv ja see on peaaegu iga Omarchy kiirklahvi ankur.

Sinu Spotlighti või Raycasti või Start-menüü refleksist saab `Super + Space`. See avab Omarchy menüü, mis käivitab rakendusi, muudab seadeid, installib tarkvara, jäädvustab ekraani ja teeb peaaegu kõike muud. Filtreerimiseks hakka lihtsalt tippima. `Super + Alt + Space` näitab kõiki rakendusi ühel ruudustikul, nii nagu Launchpad teeb. Vaata [aknad ja tööruumid](08-navigation.md).

### Töölaual ikoone pole ja dokk püsib eemal

Töölaual pole ikoone, mida paigutada. Doki on olemas, kuid see peidab end kohe, kui tööruumis on aken, kuni lükkad kursori selle ekraaniservani (alumine, kui sa seda ei liiguta). Vaata [dokk](08-navigation.md#the-dock).

Rakendused käivituvad kiirklahviga või menüüst: `Super + Return` terminali jaoks, `Super + Shift + Return` brauseri jaoks ja `Super + K` kõige kaardistatu loendi jaoks.

Ainus püsiv kasutajaliidese osa on [ülemine riba](09-the-top-bar.md), mis katab selle, mida menüüriba, süsteemisalv ja Notification Center sinu jaoks varem tegid. Peaaegu iga vidin sellel teeb midagi vasaku, parema ja keskmise klõpsu korral.

### Aknad paigutavad end ise

Suurim muutus mõtteviisis: sa ei lohista aknaid ringi ega doki neid ekraani poolte külge. Ava aken ja see võtab kogu ekraani. Ava teine ja nad jagavad selle omavahel. Sa ei õngitse kunagi akent teise alt välja, sest aknad ei kattu.

Kui sul on tõesti hõljuvat akent vaja, lülitab `Super + T` aktiivse akna paanipaigutusest välja (ja tagasi). Aga anna paanipaigutusele enne päris võimalus. See on kogu asja süda. [Aknad ja tööruumid](08-navigation.md) juhatab su sellest läbi.

Tööruumid tunduvad tuttavad: need on macOS-i Spaces või Windowsi virtuaalsed töölauad, ainult et sa ka päriselt kasutad neid, sest `Super + 1/2/3/4` hüppab otse ühele ja `Super + Shift + 1/2/3/4` saadab aktiivse akna sinna. Animatsiooniviivitust pole, ainult hetkelised hüpped. See tähendab, et sul ei pruugi isegi mitut monitori vaja olla, kui sa olid varem sellega harjunud.

### Kopeerimine ja kleepimine lihtsalt töötavad

Macis oli sul igal pool Cmd + C. Windowsis oli sul igal pool Ctrl + C, välja arvatud terminalis, kus see tapab su programmi. Omarchy annab sulle `Super + C`, `Super + X` ja `Super + V` ning need töötavad igal pool, ka terminalis. Kesta jaoks pole vaja eraldi refleksi õppida.

Windowsi rahvas: teie Win + V lõikelaua ajalugu elab `Super + Ctrl + V` all ja see hoiab nii pilte kui ka teksti. Vaata [lõikelaud](11-unified-clipboard-history.md).

### Tõlketabel

| Mille järele haarad | Omarchys |
| ------------- | ---------- |
| Spotlight / Raycast / Start-menüü | `Super + Space`, Omarchy menüü |
| AirDrop | LocalSend, `Super + Ctrl + S` kaudu. Vaata [töölauarakendused](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` või `Print Screen`. Vaata [ekraanitõmmised ja salvestamine](14-screenshots-recording.md) |
| Ekraani jagamine kõnes | Alusta seda kõnest, seejärel vali ekraan, aken või piirkond. Vaata [ekraani jagamine](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printerid ja skannerid | _Print Settings_ rakenduste ruudustikus (`Super + Alt + Space`). Vaata [kuidas printerit lisada?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Teavituste ajalugu `Super + Shift + Alt + ,` all |
| Time Machine (süsteemi jaoks) | Automaatsed [süsteemi hetktõmmised](48-system-snapshots.md) iga värskenduse korral |
| App Store / installeri allalaadimine | _Install_ menüüs või `omarchy pkg add`. Vaata [muud paketid](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ menüüs, mis redigeerib lihtsaid konfiguratsioonifaile. Vaata [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, `Super + Shift + F` all. Vaata [töölauarakendused](20-guis.md#files) |
| Safari / Edge | Google Chrome `Super + Shift + Return` all; vali teine _Setup > Defaults > Browser_ alt. Vaata [brauserid](18-browsers.md) |
| Preview / Photos | Omaview piltide, video ja muusika jaoks, Document Viewer PDF-ide jaoks. Vaata [töölauarakendused](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, `Super + Shift + N` all; vali teine _Setup > Defaults > Editor_ alt |

### Mõned asjad on tõesti teistmoodi

Paljud seaded elavad tekstifailides, mida sa redigeerid, mitte paneelides, mida sa läbi klõpsid. See kõlab primitiivselt, kuni taipad, et see tähendab, et iga muudatust saab näha, oma järgmisse masinasse kopeerida ja versioonihaldusse panna. _Setup_ menüü viskab su otse õigesse faili ja taaskäivitab lõpetamisel kõik, mis taaskäivitamist vajab.

Värskendused tulevad ühe käsu, _Update > Omarchy_, kaudu, mis värskendab Omarchyt ennast ja iga paketti süsteemis, tehes esmalt hetktõmmise. Ükski rakendusesisene värskendaja ei nori su kallal juhuslikel aegadel. Vaata [värskendused](47-updates.md).

Tarkvara tuleb paketihaldurist, mitte allalaaditud installeritest. Vaata [muud paketid](17-other-packages.md).

Ja kui sa akna suled, rakendus ka päriselt sulgub. Pole mingit macOS-i vahepealset olekut, kus programm jookseb edasi ilma akendeta. `Super + W` (või `Super + Q`, kui see on sõrmemälu, millega sa saabusid) tähendab läinud.

### Maci riistvaral

Omarchy jookseb hästi Inteli Macidel ning M1, M2 ja M3 Macidel koos Omarchy for Apple Siliconiga. Vaata [Maci tugi](05-mac-support.md). Ja klaviatuur on su vastu lahke: Omarchy ei kaardista midagi ümber ja Linux kohtleb Command klahvi Superina, nii et Super istub täpselt seal, kus Cmd alati oli. Su pöial ei märkagi kolimist.

### Anna sellele kaks nädalat

Instinktid kanduvad üle kiiremini, kui arvaksid. Sirvi [kiirklahvide](10-hotkeys.md) peatükki üks kord ja alati, kui mõni seos meelest läheb, vajuta `Super + K`. See näitab sulle neid kõiki. See on ainus kiirklahv, mille sa tegelikult pead pähe õppima.
