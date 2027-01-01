# Skrifborðsforrit

Þetta eru myndrænu forritin sem fylgja Omarchy, fyrir það sem þú vilt helst ekki gera í skipanalínu. Flest ræsast úr Omarchy-valmyndinni (`Super + Space`, sláðu síðan inn nafnið), og þau sem þú notar daglega hafa sinn eigin flýtilykil. Vafrar hafa [sinn eigin kafla](18-browsers.md), eins og [vefforrit](19-web-apps.md) og [skipanalínuforrit](29-tuis.md).

## Skrár og diskar

### Files

Files (Folio) er myndræni skráastjórinn. `Super + Shift + F` opnar hann, og `Super + Shift + Alt + F` opnar hann í möppunni sem skipanalínan þín er í, sem sparar mikið klikk. `Ctrl + L` gerir þér kleift að slá inn slóð, og með því að ýta á `Space` á einhverja skrá forskoðarðu hana í fullri stærð án þess að opna hana.

![Files sýnir Pictures-möppuna í dálkum með forskoðun og upplýsingum um valda mynd](images/guis-folio.webp)

Stingdu USB-lykli eða SD-korti í samband og það tengist sjálfkrafa, svo það birtist bara í hliðarstikunni. Fyrir eitthvað flóknara — að forsníða drif, athuga SMART-heilsu, búa til disksneiðingar — ræstu _Disks_ úr Omarchy-valmyndinni (`Super + Space`). SMART er heilsuskýrsla drifsins sjálfs.

Dulkóðað drif biður um lykilorðið sitt þegar því er stungið í samband. Til að láta eitt opnast af sjálfu sér:

1. Bættu lykilskrá við það með `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Finndu UUID dulrituðu disksneiðingarinnar með `lsblk -dno UUID /dev/sdX1`.
3. Settu lykilskrána á `~/.config/omarchy/drive-keys/<UUID>`, aðeins læsilega fyrir þig (`chmod 600`).

Ef sú lykilskrá vantar eða henni er hafnað ertu beðinn um lykilorðið eins og venjulega.

Tvísmellur fylgir skynsamlegum sjálfgefnum stillingum: myndir, myndbönd og tónlist opnast í Omaview, PDF-skjöl í Document Viewer, Markdown í Omawrite, og venjulegur texti í ritlinum þínum, Plain nema þú veljir annan undir _Setup > Defaults > Editor_.

#### Aðrar tölvur, netdeilingar og símar

Vélar á [Tailscale](36-networking.md#tailscale)-netinu þínu birtast af sjálfar sér í hliðarstiku Files, og opnast yfir SFTP. Það er auðveldasta leiðin til að ná í þínar eigin tölvur.

Windows-deiling eða NAS þarf eina skipun í skipanalínu fyrst. Omarchy fylgir það sem þarf til að tengja þær, en Files hefur engan hnapp fyrir það:

```
gio mount smb://nas.local/photos
```

Það biður um notandanafn og lykilorð ef deilingin vill þau. Deilingin birtist síðan sem mappa undir `/run/user/$UID/gvfs/`, sem þú getur opnað í Files með því að ýta á `Ctrl + L` og slá inn þá slóð, og fest með `Ctrl + P` svo hún sé eitt klikk í burtu næst. NFS virkar á sama hátt með `nfs://server/path`. `gio mount -u smb://nas.local/photos` aftengir hana.

Android-sími virkar á sama hátt yfir USB-snúru. Stilltu símann á _File transfer_ þegar hann spyr til hvers snúran sé, keyrðu síðan `gio mount -li` til að sjá vistfang hans (það byrjar á `mtp://`), tengdu það með `gio mount`, og geymsla hans birtist í sömu möppu.

