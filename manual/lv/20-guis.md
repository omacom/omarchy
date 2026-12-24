# Darbvirsmas lietotnes

Tās ir grafiskās lietotnes, kas nāk kopā ar Omarchy, lietām, ko labāk darīt nevis terminālī. Lielāko daļu palaiž no Omarchy izvēlnes (`Super + Space`, pēc tam ieraksta nosaukumu), un tām, ko lietosi ikdienā, ir savs karstais taustiņš. Pārlūkiem ir [sava nodaļa](18-browsers.md), tāpat kā [tīmekļa lietotnēm](19-web-apps.md) un [termināļa lietotnēm](29-tuis.md).

## Faili un diski

### Files

Files (Folio) ir grafiskais failu pārvaldnieks. `Super + Shift + F` to atver, un `Super + Shift + Alt + F` to atver direktorijā, kurā atrodas tavs terminālis, kas ietaupa daudz klikšķu. `Ctrl + L` ļauj ierakstīt ceļu, un, nospiežot `Space` uz jebkura faila, vari to priekšskatīt pilnā izmērā, to neatverot.

![Files rāda Pictures mapi kolonnās ar atlasītā attēla priekšskatījumu un informāciju](images/guis-folio.webp)

Pievieno USB atmiņu vai SD karti, un tā tiek pievienota automātiski, tāpēc vienkārši parādās sānjoslā. Sarežģītākām darbībām — diska formatēšanai, SMART veselības pārbaudei, nodalījumu izveidei — palaid _Disks_ no Omarchy izvēlnes (`Super + Space`). SMART ir paša diska veselības atskaite.

Šifrēts disks, kad to pievieno, prasa paroli. Lai disks atbloķētos pats:

1. Pievieno tam atslēgas failu ar `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Atrod šifrētā nodalījuma UUID ar `lsblk -dno UUID /dev/sdX1`.
3. Ieliec atslēgas failu vietā `~/.config/omarchy/drive-keys/<UUID>`, lai to varētu lasīt tikai tu (`chmod 600`).

Ja šī atslēgas faila trūkst vai tas tiek noraidīts, tev kā parasti prasīs paroli.

Dubultklikšķis ievēro saprātīgus noklusējumus: attēli, video un mūzika atveras Omaview, PDF faili — Document Viewer, Markdown — Omawrite, bet vienkāršs teksts — tavā redaktorā, Plain, ja vien sadaļā _Setup > Defaults > Editor_ neizvēlies citu.

#### Citi datori, tīkla koplietojumi un tālruņi

Datori tavā [Tailscale](36-networking.md#tailscale) tīklā paši parādās Files sānjoslā un atveras, izmantojot SFTP. Tas ir vienkāršākais veids, kā sasniegt savus datorus.

Windows koplietojumam vai NAS vispirms terminālī vajadzīga viena komanda. Omarchy jau ir viss nepieciešamais, lai tos pievienotu, bet Files tam nav pogas:

```
gio mount smb://nas.local/photos
```

Tas prasa lietotājvārdu un paroli, ja koplietojums to vēlas. Pēc tam koplietojums parādās kā mape zem `/run/user/$UID/gvfs/`, ko vari atvērt Files, nospiežot `Ctrl + L` un ierakstot šo ceļu, un piespraust ar `Ctrl + P`, lai nākamreiz tas būtu viena klikšķa attālumā. NFS darbojas tāpat ar `nfs://server/path`. `gio mount -u smb://nas.local/photos` to atvieno.

Android tālrunis darbojas tāpat, izmantojot USB kabeli. Iestati tālrunī _File transfer_, kad tas jautā, kam kabelis paredzēts, pēc tam palaid `gio mount -li`, lai redzētu tā adresi (tā sākas ar `mtp://`), pievieno to ar `gio mount`, un tā krātuve parādās tajā pašā mapē.

