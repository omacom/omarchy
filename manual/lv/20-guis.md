# Darbvirsmas lietotnes

Tās ir grafiskās lietotnes, kas nāk komplektā ar Omarchy, lietām, ko labāk nedarīt terminālī. Lielāko daļu palaiž no Omarchy izvēlnes (`Super + Space`, pēc tam ieraksti nosaukumu), un tām, ko lietosi katru dienu, ir savs karstais taustiņš. Pārlūkprogrammām ir [sava nodaļa](18-browsers.md), tāpat arī [tīmekļa lietotnēm](19-web-apps.md) un [termināļa lietotnēm](29-tuis.md).

## Faili un diski

### Files

Files (Folio) ir grafiskais failu pārvaldnieks. `Super + Shift + F` to atver, un `Super + Shift + Alt + F` to atver tajā direktorijā, kurā pašlaik atrodas tavs terminālis, kas ietaupa daudz klikšķināšanas. Ar `Ctrl + L` vari ierakstīt ceļu, un, nospiežot `Space` uz jebkura faila, to priekšskata pilnā izmērā, to neatverot.

![Files ar Pictures mapi kolonnās, ar atlasītā attēla priekšskatījumu un informāciju](images/guis-folio.webp)

Pievieno USB atmiņu vai SD karti, un tā tiek piemontēta automātiski, tāpēc tā vienkārši parādās sānjoslā. Kaut kam sarežģītākam — diska formatēšanai, SMART veselības pārbaudei, nodalījumu izveidei — palaid _Disks_ no Omarchy izvēlnes (`Super + Space`). SMART ir paša diska veselības atskaite.

Šifrēts disks, kad to pievieno, prasa paroli. Lai tas atbloķētos pats:

1. Pievieno tam atslēgas failu ar `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Atrodi šifrētā nodalījuma UUID ar `lsblk -dno UUID /dev/sdX1`.
3. Ieliec atslēgas failu vietā `~/.config/omarchy/drive-keys/<UUID>`, lai to vari lasīt tikai tu (`chmod 600`).

Ja šī atslēgas faila nav vai tas tiek noraidīts, tev kā parasti prasa paroli.

Dubultklikšķis ievēro saprātīgus noklusējumus: attēli, video un mūzika atveras Omaview, PDF faili — Document Viewer, Markdown — Omawrite, un vienkāršs teksts — tavā redaktorā, Plain, ja vien zem _Setup > Defaults > Editor_ neizvēlies citu.

#### Citi datori, tīkla koplietojumi un tālruņi

Tava [Tailscale](36-networking.md#tailscale) tīkla ierīces Files sānjoslā parādās pašas no sevis un atveras pār SFTP. Tas ir vienkāršākais veids, kā sasniegt savus datorus.

Windows koplietojumam vai NAS vispirms vajag vienu komandu terminālī. Omarchy jau nāk ar visu vajadzīgo, lai tos piemontētu, bet Files tam nav pogas:

```
gio mount smb://nas.local/photos
```

Tas prasa lietotājvārdu un paroli, ja koplietojumam tie vajadzīgi. Koplietojums pēc tam parādās kā mape zem `/run/user/$UID/gvfs/`, ko vari atvērt Files, nospiežot `Ctrl + L` un ierakstot šo ceļu, un piespraust ar `Ctrl + P`, lai nākamreiz pietiktu ar vienu klikšķi. NFS darbojas tāpat ar `nfs://server/path`. `gio mount -u smb://nas.local/photos` to atvieno.

Android tālrunis darbojas tāpat pār USB kabeli. Iestati tālrunī _File transfer_, kad tas jautā, kam kabelis paredzēts, pēc tam palaid `gio mount -li`, lai redzētu tā adresi (tā sākas ar `mtp://`), piemontē to ar `gio mount`, un tā krātuve parādās tajā pašā mapē.

