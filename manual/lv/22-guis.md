# GUIs

## Files

Files (Folio) ir grafiskais failu pārvaldnieks. `Super + Shift + F` to atver, un `Super + Shift + Alt + F` to atver direktorijā, kurā atrodas tavs terminālis, kas ietaupa daudz klikšķināšanas. `Ctrl + L` ļauj ievadīt ceļu, un, nospiežot `Space` uz jebkura faila, vari to priekšskatīt pilnā izmērā, to neatverot.

Pievieno USB zibatmiņu vai SD karti, un tā tiek piemontēta automātiski, tāpēc vienkārši parādās sānjoslā. Sarežģītākām lietām — diska formatēšanai, SMART veselības pārbaudei, nodalījumu izveidei — palaid _Disks_ no lietotņu palaidēja (`Super + Space`).

Šifrēts disks, kad to pievieno, prasa tā paroli. Lai disks atbloķētos pats no sevis, pievieno tam atslēgas failu ar `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` un ievieto šo atslēgas failu vietā `~/.config/omarchy/drive-keys/<UUID>`, nosaucot to pēc UUID, ko `lsblk -dno UUID /dev/sdX1` izdrukā šifrētajam nodalījumam, un padari to lasāmu tikai tev (`chmod 600`). Ja šī atslēgas faila trūkst vai tas tiek noraidīts, tev kā parasti prasīs paroli.

Dubultklikšķis ievēro saprātīgus noklusējumus: attēli, video un mūzika atveras Omaview, PDF faili — Document Viewer, Markdown — Omawrite, un vienkāršs teksts — tavā redaktorā, Plain, ja vien sadaļā _Setup > Defaults > Editor_ neizvēlies citu.

## Disktree

