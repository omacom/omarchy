# Programu za Eneo-kazi

Hizi ni programu za picha zinazokuja na Omarchy, kwa mambo ambayo ungependelea kuyafanya nje ya terminal. Nyingi huanza kutoka menyu ya Omarchy (`Super + Space`, kisha andika jina), na zile utakazotumia kila siku zina hotkey yao wenyewe. Vivinjari vina [sura yao wenyewe](18-browsers.md), kama ilivyo kwa [programu za wavuti](19-web-apps.md) na [programu za terminal](29-tuis.md).

## Faili na diski

### Files

Files (Folio) ni kidhibiti cha faili cha picha. `Super + Shift + F` huifungua, na `Super + Shift + Alt + F` huifungua katika saraka ambayo terminal yako imekaa, jambo linalookoa kubofya mara nyingi. `Ctrl + L` hukuruhusu kuandika njia, na kubonyeza `Space` kwenye faili yoyote huihakiki kwa ukubwa kamili bila kuifungua.

![Files ikionyesha folda ya Pictures katika safu wima na hakikisho na maelezo ya picha iliyochaguliwa](images/guis-folio.webp)

Chomeka kijiti cha USB au kadi ya SD na hupachikwa kiotomatiki, kwa hiyo huonekana tu kwenye utepe. Kwa jambo lolote gumu zaidi — kuumbiza diski, kuangalia afya ya SMART, kuunda partitions — zindua _Disks_ kutoka menyu ya Omarchy (`Super + Space`). SMART ni ripoti ya afya ya diski yenyewe.

Diski iliyosimbwa kwa njia fiche huomba nenosiri lake inapochomekwa. Ili moja ijifungue yenyewe:

1. Add a keyfile to it with `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Find the UUID of the encrypted partition with `lsblk -dno UUID /dev/sdX1`.
3. Put the keyfile at `~/.config/omarchy/drive-keys/<UUID>`, readable only by you (`chmod 600`).

Kama keyfile hiyo haipo au imekataliwa, unaombwa nenosiri kama kawaida.

Kubofya mara mbili hufuata mipangilio chaguo-msingi yenye mantiki: picha, video, na muziki hufunguka katika Omaview, PDFs katika Document Viewer, Markdown katika Omawrite, na maandishi ya kawaida katika kihariri chako, Plain isipokuwa uchague kingine chini ya _Setup > Defaults > Editor_.

#### Kompyuta nyingine, shares za mtandao, na simu

Mashine zilizo kwenye mtandao wako wa [Tailscale](36-networking.md#tailscale) huonekana kwenye utepe wa Files zenyewe, na hufunguka kupitia SFTP. Hiyo ndiyo njia rahisi zaidi kufikia kompyuta zako mwenyewe.

Shiriki ya Windows au NAS huhitaji amri moja katika terminal kwanza. Omarchy huja na kinachohitajika kuzipachika, lakini Files haina kitufe cha hilo:

```
gio mount smb://nas.local/photos
```

Huomba jina la mtumiaji na nenosiri kama shiriki inavitaka. Shiriki kisha huonekana kama folda chini ya `/run/user/$UID/gvfs/`, ambayo unaweza kuifungua katika Files kwa kubonyeza `Ctrl + L` na kuandika njia hiyo, na kuibandika kwa `Ctrl + P` ili iwe kubofya kimoja wakati ujao. NFS hufanya kazi kwa njia hiyo hiyo na `nfs://server/path`. `gio mount -u smb://nas.local/photos` huiondoa.

Simu ya Android hufanya kazi kwa njia hiyo hiyo kupitia kebo ya USB. Weka simu kwenye _File transfer_ inapouliza kebo ni ya nini, kisha endesha `gio mount -li` kuona anwani yake (huanza na `mtp://`), ipachike hiyo kwa `gio mount`, na hifadhi yake huonekana katika folda hiyo hiyo.