iPhone pār kabeli netiek atbalstīts. Tā vietā izmanto [LocalSend](#localsend), kas darbojas ar jebkuru tālruni tajā pašā Wi-Fi un kam kabelis vispār nav vajadzīgs.

#### Faila atvēršana citā lietotnē

Lai atvērtu kādu failu kaut kur citur, nevis noklusējumā, noklikšķini uz tā Files ar labo pogu (vai nospied `Alt + Enter`) un izvēlies to atvērt ar citu lietotni.

Tavs pārlūks, terminālis un redaktors tiek izvēlēti zem _Setup > Defaults_ Omarchy izvēlnē, un katra lietotne ievēro šo izvēli.

Jebkuram citam faila veidam noklusējumu maina no termināļa. Teiksim, tu gribi, lai PDF faili atveras Chrome, nevis Document Viewer:

1. Pajautā, kāds faila veids tas ir: `xdg-mime query filetype ~/Documents/report.pdf` atbild `application/pdf`.
2. Atrodi lietotnes nosaukumu: `ls /usr/share/applications ~/.local/share/applications` uzskaita katru lietotni kā `.desktop` failu, un Chrome fails ir `google-chrome.desktop`.
3. Savieno abus kopā: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` parāda, kas pašlaik ir iestatīts.

### Disktree

Kad disks piepildās un tev nav ne jausmas, kas to apēd, palaid [Disktree](https://github.com/tobi/disktree) no Omarchy izvēlnes (`Super + Space`). Tas parāda tavas mājas direktorijas grafisku koka karti. Lielāki bloki aizņem vairāk vietas; staigā pa direktorijām ar tastatūru vai peli, atzīmē, kam jāiet projām, un pārskati savas izvēles, pirms kaut ko dzēs. Palaid `disktree --disk`, lai skenētu visu disku.

## Rakstīšana un birojs

### Plain

[Plain](https://github.com/omacom/plain) ir Omarchy paša pavisam vienkāršais teksta redaktors konfigurācijas failiem, ar parastiem taustiņiem kā `Ctrl + S`, `Ctrl + Z` un `Ctrl + F`. Jaunās instalācijās tas ir noklusējuma redaktors, tāpēc tas atver konfigurācijas un teksta failus, ja vien zem _Setup > Defaults > Editor_ neizvēlies citu.

![Plain rediģē Lua konfigurācijas failu ar failu sarakstu sānjoslā](images/guis-plain.webp)

Plain palaiž ar `Super + Shift + N` vai kā _Text Editor_ caur Omarchy izvēlni (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ir Omarchy paša pavisam vienkāršā Markdown rakstīšanas lietotne. Nekādu krātuvju, nekādu spraudņu, tikai tu un vārdi.

Omawrite palaiž ar `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ir bezmaksas un ļoti paplašināma piezīmju lietotne, kas glabāšanai izmanto vienkāršus Markdown failus.

Obsidian ir bez maksas visiem mērķiem, tostarp personīgai, komerciālai un bezpeļņas lietošanai. Tas piedāvā arī [komerciālu papildinājumu sinhronizācijai](https://obsidian.md/sync) ar mobilajām lietotnēm iOS un Android (sk. [cenas](https://obsidian.md/pricing)).

Obsidian palaiž ar `Super + Shift + O`. Lai tas sekotu tavai Omarchy tēmai, lietotnē caur _Appearance > Themes_ izvēlies Omarchy tēmu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ir pilnīga biroja pakotne ar teksta apstrādi, izklājlapām, prezentācijām, zīmēšanas lietotni un vēl daudz ko. Tā ir saderīga ar Microsoft Office failiem, tāpēc tas ir lielisks veids, kā atvērt tos Word dokumentus.

LibreOffice palaiž caur Omarchy izvēlni (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ir Omarchy paša prezentāciju lietotne. Tavs slaidu komplekts ir viens Markdown fails ar attēliem un video tam blakus: raksti katru slaidu zem tiešā priekšskatījuma, velc slaidus vajadzīgajā secībā, pēc tam prezentē pilnekrānā vai eksportē uz PDF un PowerPoint. Tas pat uztver tavu Omarchy tēmu.

![Hype rediģē slaidu, ar slaidu sīktēliem kreisajā pusē un slaida Markdown zem priekšskatījuma](images/guis-hype.webp)

Hype palaiž caur Omarchy izvēlni (`Super + Space`). Nospied tajā `?`, lai redzētu visus karstos taustiņus.

### Signed

[Signed](https://github.com/omacom/signed) ir Omarchy paša veids, kā parakstīt PDF failus un tos aizpildīt. Ieliec savu saglabāto parakstu, tekstu un šodienas datumu jebkurā vietā lapā, pēc tam saglabā parakstītu kopiju blakus oriģinālam. Kā to darīt, sk. [PDF failu aizpildīšana](21-filling-out-pdfs.md).

![Signed ar nomas līgumu, kas aizpildīts ar datumiem un parakstu](images/guis-signed.webp)

Signed palaiž caur Omarchy izvēlni (`Super + Space`) vai atver ar to PDF failu no failu pārvaldnieka.

## Attēli, video un mūzika

### Omaview

[Omaview](https://github.com/omacom/omaview) ir Omarchy paša attēlu skatītājs un multivides atskaņotājs: viens logs taviem fotoattēliem, video un mūzikai. Atver fotoattēlu, un bulttaustiņi iet cauri pārējai tā mapei, `N` un `P` to dara jebkam, un `Ctrl + M` parāda visu mapi kā režģi. Tas rāda arī HEIC, AVIF un JPEG XL fotoattēlus, un turpina no tās vietas, kur apstājies jebkurā garā failā.

![Omaview rāda attēlu mapi kā sīktēlu režģi](images/guis-omaview.webp)

Nospied `F` pilnekrānam, `E`, lai rediģētu attēlu Omasnap vai apgrieztu video Omacut, `Ctrl + P`, lai izdrukātu attēlu, un `Delete`, lai pārvietotu failu uz Trash (`Ctrl + Z` to atgriež atpakaļ). Nospied tajā `?`, lai redzētu visus karstos taustiņus.

Omaview palaiž kā _Media Viewer_ caur Omarchy izvēlni (`Super + Space`) vai vienkārši veic dubultklikšķi uz attēla, video vai dziesmas failu pārvaldniekā.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ir Omarchy paša video apgriezējs. Kad tev vajag tikai nogriezt klipa sākumu un beigas, tas ir labāk nekā palaist pilnu video redaktoru.

Omacut palaiž caur Omarchy izvēlni (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ir Omarchy paša tīmekļa kameras ierakstītājs. Vienreiz izvēlies savu kameru un mikrofonu, pēc tam nospied `Space`, lai ierakstītu, un vēlreiz, lai pauzētu un atsāktu to pašu ierakstu. Tas vienmēr ieraksta tavas kameras augstākajā izšķirtspējā, ar tiešo mikrofona līmeņa rādītāju, lai pirms sākšanas vari pārbaudīt savus līmeņus.

Apturi ierakstu, un tas uzreiz atveras iebūvētajā redaktorā. Veic dubultklikšķi uz klipa, lai to sadalītu, velc rokturus, lai apgrieztu katru gabalu, un noņem daļas, ko nevēlies. Pēc tam saglabā to kā MP4. Tavs oriģinālais ieraksts tiek saglabāts, līdz tu to izmet, tāpēc vienmēr vari atgriezties un sagriezt to citādi.

Monologue palaiž caur Omarchy izvēlni (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) veido attēlus, video klipus un dziesmas uz tavas pašas ierīces ar Omarchy [lokālajiem modeļiem](32-ai.md#local-models). Apraksti attēlu un skaties, kā tas parādās, pēc tam maini to, pasakot, kam jāmainās.

![Fantasi rāda ģenerētu attēlu ar agrākiem rezultātiem sānā](images/guis-fantasi.webp)

Fantasi palaiž caur Omarchy izvēlni (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) atskaņo bezgalīgu mūziku tavā izvēlētajā žanrā, ko uz tavas pašas ierīces veido lokālais mūzikas modelis.

![Flowtunes atskaņo lo-fi melodiju ar viļņformu un atskaņošanas vadīklām](images/guis-flowtunes.webp)

Flowtunes palaiž caur Omarchy izvēlni (`Super + Space`).

## Koplietošana un ziņojumapmaiņa

### LocalSend

[LocalSend](https://localsend.org/) ļauj sūtīt failus uz citām ierīcēm tajā pašā tīklā, kurās darbojas šī lietotne, līdzīgi kā Apple AirDrop. Tomēr tā ir starpplatformu, tāpēc vari sūtīt failus uz un no Windows, macOS, Android, iOS un, protams, Linux.

Share izvēlni vari atvērt ar `Super + Ctrl + S` vai zem _Trigger > Share_ Omarchy izvēlnē. Tā piedāvā četras iespējas:

- **Clipboard** nosūta visu, ko esi nokopējis, kā teksta failu. Lieliski, lai dabūtu saiti vai fragmentu uz savu tālruni, nesūtot sev e-pastu.
- **File** atver failu izvēlētāju, kur vari atlasīt vairākus uzreiz.
- **Folder** nosūta veselu direktoriju.
- **Receive** atver pašu LocalSend, lai cita ierīce varētu kaut ko nosūtīt tev.

Tas pats darbojas no termināļa ar `omarchy share clipboard`, `omarchy share file [path]` un `omarchy share folder [path]`. Izlaid ceļu, un iegūsi izvēlētāju.

Vari sūtīt arī tieši no failu pārvaldnieka: noklikšķini Files ar labo pogu uz jebkuras atlases un koplieto to ar LocalSend.

Omarchy ugunsmūris pēc noklusējuma ir slēgts, izņemot LocalSend portu, tāpēc svaigā instalācijā tas darbojas uzreiz. Sk. [drošību](49-security.md).

### Signal

[Signal](https://signal.org/) ir pilnībā šifrētas ziņojumapmaiņas pionieris un lieliska saziņas iespēja ikvienam, kurš labāk neietu caur kādu no lielajiem tehnoloģiju konglomerātiem.

Signal palaiž ar `Super + Shift + G`. Tas nav pamata instalācijas daļa, tāpēc pirmo reizi, kad to nospiedīsi, Omarchy piedāvās to instalēt tavā vietā (tas ir arī zem _Install > Service_ Omarchy izvēlnē).

## Utilītas un spēles

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ir Omarchy paša kalkulators, kas atveras peldošā logā.

Omacalc palaiž ar `Super + Shift + Q` (vai kalkulatora taustiņu, ja tavai tastatūrai tāds ir).

### Aether

[Aether](https://github.com/bjarneo/aether) ir tēmu lietotne, kas var izvilkt krāsas no fona attēla un pārvērst tās pilnīgā, saskaņotā tēmā. Tas ir vienkāršākais veids, kā [izveidot savu tēmu](43-making-your-own-theme.md).

Aether palaiž caur Omarchy izvēlni (`Super + Space`).

### Game Vibes

Game Vibes, Omarchy izvēlnē (`Super + Space`), ir vieta, kur dzīvo Omarchy mazās spēles. Katra ir viena tīmekļa lapa, kas seko tavai tēmai:

![Game Vibes palaidējs ar atlasītu Cards un vēl spēlēm pa labi](images/guis-game-vibes.webp)

- **Checkmate** ir 3D šaha spēle pret draugu vai iebūvēto pretinieku.
- **Cards** ir Klondike solitārs.
- **Death Wish** ir pikseļu precizitātes platformas spēle ar desmit istabām, pilniem ar dzeloņiem un zāģiem.
- **Neon Swarm** ir arkādes šaujamspēle.

Game Vibes atveras pilnekrānā: `Super + F` to padara par logu, un `Super + W` to aizver.

| Taustiņš | Funkcija |
| --- | --- |
| Bulttaustiņi un `Return` | Izvēlēties spēli |
| `Esc` no spēles sākuma ekrāna vai `Q`, kamēr tā ir pauzēta | Atgriezties sarakstā |
| `N` sarakstā | Sākt jaunu spēli ar savu [aģentu](32-ai.md) |
| `V` uz spēles | Atvērt to ar aģenta tērzēšanu blakus un turpināt pie tās strādāt reāllaikā |

Spēles, ko izveido ar aģentu, parādās arī šeit: aģentu panelī izvēlies _Make something cool > Game_ un apraksti kādu, vai nosauc spēli, kas jau ir Game Vibes, lai turpinātu pie tās strādāt. Aģents to nokopē uz `~/Games/vibes`, kur tā ir tava, lai to mainītu, un atver to, kad ir gatavs. Šo kopiju vari izveidot pats ar `omarchy games vibes copy <game>`.

Spēle, ar ko dalās kāds cits, instalējas kā tēma: izvēlies _Install > Gaming > Game Vibes_ un ielīmē tās git adresi, vai palaid `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ to atkal noņem, un _Update > Game Vibes Games_ atnes jaunas versijas. Spēles izmanto three.js kopiju, kas nāk ar Omarchy, tāpēc tās darbojas bez savienojuma.