iPhone-símar eru ekki studdir yfir snúru. Notaðu [LocalSend](#localsend) í staðinn, sem virkar með hvaða síma sem er á sama Wi-Fi og þarf enga snúru yfirleitt.

#### Að opna skrá í öðru forriti

Til að opna eina skrá í einhverju öðru en sjálfgefna forritinu, hægrismelltu á hana í Files (eða ýttu á `Alt + Enter`) og veldu að opna hana með öðru forriti.

Vafrinn þinn, skipanalínan og ritillinn eru valin undir _Setup > Defaults_ í Omarchy-valmyndinni, og hvert forrit fylgir því vali.

Fyrir aðra tegund skráa breytirðu sjálfgefna forritinu úr skipanalínu. Segjum að þú viljir að PDF-skjöl opnist í Chrome í stað Document Viewer:

1. Spurðu hvaða tegund skráar hún er: `xdg-mime query filetype ~/Documents/report.pdf` svarar `application/pdf`.
2. Finndu nafn forritsins: `ls /usr/share/applications ~/.local/share/applications` listar hvert forrit sem `.desktop`-skrá, og Chrome er `google-chrome.desktop`.
3. Settu þetta tvennt saman: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` sýnir hvað er stillt núna.

### Disktree

Þegar drifið fyllist og þú hefur enga hugmynd um hvað er að éta það, ræstu [Disktree](https://github.com/tobi/disktree) úr Omarchy-valmyndinni (`Super + Space`). Það sýnir myndrænt trékort af heimamöppunni þinni. Stærri reitir taka meira pláss; farðu inn í möppur með lyklaborðinu eða músinni, merktu það sem á að fara, og farðu yfir val þitt áður en þú fjarlægir eitthvað. Keyrðu `disktree --disk` til að skanna allan diskinn.

## Ritvinna og skrifstofa

### Plain

[Plain](https://github.com/omacom/plain) er dauðeinfaldur textaritill Omarchy fyrir stillingarskrár, með venjulegum lyklum eins og `Ctrl + S`, `Ctrl + Z` og `Ctrl + F`. Hann er sjálfgefni ritillinn á nýjum uppsetningum, svo það er hann sem opnar stillingar- og textaskrár nema þú veljir annan undir _Setup > Defaults > Editor_.

![Plain að breyta Lua-stillingarskrá með skráalista í hliðarstikunni](images/guis-plain.webp)

Þú ræsir Plain með `Super + Shift + N`, eða sem _Text Editor_ í gegnum Omarchy-valmyndina (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) er dauðeinfalt Markdown-ritforrit Omarchy. Engar geymslur, engar viðbætur, bara þú og orðin.

Þú ræsir Omawrite með `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) er ókeypis og mjög útvíkkanlegt minnisforrit sem notar einfaldar Markdown-skrár til geymslu.

Obsidian er ókeypis í öllum tilgangi, þar á meðal til einkanota, viðskipta og fyrir félagasamtök. Það býður líka upp á [viðbót í viðskiptalegum tilgangi fyrir samstillingu](https://obsidian.md/sync) við farsímaforrit á iOS og Android (sjá [verð](https://obsidian.md/pricing)).

Þú ræsir Obsidian með `Super + Shift + O`. Til að láta það fylgja Omarchy-þemanu þínu skaltu velja Omarchy-þemað í gegnum _Appearance > Themes_ inni í forritinu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) er heill skrifstofupakki með ritvinnslu, töflureikni, kynningum, teikniforriti og fleiru. Hann er samhæfur skrám frá Microsoft Office, svo þetta er frábær leið til að geta opnað þessi Word-skjöl.

Þú ræsir LibreOffice í gegnum Omarchy-valmyndina (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) er kynningarforrit Omarchy. Kynningin þín er ein Markdown-skrá með myndum og myndböndum við hliðina: skrifaðu hverja glæru fyrir neðan lifandi forskoðun, dragðu glærur í röð, kynntu síðan á fullum skjá eða fluttu út í PDF og PowerPoint. Hann sækir meira að segja Omarchy-þemað þitt.

![Hype að breyta glæru, með smámyndum af glærum til vinstri og Markdown glærunnar fyrir neðan forskoðunina](images/guis-hype.webp)

Þú ræsir Hype í gegnum Omarchy-valmyndina (`Super + Space`). Ýttu á `?` inni í honum til að sjá hvern flýtilykil.

### Signed

