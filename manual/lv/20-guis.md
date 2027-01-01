# Darbvirsmas lietotnes

Šīs ir grafiskās lietotnes, kas nāk komplektā ar Omarchy, tām lietām, ko tu labprātāk nedarītu terminālī. Lielāko daļu palaiž no Omarchy izvēlnes (`Super + Space`, pēc tam ieraksti nosaukumu), un tām, ko lietosi ikdienā, ir savs karstais taustiņš. Pārlūkprogrammām ir [sava nodaļa](18-browsers.md), tāpat arī [tīmekļa lietotnēm](19-web-apps.md) un [termināļa lietotnēm](29-tuis.md).

## Faili un diski

### Files

Files (Folio) ir grafiskais failu pārvaldnieks. `Super + Shift + F` to atver, un `Super + Shift + Alt + F` to atver direktorijā, kurā atrodas tavs terminālis, kas ietaupa daudz klikšķināšanas. Ar `Ctrl + L` vari ierakstīt ceļu, un, nospiežot `Space` uz jebkura faila, to priekšskata pilnā izmērā, to neatverot.

![Files, kurā mape Pictures rādīta kolonnās ar atlasītā attēla priekšskatījumu un informāciju](images/guis-folio.webp)

Pievieno USB zibatmiņu vai SD karti, un tā tiek piemontēta automātiski, tāpēc tā vienkārši parādās sānjoslā. Kaut kam sarežģītākam — diska formatēšanai, SMART veselības pārbaudei, nodalījumu izveidei — palaid _Disks_ no Omarchy izvēlnes (`Super + Space`). SMART ir paša diska veselības atskaite.

Šifrēts disks, kad to pievieno, prasa savu paroli. Lai kāds atbloķētos pats:

1. Pievieno tam atslēgas failu ar `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Atrodi šifrētā nodalījuma UUID ar `lsblk -dno UUID /dev/sdX1`.
3. Ieliec atslēgas failu vietā `~/.config/omarchy/drive-keys/<UUID>`, lasāmu tikai tev (`chmod 600`).

Ja šī atslēgas faila nav vai tas tiek noraidīts, tev kā parasti prasa paroli.

Divkāršs klikšķis seko saprātīgiem noklusējumiem: attēli, video un mūzika atveras Omaview, PDF faili — Document Viewer, Markdown — Omawrite, un vienkāršs teksts — tavā redaktorā, Plain, ja vien sadaļā _Setup > Defaults > Editor_ neizvēlies citu.

#### Citi datori, tīkla koplietojumi un tālruņi

Iekārtas tavā [Tailscale](36-networking.md#tailscale) tīklā pašas parādās Files sānjoslā un atveras, izmantojot SFTP. Tas ir vienkāršākais veids, kā sasniegt savus datorus.

Windows koplietojumam vai NAS vispirms vajag vienu komandu terminālī. Omarchy komplektā ir viss, kas vajadzīgs to piemontēšanai, bet Files tam nav pogas:

```
gio mount smb://nas.local/photos
```

Tas prasa lietotājvārdu un paroli, ja koplietojums tos pieprasa. Koplietojums pēc tam parādās kā mape mapē `/run/user/$UID/gvfs/`, ko vari atvērt Files, nospiežot `Ctrl + L` un ierakstot šo ceļu, un piespraust ar `Ctrl + P`, lai nākamreiz pietiktu ar vienu klikšķi. NFS darbojas tāpat ar `nfs://server/path`. `gio mount -u smb://nas.local/photos` to atvieno.

Android tālrunis darbojas tāpat, izmantojot USB kabeli. Iestati tālrunī _File transfer_, kad tas jautā, kam kabelis paredzēts, pēc tam palaid `gio mount -li`, lai redzētu tā adresi (tā sākas ar `mtp://`), piemontē to ar `gio mount`, un tā krātuve parādās tajā pašā mapē.