iPhones hazitumiki kupitia kebo. Tumia [LocalSend](#localsend) badala yake, ambayo hufanya kazi na simu yoyote kwenye Wi-Fi hiyo hiyo na haihitaji kebo kabisa.

#### Kufungua faili katika programu tofauti

Ili kufungua faili moja katika kitu kingine tofauti na chaguo-msingi, ibofye kulia katika Files (au bonyeza `Alt + Enter`) na uchague kuifungua kwa programu nyingine.

Kivinjari chako, terminal, na kihariri huchaguliwa chini ya _Setup > Defaults_ katika menyu ya Omarchy, na kila programu hufuata chaguo hilo.

Kwa aina nyingine yoyote ya faili, unabadilisha chaguo-msingi kutoka terminal. Tuseme unataka PDFs zifunguke katika Chrome badala ya Document Viewer:

1. Uliza ni aina gani ya faili: `xdg-mime query filetype ~/Documents/report.pdf` hujibu `application/pdf`.
2. Tafuta jina la programu: `ls /usr/share/applications ~/.local/share/applications` huorodhesha kila programu kama faili ya `.desktop`, na ya Chrome ni `google-chrome.desktop`.
3. Viunganishe viwili hivyo: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` huonyesha kilichowekwa sasa hivi.

### Disktree

Diski inapojaza na huna wazo lolote kinachoila, zindua [Disktree](https://github.com/tobi/disktree) kutoka menyu ya Omarchy (`Super + Space`). Huonyesha treemap ya picha ya saraka yako ya nyumbani. Vitalu vikubwa huchukua nafasi zaidi; tembea katika saraka kwa kibodi au kipanya, weka alama kwa kinachopaswa kwenda, na hakiki chaguo zako kabla ya kuondoa chochote. Endesha `disktree --disk` kuchanganua diski nzima.

## Kuandika na ofisi

### Plain

[Plain](https://github.com/omacom/plain) ni kihariri cha maandishi rahisi kabisa cha Omarchy kwa faili za usanidi, chenye vitufe vya kawaida kama `Ctrl + S`, `Ctrl + Z`, na `Ctrl + F`. Ni kihariri chaguo-msingi kwenye usakinishaji mpya, kwa hiyo ndicho kinachofungua faili za usanidi na maandishi isipokuwa uchague kingine chini ya _Setup > Defaults > Editor_.

![Plain ikihariri faili ya usanidi ya Lua na orodha ya faili kwenye utepe](images/guis-plain.webp)

Unaanzisha Plain kwa `Super + Shift + N`, au kama _Text Editor_ kupitia menyu ya Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ni programu ya kuandika Markdown rahisi kabisa ya Omarchy. Hakuna vaults, hakuna plugins, ni wewe tu na maneno.

Unaanzisha Omawrite kwa `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ni programu ya kuchukua madokezo ya bure na inayoweza kupanuliwa sana inayotumia faili rahisi za Markdown kwa hifadhi.

Obsidian ni bure kwa madhumuni yote, ikiwa ni pamoja na matumizi ya kibinafsi, ya kibiashara, na yasiyo ya faida. Pia hutoa [nyongeza ya kibiashara ya kusawazisha](https://obsidian.md/sync) na programu za simu kwenye iOS na Android (tazama [bei](https://obsidian.md/pricing)).

Unaanzisha Obsidian kwa `Super + Shift + O`. Ili iifuate mandhari yako ya Omarchy, chagua mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ni kifurushi kamili cha ofisi chenye kichakataji maneno, lahajedwali, mawasilisho, programu ya kuchora, na zaidi. Inaoana na faili kutoka Microsoft Office, kwa hiyo hii ni njia nzuri ya kuweza kufungua nyaraka hizo za Word.

Unaanzisha LibreOffice kupitia menyu ya Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ni programu ya mawasilisho ya Omarchy yenyewe. Deck yako ni faili moja ya Markdown na picha na video zake kando yake: andika kila slaidi chini ya hakikisho la moja kwa moja, buruta slaidi katika mpangilio, kisha wasilisha kwa skrini nzima au hamisha hadi PDF na PowerPoint. Hata huchukua mandhari yako ya Omarchy.

![Hype ikihariri slaidi, na vijipicha vya slaidi kushoto na Markdown ya slaidi chini ya hakikisho](images/guis-hype.webp)

Unaanzisha Hype kupitia menyu ya Omarchy (`Super + Space`). Bonyeza `?` ndani yake kuona kila hotkey.

### Signed

[Signed](https://github.com/omacom/signed) ni njia ya Omarchy yenyewe ya kutia saini PDFs na kuzijaza. Weka saini yako iliyohifadhiwa, maandishi, na tarehe ya leo popote kwenye ukurasa, kisha hifadhi nakala iliyotiwa saini kando ya asili. Tazama [Kujaza PDFs](21-filling-out-pdfs.md) kwa jinsi ya kufanya.

![Signed ikiwa na makubaliano ya kupanga yaliyojazwa tarehe na saini](images/guis-signed.webp)

Unaanzisha Signed kupitia menyu ya Omarchy (`Super + Space`), au fungua PDF nayo kutoka kidhibiti cha faili.

## Picha, video na muziki

### Omaview

[Omaview](https://github.com/omacom/omaview) ni kitazamaji cha picha na kicheza media cha Omarchy chenyewe: dirisha moja kwa picha, video, na muziki wako. Fungua picha na vitufe vya mishale hupitia iliyobaki kwenye folda yake, `N` na `P` hufanya hivyo kwa chochote, na `Ctrl + M` huonyesha folda nzima kama gridi. Huonyesha picha za HEIC, AVIF, na JPEG XL pia, na huendelea pale ulipoachia katika chochote kirefu.

![Omaview ikionyesha folda ya picha kama gridi ya vijipicha](images/guis-omaview.webp)

Bonyeza `F` kwa skrini nzima, `E` kuhariri picha katika Omasnap au kupunguza video katika Omacut, `Ctrl + P` kuchapisha picha, na `Delete` kuhamisha faili hadi Trash (`Ctrl + Z` huirudisha). Bonyeza `?` ndani yake kuona kila hotkey.

Unaanzisha Omaview kama _Media Viewer_ kupitia menyu ya Omarchy (`Super + Space`), au bofya mara mbili tu picha, video, au wimbo katika kidhibiti cha faili.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ni kipunguza video cha Omarchy chenyewe. Wakati unachohitaji ni kukata mwanzo na mwisho wa klipu, hushinda kuwasha kihariri kamili cha video.

Unaanzisha Omacut kupitia menyu ya Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ni kinasa kamera ya wavuti cha Omarchy chenyewe. Chagua kamera na maikrofoni yako mara moja, kisha bonyeza `Space` kurekodi, na tena kusitisha na kuendelea na take hiyo hiyo. Daima hurekodi kwa azimio la juu zaidi la kamera yako, na mita ya maikrofoni ya moja kwa moja ili uweze kuangalia viwango vyako kabla ya kuanza.

Sitisha take na hufunguka mara moja katika kihariri kilichojengwa ndani. Bofya mara mbili klipu kuigawanya, buruta vishikio kupunguza kila kipande, na ondoa sehemu usizozitaka. Kisha ihifadhi kama MP4. Rekodi yako asili huhifadhiwa hadi uitupe, kwa hiyo unaweza kurudi daima na kuikata tofauti.

Unaanzisha Monologue kupitia menyu ya Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) ni zana ya msingi ya kuhariri picha ambayo ni nzuri kwa kukata, kubadilisha ukubwa, na ujanja mwingine wa msingi. Usitarajie tu mbadala wa Photoshop. Lakini bado ina Magic Wand na layers!

Unaanzisha Pinta kupitia menyu ya Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) hutengeneza picha, klipu za video, na nyimbo kwenye mashine yako mwenyewe na [miundo ya ndani](32-ai.md#local-models) ya Omarchy. Eleza picha na uitazame ikitokea, kisha ibadilishe kwa kusema kinachopaswa kubadilika.

![Fantasi ikionyesha picha iliyozalishwa na matokeo ya awali chini kando](images/guis-fantasi.webp)

Unaanzisha Fantasi kupitia menyu ya Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hucheza muziki usioisha katika aina unayoichagua, uliotengenezwa kwenye mashine yako mwenyewe na muundo wa muziki wa ndani.

![Flowtunes ikicheza wimbo wa lo-fi na umbo la wimbi na vidhibiti vya uchezaji](images/guis-flowtunes.webp)

Unaanzisha Flowtunes kupitia menyu ya Omarchy (`Super + Space`).

## Kushiriki na kutuma ujumbe

### LocalSend

[LocalSend](https://localsend.org/) hukuruhusu kutuma faili kwa vifaa vingine kwenye mtandao huo huo vinavyoendesha programu, kama AirDrop ya Apple. Hata hivyo, inafanya kazi kwenye mifumo mbalimbali, kwa hiyo unaweza kutuma faili kwenda na kutoka Windows, macOS, Android, iOS, na bila shaka Linux.

Unaweza kufungua menyu ya Share kwa `Super + Ctrl + S` au chini ya _Trigger > Share_ katika menyu ya Omarchy. Inakupa chaguo nne:

- **Clipboard** hutuma chochote ulichonakili kama faili ya maandishi. Nzuri kwa kupeleka kiungo au kipande kwenye simu yako bila kujitumia barua pepe.
- **File** hufungua kichagua faili ambapo unaweza kuchagua kadhaa mara moja.
- **Folder** hutuma saraka nzima.
- **Receive** hufungua LocalSend yenyewe ili kifaa kingine kiweze kukutumia kitu.

Jambo hilo hilo hufanya kazi kutoka terminal na `omarchy share clipboard`, `omarchy share file [path]`, na `omarchy share folder [path]`. Acha njia na unapata kichaguzi.

Unaweza pia kutuma moja kwa moja kutoka kidhibiti cha faili: bofya kulia chaguo lolote katika Files na uishiriki na LocalSend.

Ngome ya Omarchy imefungwa kwa chaguo-msingi isipokuwa kwa port ya LocalSend, kwa hiyo hii hufanya kazi mara moja kwenye usakinishaji mpya. Tazama [usalama](49-security.md).

### Signal

[Signal](https://signal.org/) ni mwanzilishi wa utumaji ujumbe uliosimbwa kwa njia fiche mwanzo hadi mwisho, na chaguo zuri la mawasiliano kwa yeyote ambaye angependelea kutopitia mojawapo ya makampuni makubwa ya teknolojia.

Unaanzisha Signal kwa `Super + Shift + G`. Si sehemu ya usakinishaji wa msingi, kwa hiyo mara ya kwanza unapobonyeza hiyo, Omarchy itakupa kuisakinisha kwa ajili yako (pia iko chini ya _Install > Service_ katika menyu ya Omarchy).

## Huduma na michezo

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ni kikokotoo cha Omarchy chenyewe, ambacho hufunguka katika dirisha linaloelea.

Unaanzisha Omacalc kwa `Super + Shift + Q` (au kitufe cha kikokotoo, kama kibodi yako ina kimoja).

### Aether

[Aether](https://github.com/bjarneo/aether) ni programu ya mandhari inayoweza kutoa rangi kutoka picha ya mandharinyuma na kuzigeuza kuwa mandhari kamili, yenye mshikamano. Ni njia rahisi zaidi ya [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

Unaanzisha Aether kupitia menyu ya Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, katika menyu ya Omarchy (`Super + Space`), ni mahali ambapo michezo midogo ya Omarchy huishi. Kila moja ni ukurasa mmoja wa wavuti unaofuata mandhari yako:

![Kizindua cha Game Vibes kikiwa na Cards imechaguliwa na michezo zaidi kulia](images/guis-game-vibes.webp)

- **Checkmate** ni mchezo wa chess wa 3D dhidi ya rafiki au mpinzani aliyejengwa ndani.
- **Cards** ni Klondike solitaire.
- **Death Wish** ni platformer sahihi kwa pikseli ya vyumba kumi vilivyojaa miiba na misumeno.
- **Neon Swarm** ni mchezo wa kupiga risasi wa arcade.

Game Vibes hufunguka kwa skrini nzima: `Super + F` huifanya dirisha, na `Super + W` huifunga.

| Kitufe | Kazi |
| --- | --- |
| Mishale na `Return` | Chagua mchezo |
| `Esc` kutoka skrini ya kichwa ya mchezo, au `Q` wakati imesitishwa | Rudi kwenye orodha |
| `N` katika orodha | Anza mchezo mpya na [wakala](32-ai.md) wako |
| `V` kwenye mchezo | Ifungue na mazungumzo ya wakala kando yake na uendelee kuifanyia kazi moja kwa moja |

Michezo unayoitengeneza na wakala huonekana hapa pia: chagua _Make something cool > Game_ katika paneli ya mawakala na ueleze mmoja, au taja mchezo tayari uliomo katika Game Vibes kuendelea kuufanyia kazi. Wakala huunakili hadi `~/Games/vibes`, ambapo ni wako kuubadilisha, na huufungua unapomaliza. Unaweza kutengeneza nakala hiyo mwenyewe kwa `omarchy games vibes copy <game>`.

Mchezo ambao mtu mwingine anashiriki husakinishwa kama mandhari: chagua _Install > Gaming > Game Vibes_ na ubandike anwani yake ya git, au endesha `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ huondoa mmoja tena, na _Update > Game Vibes Games_ huleta matoleo mapya. Michezo hutumia nakala ya three.js inayokuja na Omarchy, kwa hiyo hucheza bila muunganisho.
