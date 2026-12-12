# Darbvirsmas lietotnes

Šīs ir Omarchy iekļautās grafiskās lietotnes tām lietām, ko labāk nedarīt terminālī. Lielāko daļu palaiž no Omarchy izvēlnes (`Super + Space`, pēc tam ieraksti nosaukumu), un tām, ko izmantosi ikdienā, ir savs karstais taustiņš. Pārlūkiem ir [sava nodaļa](18-browsers.md), tāpat arī [tīmekļa lietotnēm](19-web-apps.md) un [termināļa lietotnēm](29-tuis.md).

## Faili un diski

### Files

Files (Folio) ir grafiskais failu pārvaldnieks. `Super + Shift + F` to atver, un `Super + Shift + Alt + F` to atver tajā direktorijā, kurā pašlaik atrodas tavs terminālis, kas ietaupa daudz klikšķu. `Ctrl + L` ļauj ierakstīt ceļu, un, nospiežot `Space` uz jebkura faila, to var priekšskatīt pilnā izmērā, neatverot to.

![Files rāda Pictures mapi kolonnās ar atlasītā attēla priekšskatījumu un informāciju](images/guis-folio.webp)

Pievieno USB atmiņu vai SD karti, un tā tiek piemontēta automātiski, tāpēc vienkārši parādās sānjoslā. Visam sarežģītākam — diska formatēšanai, SMART veselības pārbaudei, partīciju izveidei — palaid _Disks_ no Omarchy izvēlnes (`Super + Space`). SMART ir paša diska veselības atskaite.

Šifrēts disks, kad to pievieno, prasa paroli. Lai kāds atslēgtos pats no sevis:

1. Pievieno tam atslēgas failu ar `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Atrodi šifrētās partīcijas UUID ar `lsblk -dno UUID /dev/sdX1`.
3. Noliec atslēgas failu vietā `~/.config/omarchy/drive-keys/<UUID>`, lasāmu tikai tev (`chmod 600`).

Ja šī atslēgas faila nav vai tas tiek noraidīts, tev kā parasti prasa paroli.

Dubultklikšķis ievēro saprātīgus noklusējumus: attēli, video un mūzika atveras Omaview, PDF Document Viewer, Markdown Omawrite un vienkāršs teksts tavā redaktorā — Plain, ja vien _Setup > Defaults > Editor_ neizvēlies citu.

#### Citi datori, tīkla koplietojumi un tālruņi

Datori tavā [Tailscale](36-networking.md#tailscale) tīklā paši parādās Files sānjoslā un atveras pār SFTP. Tas ir vienkāršākais veids, kā sasniegt savus datorus.

Windows koplietojumam vai NAS vispirms vajag vienu komandu terminālī. Omarchy ir viss vajadzīgais, lai tos piemontētu, bet Files tam nav pogas:

```
gio mount smb://nas.local/photos
```

Tas prasa lietotājvārdu un paroli, ja koplietojums tos grib. Koplietojums pēc tam parādās kā mape zem `/run/user/$UID/gvfs/`, ko vari atvērt Files, nospiežot `Ctrl + L` un ierakstot šo ceļu, un piespraust ar `Ctrl + P`, lai nākamreiz tas būtu viena klikšķa attālumā. NFS darbojas tāpat ar `nfs://server/path`. `gio mount -u smb://nas.local/photos` to atvieno.

Android tālrunis darbojas tāpat pār USB kabeli. Kad tālrunis jautā, kam kabelis paredzēts, iestati to uz _File transfer_, pēc tam palaid `gio mount -li`, lai redzētu tā adresi (tā sākas ar `mtp://`), piemontē to ar `gio mount`, un tā krātuve parādās tajā pašā mapē.