iPhone tālruņi, izmantojot kabeli, netiek atbalstīti. Tā vietā izmanto [LocalSend](#localsend), kas darbojas ar jebkuru tālruni tajā pašā Wi-Fi tīklā un kam kabelis nemaz nav vajadzīgs.

#### Faila atvēršana citā lietotnē

Lai atvērtu vienu failu kaut kur citur, nevis noklusējuma lietotnē, ar labo pogu noklikšķini uz tā Files (vai nospied `Alt + Enter`) un izvēlies to atvērt ar citu lietotni.

Savu pārlūkprogrammu, termināli un redaktoru izvēlies sadaļā _Setup > Defaults_ Omarchy izvēlnē, un katra lietotne seko šai izvēlei.

Jebkuram citam faila veidam noklusējumu maini no termināļa. Pieņemsim, ka vēlies, lai PDF faili atvērtos Chrome, nevis Document Viewer:

1. Pajautā, kāda veida fails tas ir: `xdg-mime query filetype ~/Documents/report.pdf` atbild `application/pdf`.
2. Atrodi lietotnes nosaukumu: `ls /usr/share/applications ~/.local/share/applications` uzskaita katru lietotni kā `.desktop` failu, un Chrome fails ir `google-chrome.desktop`.
3. Saliec abus kopā: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parāda, kas pašlaik ir iestatīts.

### Disktree

Kad disks piepildās un tev nav ne jausmas, kas to apēd, palaid [Disktree](https://github.com/tobi/disktree) no Omarchy izvēlnes (`Super + Space`). Tas rāda tavas mājas direktorijas grafisku koka karti. Lielāki bloki aizņem vairāk vietas; staigā pa direktorijām ar tastatūru vai peli, atzīmē, kam jāiet, un pārskati savu izvēli, pirms kaut ko noņem. Palaid `disktree --disk`, lai skenētu visu disku.

## Rakstīšana un birojs

### Plain

[Plain](https://github.com/omacom/plain) ir paša Omarchy ārkārtīgi vienkāršais teksta redaktors konfigurācijas failiem, ar parastiem taustiņiem, piemēram, `Ctrl + S`, `Ctrl + Z` un `Ctrl + F`. Tas ir noklusējuma redaktors jaunās instalācijās, tāpēc tas atver konfigurācijas un teksta failus, ja vien sadaļā _Setup > Defaults > Editor_ neizvēlies citu.

![Plain, kurā tiek rediģēts Lua konfigurācijas fails ar failu sarakstu sānjoslā](images/guis-plain.webp)

Plain palaiž ar `Super + Shift + N` vai kā _Text Editor_ Omarchy izvēlnē (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ir paša Omarchy ārkārtīgi vienkāršā Markdown rakstīšanas lietotne. Nekādu glabātavu, nekādu spraudņu, tikai tu un vārdi.

Omawrite palaiž ar `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ir bezmaksas un ļoti paplašināma piezīmju lietotne, kas glabāšanai izmanto vienkāršus Markdown failus.

Obsidian ir bezmaksas visiem mērķiem, tostarp personīgai, komerciālai un bezpeļņas lietošanai. Tas piedāvā arī [komerciālu sinhronizēšanas papildinājumu](https://obsidian.md/sync) ar mobilajām lietotnēm iOS un Android sistēmās (skatīt [cenas](https://obsidian.md/pricing)).

Obsidian palaiž ar `Super + Shift + O`. Lai tas sekotu tavai Omarchy tēmai, lietotnē sadaļā _Appearance > Themes_ izvēlies Omarchy tēmu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ir pilnīga biroja pakotne ar tekstapstrādi, izklājlapām, prezentācijām, zīmēšanas lietotni un vēl daudz ko citu. Tā ir saderīga ar Microsoft Office failiem, tāpēc tas ir lielisks veids, kā varēt atvērt tos Word dokumentus.

LibreOffice palaiž Omarchy izvēlnē (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ir paša Omarchy prezentāciju lietotne. Tavs slaidu komplekts ir viens Markdown fails ar tā attēliem un video blakus: raksti katru slaidu zem tiešā priekšskatījuma, velc slaidus vajadzīgajā secībā, pēc tam prezentē pilnekrānā vai eksportē uz PDF un PowerPoint. Tas pat uztver tavu Omarchy tēmu.

![Hype, kurā tiek rediģēts slaids, ar slaidu sīktēliem kreisajā pusē un slaida Markdown zem priekšskatījuma](images/guis-hype.webp)

Hype palaiž Omarchy izvēlnē (`Super + Space`). Nospied tajā `?`, lai redzētu katru karsto taustiņu.

### Signed

[Signed](https://github.com/omacom/signed) ir paša Omarchy veids, kā parakstīt PDF failus un tos aizpildīt. Ieliec savu saglabāto parakstu, tekstu un šodienas datumu jebkurā vietā lapā, pēc tam saglabā parakstītu kopiju blakus oriģinālam. Kā to darīt, skatīt sadaļā [PDF failu aizpildīšana](21-filling-out-pdfs.md).

![Signed ar nomas līgumu, kas aizpildīts ar datumiem un parakstu](images/guis-signed.webp)

Signed palaiž Omarchy izvēlnē (`Super + Space`) vai atver ar to PDF failu no failu pārvaldnieka.

## Attēli, video un mūzika

### Omaview

[Omaview](https://github.com/omacom/omaview) ir paša Omarchy attēlu skatītājs un multivides atskaņotājs: viens logs taviem fotoattēliem, video un mūzikai. Atver fotoattēlu, un bulttaustiņi iziet cauri pārējai tā mapei, `N` un `P` to dara jebkam, un `Ctrl + M` rāda visu mapi kā režģi. Tas rāda arī HEIC, AVIF un JPEG XL fotoattēlus un turpina no vietas, kur apstājies jebkurā garā ierakstā.

![Omaview, kurā attēlu mape rādīta kā sīktēlu režģis](images/guis-omaview.webp)

Nospied `F`, lai ieslēgtu pilnekrānu, `E`, lai rediģētu attēlu Omasnap vai apgrieztu video Omacut, `Ctrl + P`, lai izdrukātu attēlu, un `Delete`, lai pārvietotu failu uz Trash (`Ctrl + Z` to atgriež atpakaļ). Nospied tajā `?`, lai redzētu katru karsto taustiņu.

Omaview palaiž kā _Media Viewer_ Omarchy izvēlnē (`Super + Space`) vai vienkārši veic dubultklikšķi uz attēla, video vai dziesmas failu pārvaldniekā.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ir paša Omarchy video apgriezējs. Kad tev vajag tikai nogriezt klipa sākumu un beigas, tas ir labāk nekā palaist pilnu video redaktoru.

Omacut palaiž Omarchy izvēlnē (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ir paša Omarchy tīmekļa kameras ierakstītājs. Vienreiz izvēlies savu kameru un mikrofonu, pēc tam nospied `Space`, lai ierakstītu, un vēlreiz, lai pauzētu un atsāktu to pašu uzņēmumu. Tas vienmēr ieraksta tavas kameras augstākajā izšķirtspējā, ar tiešo mikrofona līmeņa mērītāju, lai pirms sākšanas varētu pārbaudīt savus līmeņus.

Apturi uzņēmumu, un tas uzreiz atveras iebūvētajā redaktorā. Veic dubultklikšķi uz klipa, lai to sadalītu, velc rokturus, lai apgrieztu katru gabalu, un noņem daļas, ko nevēlies. Pēc tam saglabā to kā MP4. Tavs oriģinālais ieraksts tiek saglabāts, līdz to izmet, tāpēc vienmēr vari atgriezties un to sagriezt citādi.

Monologue palaiž Omarchy izvēlnē (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) veido attēlus, videoklipus un dziesmas tavā paša datorā ar Omarchy [lokālajiem modeļiem](32-ai.md#local-models). Apraksti attēlu un skaties, kā tas parādās, pēc tam maini to, pasakot, kam jāmainās.

![Fantasi, kurā rādīts ģenerēts attēls ar agrākiem rezultātiem sānos](images/guis-fantasi.webp)

Fantasi palaiž Omarchy izvēlnē (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) atskaņo bezgalīgu mūziku žanrā, ko izvēlies, ko tavā paša datorā veido lokālais mūzikas modelis.

![Flowtunes, kurā tiek atskaņota lo-fi melodija ar viļņformu un atskaņošanas vadīklām](images/guis-flowtunes.webp)

Flowtunes palaiž Omarchy izvēlnē (`Super + Space`).

## Koplietošana un ziņojumapmaiņa

### LocalSend

[LocalSend](https://localsend.org/) ļauj sūtīt failus uz citām ierīcēm tajā pašā tīklā, kurās darbojas šī lietotne, līdzīgi kā Apple AirDrop. Tomēr tā ir starpplatformu, tāpēc vari sūtīt failus uz Windows, macOS, Android, iOS un, protams, Linux un saņemt no tām.

Share izvēlni vari atvērt ar `Super + Ctrl + S` vai sadaļā _Trigger > Share_ Omarchy izvēlnē. Tā piedāvā četras iespējas:

- **Clipboard** nosūta visu, ko esi nokopējis, kā teksta failu. Lieliski piemērots, lai dabūtu saiti vai fragmentu savā tālrunī, nesūtot sev e-pastu.
- **File** atver failu atlasītāju, kurā vari atlasīt vairākus uzreiz.
- **Folder** nosūta veselu direktoriju.
- **Receive** atver pašu LocalSend, lai cita ierīce varētu kaut ko nosūtīt tev.

Tas pats darbojas no termināļa ar `omarchy share clipboard`, `omarchy share file [path]` un `omarchy share folder [path]`. Izlaid ceļu, un iegūsi atlasītāju.

Vari sūtīt arī tieši no failu pārvaldnieka: ar labo pogu noklikšķini uz jebkuras atlases Files un koplieto to ar LocalSend.

Omarchy ugunsmūris pēc noklusējuma ir slēgts, izņemot LocalSend portu, tāpēc tas darbojas uzreiz jaunā instalācijā. Skatīt [drošību](49-security.md).

### Signal

[Signal](https://signal.org/) ir pilnīgas šifrēšanas ziņojumapmaiņas pionieris un lieliska saziņas iespēja ikvienam, kurš labprātāk neietu caur kādu no lielajiem tehnoloģiju konglomerātiem.

Signal palaiž ar `Super + Shift + G`. Tas nav daļa no pamata instalācijas, tāpēc pirmo reizi, kad to nospiedīsi, Omarchy piedāvās to instalēt tavā vietā (tas ir arī sadaļā _Install > Service_ Omarchy izvēlnē).

## Utilītas un spēles

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ir paša Omarchy kalkulators, kas atveras peldošā logā.

Omacalc palaiž ar `Super + Shift + Q` (vai kalkulatora taustiņu, ja tavai tastatūrai tāds ir).

### Aether

[Aether](https://github.com/bjarneo/aether) ir tēmu lietotne, kas var iegūt krāsas no fona attēla un pārvērst tās pilnīgā, saskaņotā tēmā. Tas ir vienkāršākais veids, kā [izveidot savu tēmu](43-making-your-own-theme.md).

Aether palaiž Omarchy izvēlnē (`Super + Space`).

### Game Vibes

Game Vibes Omarchy izvēlnē (`Super + Space`) ir vieta, kur dzīvo Omarchy mazās spēles. Katra ir viena tīmekļa lapa, kas seko tavai tēmai:

![Game Vibes palaidējs ar atlasītu Cards un vēl spēlēm pa labi](images/guis-game-vibes.webp)

- **Checkmate** ir 3D šaha spēle pret draugu vai iebūvēto pretinieku.
- **Cards** ir Klondike pasjanss.
- **Death Wish** ir pikseļu precizitātes platformas spēle desmit telpās, kas pilnas ar smailēm un zāģiem.
- **Neon Swarm** ir arkādes šaušanas spēle.

Game Vibes atveras pilnekrānā: `Super + F` to padara par logu, un `Super + W` to aizver.

| Taustiņš | Funkcija |
| --- | --- |
| Bulttaustiņi un `Return` | Izvēlēties spēli |
| `Esc` spēles titulekrānā vai `Q`, kamēr tā ir pauzēta | Atgriezties sarakstā |
| `N` sarakstā | Sākt jaunu spēli ar savu [aģentu](32-ai.md) |
| `T` sarakstā | Pārslēgt palaidēja tēmu: Cracktro, Synthwave, Arcade vai Terminal |
| `V` uz spēles | Atvērt to ar aģenta tērzēšanu blakus un turpināt pie tās strādāt reāllaikā |

Spēles, ko veido ar aģentu, parādās arī šeit: aģentu panelī izvēlies _Vibe Studios > Game_ un apraksti kādu, vai nosauc spēli, kas jau ir Game Vibes, lai turpinātu darbu pie tās. Aģents to iekopē `~/Games/vibes`, kur tā ir tava un to vari mainīt, un atver to, kad ir pabeidzis. Šo kopiju vari izveidot pats ar `omarchy games vibes copy <game>`.

Spēle, ar ko dalās kāds cits, instalējas kā tēma: izvēlies _Install > Gaming > Game Vibes_ un ielīmē tās git adresi vai palaid `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ to atkal izņem, un _Update > Game Vibes Games_ iegūst jaunas versijas. Spēles izmanto three.js kopiju, kas nāk komplektā ar Omarchy, tāpēc tās spēlējas bez savienojuma.