[Signed](https://github.com/omacom/signed) er leið Omarchy til að undirrita PDF-skjöl og fylla þau út. Settu vistaða undirskriftina þína, texta og dagsetningu dagsins hvar sem er á síðu, vistaðu síðan undirritað afrit við hlið frumritsins. Sjá [Að fylla út PDF-skjöl](21-filling-out-pdfs.md) fyrir hvernig.

![Signed með leigusamning útfylltan með dagsetningum og undirskrift](images/guis-signed.webp)

Þú ræsir Signed í gegnum Omarchy-valmyndina (`Super + Space`), eða opnar PDF-skjal með honum úr skráastjóranum.

## Myndir, myndbönd og tónlist

### Omaview

[Omaview](https://github.com/omacom/omaview) er myndaskoðari og margmiðlunarspilari Omarchy: einn gluggi fyrir myndirnar þínar, myndböndin og tónlistina. Opnaðu mynd og örvalyklarnir fletta í gegnum restina af möppunni hennar, `N` og `P` gera það fyrir hvað sem er, og `Ctrl + M` sýnir alla möppuna sem net. Hann sýnir líka HEIC-, AVIF- og JPEG XL-myndir, og heldur áfram þar sem þú hættir í hverju sem er löngu.

![Omaview sýnir möppu af myndum sem net af smámyndum](images/guis-omaview.webp)

Ýttu á `F` fyrir fullan skjá, `E` til að breyta mynd í Omasnap eða klippa myndband í Omacut, `Ctrl + P` til að prenta mynd, og `Delete` til að færa skrá í Trash (`Ctrl + Z` kemur henni aftur). Ýttu á `?` inni í honum til að sjá hvern flýtilykil.

Þú ræsir Omaview sem _Media Viewer_ í gegnum Omarchy-valmyndina (`Super + Space`), eða tvísmellir bara á mynd, myndband eða lag í skráastjóranum.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) er myndbandsklippir Omarchy. Þegar allt sem þú þarft er að klippa byrjunina og endann af klippu, slær hann því að ræsa fullan myndvinnsluforrit.

Þú ræsir Omacut í gegnum Omarchy-valmyndina (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) er vefmyndavélaupptökutæki Omarchy. Veldu myndavélina þína og hljóðnemann einu sinni, ýttu síðan á `Space` til að taka upp, og aftur til að gera hlé og halda sömu töku áfram. Hann tekur alltaf upp í hæstu upplausn myndavélarinnar þinnar, með lifandi hljóðnemamæli svo þú getir athugað styrkinn áður en þú byrjar.

Stöðvaðu tökuna og hún opnast strax í innbyggðum klippiriti. Tvísmelltu á klippu til að skipta henni, dragðu handföngin til að klippa hvern hluta til, og fjarlægðu hlutana sem þú vilt ekki. Vistaðu hana síðan sem MP4. Upprunalega upptakan þín er geymd þar til þú hendir henni, svo þú getur alltaf komið aftur og klippt hana öðruvísi.

Þú ræsir Monologue í gegnum Omarchy-valmyndina (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) býr til myndir, myndklippur og lög á þinni eigin vél með [staðbundnum líkönum](32-ai.md#local-models) Omarchy. Lýstu mynd og horfðu á hana birtast, breyttu henni síðan með því að segja hvað ætti að breytast.

![Fantasi sýnir mynduð mynd með fyrri niðurstöðum niður með hliðinni](images/guis-fantasi.webp)

Þú ræsir Fantasi í gegnum Omarchy-valmyndina (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spilar endalausa tónlist í tegundinni sem þú velur, búna til á þinni eigin vél af staðbundna tónlistarlíkaninu.

![Flowtunes spilar lo-fi lag með bylgjuformi og spilunarstýringum](images/guis-flowtunes.webp)

Þú ræsir Flowtunes í gegnum Omarchy-valmyndina (`Super + Space`).

## Deiling og skilaboð

### LocalSend

[LocalSend](https://localsend.org/) gerir þér kleift að senda skrár til annarra tækja á sama neti sem keyra forritið, eins og AirDrop frá Apple. Hann er þó fjölpalla, svo þú getur sent skrár til og frá Windows, macOS, Android, iOS, og auðvitað Linux.

Þú getur opnað Share-valmyndina á `Super + Ctrl + S` eða undir _Trigger > Share_ í Omarchy-valmyndinni. Hún gefur þér fjóra valkosti:

- **Clipboard** sendir það sem þú hefur afritað sem textaskrá. Frábært til að koma hlekk eða búti í símann þinn án þess að senda sjálfum þér tölvupóst.
- **File** opnar skráaveljara þar sem þú getur valið nokkrar í einu.
- **Folder** sendir heila möppu.
- **Receive** opnar LocalSend sjálfan svo annað tæki geti sent þér eitthvað.

Það sama virkar úr skipanalínunni með `omarchy share clipboard`, `omarchy share file [path]` og `omarchy share folder [path]`. Slepptu slóðinni og þú færð veljarann.

Þú getur líka sent beint úr skráastjóranum: hægrismelltu á hvaða val sem er í Files og deildu því með LocalSend.

Eldveggur Omarchy er lokaður sjálfgefið nema fyrir port LocalSend, svo þetta virkar beint úr kassanum á nýrri uppsetningu. Sjá [öryggi](49-security.md).

### Signal

[Signal](https://signal.org/) er brautryðjandi enda-í-enda dulrituð skilaboð, og frábær samskiptakostur fyrir hvern þann sem kýs helst að fara ekki í gegnum eitt af stóru tæknifyrirtækjunum.

Þú ræsir Signal með `Super + Shift + G`. Hann er ekki hluti af grunnuppsetningunni, svo í fyrsta skipti sem þú ýtir á það býður Omarchy upp á að setja hann upp fyrir þig (hann er líka undir _Install > Service_ í Omarchy-valmyndinni).

## Tól og leikir

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) er reiknivél Omarchy, sem opnast í fljótandi glugga.

Þú ræsir Omacalc með `Super + Shift + Q` (eða reiknivélarlyklinum, ef lyklaborðið þitt hefur einn).

### Aether

[Aether](https://github.com/bjarneo/aether) er þemaforrit sem getur dregið liti úr bakgrunnsmynd og breytt þeim í heilt, samræmt þema. Það er auðveldasta leiðin til að [búa til þitt eigið þema](43-making-your-own-theme.md).

Þú ræsir Aether í gegnum Omarchy-valmyndina (`Super + Space`).

### Game Vibes

Game Vibes, í Omarchy-valmyndinni (`Super + Space`), er þar sem litlu leikir Omarchy búa. Hver er ein vefsíða sem fylgir þemanu þínu:

![Game Vibes ræsirinn með Cards valið og fleiri leiki til hægri](images/guis-game-vibes.webp)

- **Checkmate** er 3D skákleikur gegn vini eða innbyggða andstæðingnum.
- **Cards** er Klondike kapall.
- **Death Wish** er pixla-nákvæmur platformleikur með tíu herbergjum fullum af göddum og sögum.
- **Neon Swarm** er arcade skotleikur.

Game Vibes opnast á fullum skjá: `Super + F` gerir hann að glugga, og `Super + W` lokar honum.

| Lykill | Virkni |
| --- | --- |
| Örvar og `Return` | Veldu leik |
| `Esc` frá titilskjá leiks, eða `Q` meðan hann er í hléi | Komdu aftur á listann |
| `N` á listanum | Byrjaðu nýjan leik með [umboðsmanninum](32-ai.md) þínum |
| `T` á listanum | Skiptu um þema ræsisins: Cracktro, Synthwave, Arcade eða Terminal |
| `V` á leik | Opnaðu hann með umboðsmannaspjallið við hliðina og haltu áfram að vinna í honum í beinni |

Leikirnir sem þú býrð til með umboðsmanni birtast hér líka: veldu _Vibe Studios > Game_ í umboðsmannaspjaldinu og lýstu einum, eða nefndu leik sem er þegar í Game Vibes til að halda áfram að vinna í honum. Umboðsmaðurinn afritar hann í `~/Games/vibes`, þar sem hann er þinn að breyta, og opnar hann þegar hann er búinn. Þú getur búið til það afrit sjálfur með `omarchy games vibes copy <game>`.

Leikur sem einhver annar deilir setst upp eins og þema: veldu _Install > Gaming > Game Vibes_ og límdu git-vistfang hans, eða keyrðu `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ tekur einn út aftur, og _Update > Game Vibes Games_ sækir nýjar útgáfur. Leikir nota afritið af three.js sem fylgir Omarchy, svo þeir spilast án nettengingar.