iPhones pār kabeli netiek atbalstīti. Tā vietā izmanto [LocalSend](#localsend), kas darbojas ar jebkuru tālruni tajā pašā Wi-Fi un kam kabelis vispār nav vajadzīgs.

#### Faila atvēršana citā lietotnē

Lai atvērtu vienu failu kaut kur citur, nevis noklusējumā, ar labo pogu noklikšķini uz tā Files (vai nospied `Alt + Enter`) un izvēlies to atvērt ar citu lietotni.

Savs pārlūks, terminālis un redaktors tiek izvēlēti zem _Setup > Defaults_ Omarchy izvēlnē, un katra lietotne šo izvēli ievēro.

Jebkura cita veida failam noklusējumu maina no termināļa. Teiksim, tu gribi, lai PDF atveras Chrome, nevis Document Viewer:

1. Pajautā, kāda veida fails tas ir: `xdg-mime query filetype ~/Documents/report.pdf` atbild `application/pdf`.
2. Atrodi lietotnes nosaukumu: `ls /usr/share/applications ~/.local/share/applications` uzskaita katru lietotni kā `.desktop` failu, un Chrome tas ir `google-chrome.desktop`.
3. Savieno abus kopā: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parāda, kas pašlaik ir iestatīts.

### Disktree

Kad disks piepildās un tev nav ne jausmas, kas to apēd, palaid [Disktree](https://github.com/tobi/disktree) no Omarchy izvēlnes (`Super + Space`). Tas parāda tavas mājas direktorijas grafisku treemap. Lielāki bloki aizņem vairāk vietas; staigā pa direktorijām ar tastatūru vai peli, atzīmē, kam jāiet, un pirms jebkā izņemšanas pārskati savas izvēles. Palaid `disktree --disk`, lai skenētu visu disku.

## Rakstīšana un birojs

### Plain

[Plain](https://github.com/omacom/plain) ir paša Omarchy pavisam vienkāršais teksta redaktors konfigurācijas failiem ar parastiem taustiņiem, piemēram, `Ctrl + S`, `Ctrl + Z` un `Ctrl + F`. Tā ir noklusējuma redaktors jaunās instalācijās, tāpēc tieši tā atver konfigurācijas un teksta failus, ja vien _Setup > Defaults > Editor_ neizvēlies citu.

![Plain rediģē Lua konfigurācijas failu ar failu sarakstu sānjoslā](images/guis-plain.webp)

Plain palaiž ar `Super + Shift + N` vai kā _Text Editor_ caur Omarchy izvēlni (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ir paša Omarchy pavisam vienkāršā Markdown rakstīšanas lietotne. Nekādu vaultu, nekādu spraudņu, tikai tu un vārdi.

Omawrite palaiž ar `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ir bezmaksas un ļoti paplašināma piezīmju lietotne, kas glabāšanai izmanto vienkāršus Markdown failus.

Obsidian ir bezmaksas visiem mērķiem, tostarp personīgai, komerciālai un bezpeļņas lietošanai. Tā piedāvā arī [komerciālu sinhronizācijas papildinājumu](https://obsidian.md/sync) ar mobilajām lietotnēm iOS un Android (sk. [cenas](https://obsidian.md/pricing)).

Obsidian palaiž ar `Super + Shift + O`. Lai tā sekotu tavai Omarchy tēmai, lietotnē izvēlies Omarchy tēmu caur _Appearance > Themes_.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ir pilnīgs biroja komplekts ar tekstapstrādi, izklājlapām, prezentācijām, zīmēšanas lietotni un vēl daudz ko citu. Tā ir saderīga ar Microsoft Office failiem, tāpēc tas ir lielisks veids, kā varēt atvērt tos Word dokumentus.

LibreOffice palaiž caur Omarchy izvēlni (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ir paša Omarchy prezentāciju lietotne. Tava prezentācija ir viens Markdown fails ar tās attēliem un video blakus: raksti katru slaidu zem tiešā priekšskatījuma, velc slaidus secībā, pēc tam prezentē pilnekrānā vai eksportē uz PDF un PowerPoint. Tā pat uztver tavu Omarchy tēmu.

![Hype rediģē slaidu ar slaidu sīktēliem kreisajā pusē un slaida Markdown zem priekšskatījuma](images/guis-hype.webp)

Hype palaiž caur Omarchy izvēlni (`Super + Space`). Nospied `?` tajā, lai redzētu katru karsto taustiņu.

### Signed

[Signed](https://github.com/omacom/signed) ir paša Omarchy veids, kā parakstīt PDF un tos aizpildīt. Noliec savu saglabāto parakstu, tekstu un šodienas datumu jebkur uz lapas, pēc tam saglabā parakstītu kopiju blakus oriģinālam. Sk. [PDF aizpildīšana](21-filling-out-pdfs.md), kā to darīt.

![Signed ar iznomāšanas līgumu, aizpildītu ar datumiem un parakstu](images/guis-signed.webp)

Signed palaiž caur Omarchy izvēlni (`Super + Space`) vai atver ar to PDF no failu pārvaldnieka.

## Attēli, video un mūzika

### Omaview

[Omaview](https://github.com/omacom/omaview) ir paša Omarchy attēlu skatītājs un multivides atskaņotājs: viens logs tavām fotogrāfijām, video un mūzikai. Atver fotogrāfiju, un bulttaustiņi iet cauri pārējai tās mapei, `N` un `P` to dara jebkam, un `Ctrl + M` parāda visu mapi kā režģi. Tā rāda arī HEIC, AVIF un JPEG XL fotogrāfijas un jebkurā garā saturā turpina no vietas, kur apstājies.

![Omaview rāda attēlu mapi kā sīktēlu režģi](images/guis-omaview.webp)

Nospied `F` pilnekrānam, `E`, lai rediģētu attēlu Omasnap vai apgrieztu video Omacut, `Ctrl + P`, lai izdrukātu attēlu, un `Delete`, lai pārvietotu failu uz Atkritni (`Ctrl + Z` to atnes atpakaļ). Nospied `?` tajā, lai redzētu katru karsto taustiņu.

Omaview palaiž kā _Media Viewer_ caur Omarchy izvēlni (`Super + Space`) vai vienkārši veic dubultklikšķi uz attēla, video vai dziesmas failu pārvaldniekā.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ir paša Omarchy video apgriezējs. Kad tev vajag tikai nogriezt klipa sākumu un beigas, tas pārspēj pilnīga video redaktora palaišanu.

Omacut palaiž caur Omarchy izvēlni (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ir paša Omarchy tīmekļa kameras ierakstītājs. Vienreiz izvēlies savu kameru un mikrofonu, pēc tam nospied `Space`, lai ierakstītu, un vēlreiz, lai pauzētu un atsāktu to pašu uzņemšanu. Tas vienmēr ieraksta tavas kameras augstākajā izšķirtspējā ar tiešu mikrofona līmeņa mērītāju, lai pirms sākšanas varētu pārbaudīt savus līmeņus.

Apturi uzņemšanu, un tā uzreiz atveras iebūvētā redaktorā. Veic dubultklikšķi uz klipa, lai to sadalītu, velc rokturus, lai apgrieztu katru gabalu, un izņem daļas, ko negribi. Pēc tam saglabā to kā MP4. Tavs oriģinālais ieraksts tiek saglabāts, līdz tu to izmet, tāpēc vienmēr vari atgriezties un sagriezt to citādi.

Monologue palaiž caur Omarchy izvēlni (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) ir vienkāršs attēlu rediģēšanas rīks, kas ir lielisks apgriešanai, izmēru mainīšanai un citām vienkāršām manipulācijām. Tikai negaidi Photoshop alternatīvu. Bet tajā joprojām ir Magic Wand un slāņi!

Pinta palaiž caur Omarchy izvēlni (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) veido attēlus, video klipus un dziesmas uz tavas pašas mašīnas ar Omarchy [lokālajiem modeļiem](32-ai.md#local-models). Apraksti attēlu un skaties, kā tas parādās, pēc tam maini to, pasakot, kam jāmainās.

![Fantasi rāda ģenerētu attēlu ar agrākiem rezultātiem sānos](images/guis-fantasi.webp)

Fantasi palaiž caur Omarchy izvēlni (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) atskaņo bezgalīgu mūziku tavā izvēlētajā žanrā, ko uz tavas pašas mašīnas veido lokālais mūzikas modelis.

![Flowtunes atskaņo lo-fi melodiju ar viļņu formu un atskaņošanas vadīklām](images/guis-flowtunes.webp)

Flowtunes palaiž caur Omarchy izvēlni (`Super + Space`).

## Kopīgošana un ziņojumapmaiņa

### LocalSend

[LocalSend](https://localsend.org/) ļauj sūtīt failus uz citām ierīcēm tajā pašā tīklā, kurās darbojas šī lietotne, tāpat kā Apple's AirDrop. Tomēr tā ir starpplatformu, tāpēc vari sūtīt failus uz Windows, macOS, Android, iOS un, protams, Linux un no tiem.

Kopīgošanas izvēlni vari atvērt ar `Super + Ctrl + S` vai zem _Trigger > Share_ Omarchy izvēlnē. Tā piedāvā četras iespējas:

- **Clipboard** nosūta visu, ko esi nokopējis, kā teksta failu. Lieliski, lai tiktu pie saites vai fragmenta uz sava tālruņa, nesūtot sev e-pastu.
- **File** atver failu izvēlētāju, kur vari atlasīt vairākus uzreiz.
- **Folder** nosūta veselu direktoriju.
- **Receive** atver pašu LocalSend, lai cita ierīce varētu kaut ko nosūtīt tev.

Tas pats darbojas no termināļa ar `omarchy share clipboard`, `omarchy share file [path]` un `omarchy share folder [path]`. Atstāj ceļu nost, un iegūsi izvēlētāju.

Vari arī sūtīt tieši no failu pārvaldnieka: ar labo pogu noklikšķini uz jebkuras atlases Files un kopīgo to ar LocalSend.

Omarchy ugunsmūris pēc noklusējuma ir slēgts, izņemot LocalSend portu, tāpēc tas darbojas uzreiz pēc svaigas instalācijas. Sk. [drošību](49-security.md).

### Signal

[Signal](https://signal.org/) ir pilnīgas šifrēšanas ziņojumapmaiņas pionieris un lieliska saziņas iespēja ikvienam, kurš labāk neietu caur kādu no lielajiem tehnoloģiju konglomerātiem.

Signal palaiž ar `Super + Shift + G`. Tā nav daļa no bāzes instalācijas, tāpēc pirmo reizi, kad to nospiest, Omarchy piedāvās to tev instalēt (tā ir arī zem _Install > Service_ Omarchy izvēlnē).

## Utilītas un spēles

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ir paša Omarchy kalkulators, kas atveras peldošā logā.

Omacalc palaiž ar `Super + Shift + Q` (vai kalkulatora taustiņu, ja tavai tastatūrai tāds ir).

### Aether

[Aether](https://github.com/bjarneo/aether) ir tēmu lietotne, kas var izvilkt krāsas no fona attēla un pārvērst tās pilnīgā, saskaņotā tēmā. Tas ir vienkāršākais veids, kā [izveidot pašam savu tēmu](43-making-your-own-theme.md).

Aether palaiž caur Omarchy izvēlni (`Super + Space`).

### Game Vibes

Game Vibes Omarchy izvēlnē (`Super + Space`) ir vieta, kur dzīvo Omarchy mazās spēles. Katra ir viena tīmekļa lapa, kas seko tavai tēmai:

![Game Vibes palaidējs ar atlasītu Cards un vēl spēlēm pa labi](images/guis-game-vibes.webp)

- **Checkmate** ir 3D šaha spēle pret draugu vai iebūvēto pretinieku.
- **Cards** ir Klondike pasjanss.
- **Death Wish** ir pikseļu precīzs platformers ar desmit istabām, pilns ar smailēm un zāģiem.
- **Neon Swarm** ir arkādes šaujamspēle.

Game Vibes atveras pilnekrānā: `Super + F` to padara par logu, un `Super + W` to aizver.

| Taustiņš | Funkcija |
| --- | --- |
| Bulttaustiņi un `Return` | Izvēlēties spēli |
| `Esc` no spēles titulekrāna vai `Q`, kamēr tā ir pauzēta | Atgriezties sarakstā |
| `N` sarakstā | Sākt jaunu spēli ar savu [aģentu](32-ai.md) |
| `V` uz spēles | Atvērt to ar aģenta tērzēšanu blakus un turpināt darbu pie tās reāllaikā |

Ar aģentu veidotās spēles parādās arī šeit: aģentu panelī izvēlies _Make something cool > Game_ un apraksti kādu vai nosauc spēli, kas jau ir Game Vibes, lai turpinātu darbu pie tās. Aģents to iekopē `~/Games/vibes`, kur tā ir tava, ko mainīt, un atver to, kad ir pabeidzis. Šo kopiju vari izveidot pats ar `omarchy games vibes copy <game>`.

Spēle, ar ko dalās kāds cits, instalējas kā tēma: izvēlies _Install > Gaming > Game Vibes_ un ielīmē tās git adresi vai palaid `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ kādu atkal izņem, un _Update > Game Vibes Games_ atnes jaunas versijas. Spēles izmanto three.js kopiju, kas nāk līdzi Omarchy, tāpēc tās spēlējas bez savienojuma.