Kad disks piepildās un tev nav ne jausmas, kas to apēd, palaid [Disktree](https://github.com/tobi/disktree) no lietotņu palaidēja (`Super + Space`). Tas parāda tava mājas direktorija grafisku koka karti. Lielāki bloki aizņem vairāk vietas; staigā pa direktorijiem ar tastatūru vai peli, atzīmē, kas ir jādzēš, un pirms jebkā izņemšanas pārskati savas izvēles. Palaid `disktree --disk`, lai skenētu visu disku.

## Obsidian

[Obsidian](https://obsidian.md/) ir bezmaksas un ļoti paplašināma piezīmju veikšanas lietotne, kas glabāšanai izmanto vienkāršus Markdown failus.

Obsidian ir bezmaksas visiem mērķiem, tostarp personīgai, komerciālai un bezpeļņas lietošanai.

Obsidian piedāvā arī [komerciālu papildinājumu sinhronizācijai](https://obsidian.md/sync) ar mobilajām lietotnēm iOS un Android ierīcēs. (https://obsidian.md/pricing).

Obsidian palaiž ar `Super + Shift + O`. Lai izmantotu motīvu sinhronizāciju, iestatījumos jāizvēlas `Omarchy` motīvs.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ir Omarchy paša ārkārtīgi vienkāršā Markdown rakstīšanas lietotne. Nekādu glabātuvju, nekādu spraudņu, tikai tu un vārdi.

Omawrite palaiž ar `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) ir Omarchy paša ārkārtīgi vienkāršais teksta redaktors konfigurācijas failiem, ar parastajiem taustiņiem, piemēram, `Ctrl + S`, `Ctrl + Z` un `Ctrl + F`. Jaunās instalācijās tas ir noklusējuma redaktors, tāpēc tieši tas atver konfigurācijas un teksta failus, ja vien sadaļā _Setup > Defaults > Editor_ neizvēlies citu.

Plain palaiž ar `Super + Shift + N` vai kā _Text Editor_ no lietotņu palaidēja (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) veido attēlus, videoklipus un dziesmas tavā paša datorā ar Omarchy [lokālajiem modeļiem](17-ai.md#local-models). Apraksti attēlu un skaties, kā tas parādās, pēc tam maini to, pasakot, kam jāmainās.

Fantasi palaiž no lietotņu palaidēja (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) atskaņo bezgalīgu mūziku tavā izvēlētajā žanrā, ko tavā paša datorā veido lokālais mūzikas modelis.

Flowtunes palaiž no lietotņu palaidēja (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) ir vienkāršs attēlu rediģēšanas rīks, kas ir lieliski piemērots apgriešanai, izmēru mainīšanai un citām pamata manipulācijām. Tikai negaidi Photoshop alternatīvu. Bet tajā joprojām ir Magic Wand un slāņi!

Pinta palaiž no lietotņu palaidēja (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) ir motīvu veidošanas lietotne, kas var iegūt krāsas no fona attēla un pārvērst tās pilnīgā, saskaņotā motīvā. Tas ir vienkāršākais veids, kā [izveidot savu motīvu](43-making-your-own-theme.md).

Aether palaiž no lietotņu palaidēja (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) ļauj sūtīt failus uz citām ierīcēm tajā pašā tīklā, kurās darbojas šī lietotne, līdzīgi kā Apple AirDrop. Tomēr tā darbojas vairākās platformās, tāpēc vari sūtīt failus uz Windows, macOS, Android, iOS un, protams, Linux ierīcēm un no tām.

Kopīgošanas izvēlni vari atvērt ar `Super + Ctrl + S` vai no Omarchy izvēlnes sadaļā _Trigger > Share_. Tā piedāvā četras iespējas:

- **Clipboard** nosūta visu, ko esi nokopējis, kā teksta failu. Lieliski piemērots, lai saiti vai fragmentu pārnestu uz tālruni, nesūtot sev e-pastu.
- **File** atver failu atlasītāju, kurā vari atlasīt vairākus failus vienlaikus.
- **Folder** nosūta veselu direktoriju.
- **Receive** atver pašu LocalSend, lai cita ierīce varētu kaut ko nosūtīt tev.

Tas pats darbojas arī no termināļa ar `omarchy share clipboard`, `omarchy share file [path]` un `omarchy share folder [path]`. Izlaid ceļu, un tiksi pie atlasītāja.

Var arī sūtīt tieši no failu pārvaldnieka: ar labo pogu noklikšķini uz jebkuras atlases Files un kopīgo to ar LocalSend.

Omarchy ugunsmūris pēc noklusējuma ir slēgts, izņemot LocalSend portu, tāpēc svaigā instalācijā tas darbojas uzreiz. Skaties [drošību](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) ir pilnīgs biroja pakotnes komplekts ar tekstapstrādi, izklājlapām, prezentācijām, zīmēšanas lietotni un vēl daudz ko citu. Tas ir saderīgs ar Microsoft Office failiem, tāpēc tas ir lielisks veids, kā varēt atvērt tos Word dokumentus.

LibreOffice palaiž no lietotņu palaidēja (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) ir Omarchy paša ārkārtīgi vienkāršā prezentāciju lietotne. Tava prezentācija ir viens Markdown fails, kuram blakus atrodas tā attēli un video: raksti katru slaidu zem tiešā priekšskatījuma, velc slaidus vajadzīgajā secībā, pēc tam prezentē pilnekrāna režīmā vai eksportē uz PDF un PowerPoint. Tā pat uztver tavu Omarchy motīvu.

Hype palaiž no lietotņu palaidēja (`Super + Space`). Nospied `?` tajā, lai redzētu visus īsinājumtaustiņus.

## Signed

[Signed](https://github.com/omacom/signed) ir Omarchy paša ārkārtīgi vienkāršais veids, kā parakstīt PDF failus un tos aizpildīt. Ievieto savu saglabāto parakstu, tekstu un šodienas datumu jebkurā lapas vietā, pēc tam saglabā parakstītu kopiju blakus oriģinālam. Kā to darīt, skaties [PDF aizpildīšana](27-filling-out-pdfs.md).

Signed palaiž no lietotņu palaidēja (`Super + Space`) vai atver ar to PDF failu no failu pārvaldnieka.

## Game Vibes

Game Vibes lietotņu palaidējā (`Super + Space`) ir vieta, kur dzīvo Omarchy mazās spēles: Checkmate, 3D šaha spēle pret draugu vai iebūvēto pretinieku; Cards, Klondike pasjanss; Death Wish, pikseļu precizitātes platformas spēle ar desmit istabām, pilnu ar dzelkšņiem un zāģiem; un Neon Swarm, arkādes šaušanas spēle. Katra ir viena tīmekļa lapa, kas seko tavam motīvam. Izvēlies kādu ar bultiņām un `Enter`, un atgriezies sarakstā ar `Esc` no spēles virsraksta ekrāna vai `Q`, kamēr tā ir pauzē. Tā atveras pilnekrāna režīmā: `Super + F` padara to par logu, un `Super + W` to aizver. Sarakstā nospied `N`, lai sāktu jaunu spēli ar savu aģentu, vai `V` uz spēles, lai atvērtu to ar aģenta tērzēšanu blakus un turpinātu pie tās strādāt tiešraidē.

Arī spēles, ko izveido ar aģentu, parādās šeit: aģentu panelī izvēlies _Make something cool → Game_ un apraksti kādu vai nosauc spēli, kas jau ir Game Vibes, lai turpinātu pie tās strādāt. Aģents to nokopē uz `~/Games/vibes`, kur tā ir tava un tu vari to mainīt, un atver to, kad ir pabeidzis. Šo kopiju vari izveidot arī pats ar `omarchy games vibes copy <game>`. Spēle, ar kuru dalās kāds cits, instalējas kā motīvs: izvēlies _Install > Gaming > Game Vibes_ un ielīmē tās git adresi vai palaid `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ to atkal izņem, un _Update > Game Vibes Games_ ielādē jaunas versijas. Spēles izmanto three.js kopiju, kas nāk kopā ar Omarchy, tāpēc tās var spēlēt bez savienojuma.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ir Omarchy paša ārkārtīgi vienkāršais kalkulators, kas atveras peldošā logā.

Omacalc palaiž ar `Super + Shift + Q` (vai ar kalkulatora taustiņu, ja tavai tastatūrai tāds ir).

## Signal

[Signal](https://signal.org/) ir E2E šifrētas ziņapmaiņas pionieris un lieliska saziņas iespēja ikvienam, kurš labprātāk neizmantotu kādu no lielajiem tehnoloģiju konglomerātiem.

Signal palaiž ar `Super + Shift + G`. Tas nav pamata instalācijas daļa, tāpēc pirmo reizi, kad to nospiest, Omarchy piedāvās to instalēt tavā vietā (tas atrodas arī Omarchy izvēlnes sadaļā _Install > Service_). 

## Omaview

[Omaview](https://github.com/omacom/omaview) ir Omarchy paša ārkārtīgi vienkāršais attēlu skatītājs un multivides atskaņotājs: viens logs tavām fotogrāfijām, video un mūzikai. Atver fotogrāfiju, un bulttaustiņi pāriet cauri pārējiem tās mapes failiem, `N` un `P` dara to jebkam, un `Ctrl + M` parāda visu mapi kā režģi. Tas parāda arī HEIC, AVIF un JPEG XL fotogrāfijas un turpina no vietas, kur apstājies jebkurā garā materiālā.

Nospied `F`, lai ieslēgtu pilnekrāna režīmu, `E`, lai rediģētu attēlu Omasnap vai apgrieztu video Omacut, `Ctrl + P`, lai izdrukātu attēlu, un `Delete`, lai pārvietotu failu uz Trash (`Ctrl + Z` to atgriež atpakaļ). Nospied `?` tajā, lai redzētu visus īsinājumtaustiņus.

Omaview palaiž kā _Media Viewer_ no lietotņu palaidēja (`Super + Space`) vai vienkārši veic dubultklikšķi uz attēla, video vai dziesmas failu pārvaldniekā.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) ir Omarchy paša ārkārtīgi vienkāršais video apgriezējs. Kad tev vajag tikai nogriezt klipa sākumu un beigas, tas ir labāks nekā pilna video redaktora palaišana.

Omacut palaiž no lietotņu palaidēja (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) ir Omarchy paša ārkārtīgi vienkāršais tīmekļa kameras ierakstītājs. Vienreiz izvēlies kameru un mikrofonu, pēc tam nospied `Space`, lai ierakstītu, un vēlreiz, lai apturētu un atsāktu to pašu ierakstu. Tas vienmēr ieraksta kameras augstākajā izšķirtspējā, ar tiešo mikrofona līmeņa mērītāju, lai pirms sākšanas varētu pārbaudīt līmeņus.

Apturi ierakstu, un tas uzreiz atveras iebūvētajā redaktorā. Veic dubultklikšķi uz klipa, lai to sadalītu, velc rokturus, lai apgrieztu katru daļu, un izņem daļas, kuras nevēlies. Pēc tam saglabā to kā MP4. Tavs oriģinālais ieraksts tiek saglabāts, līdz to izmet, tāpēc vienmēr vari atgriezties un sagriezt to citādi.

Monologue palaiž no lietotņu palaidēja (`Super + Space`).