iPhone tālruņi, izmantojot kabeli, netiek atbalstīti. Tā vietā izmanto [LocalSend](#localsend), kas darbojas ar jebkuru tālruni tajā pašā Wi-Fi tīklā un kam kabelis vispār nav vajadzīgs.

#### Faila atvēršana citā lietotnē

Lai atvērtu vienu failu nevis noklusējuma lietotnē, bet citā, ar labo pogu noklikšķini uz tā Files (vai nospied `Alt + Enter`) un izvēlies to atvērt ar citu lietotni.

Tavs pārlūks, terminālis un redaktors tiek izvēlēti sadaļā _Setup > Defaults_ Omarchy izvēlnē, un katra lietotne ievēro šo izvēli.

Jebkuram citam faila tipam noklusējumu maina no termināļa. Piemēram, tu vēlies, lai PDF faili atvērtos Chrome, nevis Document Viewer:

1. Pajautā, kāds faila tips tas ir: `xdg-mime query filetype ~/Documents/report.pdf` atbild `application/pdf`.
2. Atrod lietotnes nosaukumu: `ls /usr/share/applications ~/.local/share/applications` uzskaita katru lietotni kā `.desktop` failu, un Chrome fails ir `google-chrome.desktop`.
3. Savieno abus kopā: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parāda, kas pašlaik ir iestatīts.

### Disktree

Kad disks piepildās un tev nav ne jausmas, kas to apēd, palaid [Disktree](https://github.com/tobi/disktree) no Omarchy izvēlnes (`Super + Space`). Tas parāda tavas mājas direktorijas grafisku koka karti. Lielāki bloki aizņem vairāk vietas; pārvietojies pa direktorijām ar tastatūru vai peli, atzīmē, kam jāiet, un pārskati savas izvēles, pirms kaut ko izdzēs. Palaid `disktree --disk`, lai skenētu visu disku.

## Rakstīšana un birojs

### Plain

[Plain](https://github.com/omacom/plain) ir paša Omarchy īpaši vienkāršais teksta redaktors konfigurācijas failiem ar parastiem taustiņiem, piemēram, `Ctrl + S`, `Ctrl + Z` un `Ctrl + F`. Tas ir noklusējuma redaktors jaunās instalācijās, tāpēc tas atver konfigurācijas un teksta failus, ja vien sadaļā _Setup > Defaults > Editor_ neizvēlies citu.

![Plain rediģē Lua konfigurācijas failu ar failu sarakstu sānjoslā](images/guis-plain.webp)

Plain palaiž ar `Super + Shift + N` vai kā _Text Editor_, izmantojot Omarchy izvēlni (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ir paša Omarchy īpaši vienkāršā Markdown rakstīšanas lietotne. Nekādu krātuvju, nekādu spraudņu, tikai tu un vārdi.

Omawrite palaiž ar `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ir bezmaksas un ļoti paplašināma piezīmju lietotne, kas glabāšanai izmanto vienkāršus Markdown failus.

Obsidian ir bez maksas visiem mērķiem, tostarp personīgai, komerciālai un bezpeļņas lietošanai. Tā piedāvā arī [komerciālu papildinājumu sinhronizācijai](https://obsidian.md/sync) ar mobilajām lietotnēm iOS un Android ierīcēs (skat. [cenas](https://obsidian.md/pricing)).

Obsidian palaiž ar `Super + Shift + O`. Lai tā ievērotu tavu Omarchy motīvu, lietotnē sadaļā _Appearance > Themes_ izvēlies Omarchy motīvu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ir pilnīga biroja programmatūras pakotne ar teksta apstrādi, izklājlapām, prezentācijām, zīmēšanas lietotni un vēl daudz ko citu. Tā ir saderīga ar Microsoft Office failiem, tāpēc tas ir lielisks veids, kā atvērt tos Word dokumentus.

LibreOffice palaiž, izmantojot Omarchy izvēlni (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ir paša Omarchy prezentāciju lietotne. Tavs prezentācijas fails ir viens Markdown fails ar attēliem un video blakus: raksti katru slaidu zem tiešā priekšskatījuma, velc slaidus secībā, pēc tam prezentē pilnekrāna režīmā vai eksportē uz PDF un PowerPoint. Tā pat uztver tavu Omarchy motīvu.

![Hype rediģē slaidu ar slaidu sīktēliem kreisajā pusē un slaida Markdown zem priekšskatījuma](images/guis-hype.webp)

Hype palaiž, izmantojot Omarchy izvēlni (`Super + Space`). Nospied `?` tajā, lai redzētu visus karstos taustiņus.

### Signed

[Signed](https://github.com/omacom/signed) ir paša Omarchy veids, kā parakstīt PDF failus un tos aizpildīt. Ievieto savu saglabāto parakstu, tekstu un šodienas datumu jebkurā lapas vietā, pēc tam saglabā parakstītu kopiju blakus oriģinālam. Skat. [PDF aizpildīšanu](21-filling-out-pdfs.md), lai uzzinātu, kā.

![Signed ar nomas līgumu, kas aizpildīts ar datumiem un parakstu](images/guis-signed.webp)

Signed palaiž, izmantojot Omarchy izvēlni (`Super + Space`), vai atver PDF failu ar to no failu pārvaldnieka.

## Attēli, video un mūzika

### Omaview

[Omaview](https://github.com/omacom/omaview) ir paša Omarchy attēlu skatītājs un multivides atskaņotājs: viens logs taviem fotoattēliem, video un mūzikai. Atver fotoattēlu, un bulttaustiņi pāriet cauri pārējiem tās mapes failiem, `N` un `P` dara to jebkam, bet `Ctrl + M` parāda visu mapi kā režģi. Tas parāda arī HEIC, AVIF un JPEG XL fotoattēlus un turpina no vietas, kur apstājies jebkurā garā failā.

![Omaview rāda attēlu mapi kā sīktēlu režģi](images/guis-omaview.webp)

Nospied `F` pilnekrāna režīmam, `E`, lai rediģētu attēlu Omasnap vai apgrieztu video Omacut, `Ctrl + P`, lai izdrukātu attēlu, un `Delete`, lai pārvietotu failu uz Trash (`Ctrl + Z` to atgriež atpakaļ). Nospied `?` tajā, lai redzētu visus karstos taustiņus.

Omaview palaiž kā _Media Viewer_, izmantojot Omarchy izvēlni (`Super + Space`), vai vienkārši veic dubultklikšķi uz attēla, video vai dziesmas failu pārvaldniekā.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ir paša Omarchy video apgriezējs. Kad tev vajag tikai nogriezt klipa sākumu un beigas, tas pārspēj pilnvērtīga video redaktora palaišanu.

Omacut palaiž, izmantojot Omarchy izvēlni (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ir paša Omarchy tīmekļa kameras ierakstītājs. Izvēlies kameru un mikrofonu vienreiz, pēc tam nospied `Space`, lai ierakstītu, un vēlreiz, lai apturētu un atsāktu to pašu ierakstu. Tas vienmēr ieraksta kameras augstākajā izšķirtspējā ar tiešu mikrofona līmeņa mērītāju, lai pirms sākšanas varētu pārbaudīt līmeņus.

Apturi ierakstu, un tas uzreiz atveras iebūvētajā redaktorā. Veic dubultklikšķi uz klipa, lai to sadalītu, velc rokturus, lai apgrieztu katru daļu, un noņem daļas, kuras nevēlies. Pēc tam saglabā to kā MP4. Tavs oriģinālais ieraksts tiek saglabāts, līdz tu to izmet, tāpēc vienmēr vari atgriezties un sagriezt to citādi.

Monologue palaiž, izmantojot Omarchy izvēlni (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) veido attēlus, video klipus un dziesmas tavā datorā ar Omarchy [vietējiem modeļiem](32-ai.md#local-models). Apraksti attēlu un skaties, kā tas parādās, pēc tam maini to, sakot, kam jāmainās.

![Fantasi rāda ģenerētu attēlu ar agrākiem rezultātiem sānos](images/guis-fantasi.webp)

Fantasi palaiž, izmantojot Omarchy izvēlni (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) atskaņo bezgalīgu mūziku žanrā, ko izvēlies, ko tavā datorā veido vietējais mūzikas modelis.

![Flowtunes atskaņo lo-fi melodiju ar viļņveida formu un atskaņošanas vadīklām](images/guis-flowtunes.webp)

Flowtunes palaiž, izmantojot Omarchy izvēlni (`Super + Space`).

## Kopīgošana un ziņojumapmaiņa

### LocalSend

[LocalSend](https://localsend.org/) ļauj sūtīt failus uz citām ierīcēm tajā pašā tīklā, kurās darbojas šī lietotne, līdzīgi kā Apple AirDrop. Tomēr tā darbojas vairākās platformās, tāpēc vari sūtīt failus uz Windows, macOS, Android, iOS un, protams, Linux ierīcēm un no tām.

Vari atvērt Share izvēlni ar `Super + Ctrl + S` vai sadaļā _Trigger > Share_ Omarchy izvēlnē. Tā piedāvā četras iespējas:

- **Clipboard** nosūta visu, ko esi nokopējis, kā teksta failu. Lieliski piemērots, lai saiti vai fragmentu nogādātu tālrunī, nesūtot sev e-pastu.
- **File** atver failu atlasītāju, kurā vari izvēlēties vairākus vienlaikus.
- **Folder** nosūta visu direktoriju.
- **Receive** atver pašu LocalSend, lai cita ierīce varētu kaut ko nosūtīt tev.

Tas pats darbojas no termināļa ar `omarchy share clipboard`, `omarchy share file [path]` un `omarchy share folder [path]`. Izlaid ceļu, un iegūsi atlasītāju.

Vari sūtīt arī tieši no failu pārvaldnieka: ar labo pogu noklikšķini uz jebkuras atlases Files un kopīgo to ar LocalSend.

Omarchy ugunsmūris pēc noklusējuma ir slēgts, izņemot LocalSend portu, tāpēc jaunā instalācijā tas darbojas uzreiz. Skat. [drošību](49-security.md).

### Signal

[Signal](https://signal.org/) ir pilnīgas šifrēšanas ziņojumapmaiņas pionieris un lieliska saziņas iespēja ikvienam, kurš nevēlas izmantot kādu no lielajiem tehnoloģiju konglomerātiem.

Signal palaiž ar `Super + Shift + G`. Tā nav daļa no pamata instalācijas, tāpēc pirmo reizi, kad nospiestu šo taustiņu, Omarchy piedāvās to instalēt tev (tā ir arī sadaļā _Install > Service_ Omarchy izvēlnē).

## Utilītas un spēles

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ir paša Omarchy kalkulators, kas atveras peldošā logā.

Omacalc palaiž ar `Super + Shift + Q` (vai kalkulatora taustiņu, ja tavai tastatūrai tāds ir).

### Aether

[Aether](https://github.com/bjarneo/aether) ir motīvu lietotne, kas var iegūt krāsas no fona attēla un pārvērst tās pilnīgā, saskaņotā motīvā. Tas ir vienkāršākais veids, kā [izveidot savu motīvu](43-making-your-own-theme.md).

Aether palaiž, izmantojot Omarchy izvēlni (`Super + Space`).

### Game Vibes

Game Vibes sadaļā Omarchy izvēlnē (`Super + Space`) dzīvo Omarchy mazās spēles. Katra ir viena tīmekļa lapa, kas ievēro tavu motīvu:

![Game Vibes palaišanas programma ar atlasītu Cards un vēl spēlēm pa labi](images/guis-game-vibes.webp)

- **Checkmate** ir 3D šaha spēle pret draugu vai iebūvēto pretinieku.
- **Cards** ir Klondike pasjanss.
- **Death Wish** ir pikseļu precīza platformas spēle desmit istabās, kas pilnas ar durkļiem un zāģiem.
- **Neon Swarm** ir arkādes šaušanas spēle.

Game Vibes atveras pilnekrāna režīmā: `Super + F` padara to par logu, un `Super + W` to aizver.

| Taustiņš | Funkcija |
| --- | --- |
| Bultiņas un `Return` | Izvēlēties spēli |
| `Esc` no spēles sākuma ekrāna vai `Q`, kad tā ir apturēta | Atgriezties sarakstā |
| `N` sarakstā | Sākt jaunu spēli ar savu [aģentu](32-ai.md) |
| `T` sarakstā | Mainīt palaišanas programmas motīvu: Cracktro, Synthwave, Arcade vai Terminal |
| `V` uz spēles | Atvērt to ar aģenta tērzēšanu blakus un turpināt darbu pie tās tiešraidē |

Spēles, ko izveido ar aģentu, parādās arī šeit: aģentu panelī izvēlies _Make something cool > Game_ un apraksti vienu vai nosauc spēli, kas jau ir Game Vibes, lai turpinātu darbu pie tās. Aģents to nokopē uz `~/Games/vibes`, kur tā ir tava un vari to mainīt, un atver to, kad darbs pabeigts. Šo kopiju vari izveidot pats ar `omarchy games vibes copy <game>`.

Spēle, ar ko dalās kāds cits, instalējas kā motīvs: izvēlies _Install > Gaming > Game Vibes_ un ielīmē tās git adresi vai palaid `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ to atkal noņem, bet _Update > Game Vibes Games_ iegūst jaunas versijas. Spēles izmanto three.js kopiju, kas nāk kopā ar Omarchy, tāpēc tās var spēlēt bez savienojuma.
