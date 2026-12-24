# Programu za Eneo-kazi

Hizi ni programu za picha zinazokuja na Omarchy, kwa mambo ambayo ungependelea kutoyafanya kwenye terminal. Nyingi huanzia kwenye menyu ya Omarchy (`Super + Space`, kisha andika jina), na zile utakazotumia kila siku zina hotkey yao wenyewe. Vivinjari vina [sura yao wenyewe](18-browsers.md), kama ilivyo kwa [programu za wavuti](19-web-apps.md) na [programu za terminal](29-tuis.md).

## Faili na diski

### Files

Files (Folio) ni kidhibiti faili cha picha. `Super + Shift + F` huifungua, na `Super + Shift + Alt + F` huifungua katika saraka ambayo terminal yako iko, jambo ambalo huokoa kubofya sana. `Ctrl + L` hukuruhusu kuandika njia, na kubonyeza `Space` kwenye faili yoyote huihakiki kwa ukubwa kamili bila kuifungua.

![Files ikionyesha folda ya Pictures katika safuwima yenye hakiki na maelezo ya picha iliyochaguliwa](images/guis-folio.webp)

Chomeka kijiti cha USB au kadi ya SD na hupachikwa kiotomatiki, kwa hiyo huonekana tu kwenye utepe. Kwa jambo lolote gumu zaidi — kuumbiza diski, kuangalia afya ya SMART, kuunda sehemu za diski — zindua _Disks_ kutoka kwenye menyu ya Omarchy (`Super + Space`). SMART ni ripoti ya afya ya diski yenyewe.

Diski iliyosimbwa hukuomba nenosiri lake inapochomekwa. Ili moja ifunguke yenyewe:

1. Iongezee keyfile kwa `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Tafuta UUID ya sehemu ya diski iliyosimbwa kwa `lsblk -dno UUID /dev/sdX1`.
3. Weka keyfile katika `~/.config/omarchy/drive-keys/<UUID>`, ikisomeka na wewe tu (`chmod 600`).

Ikiwa keyfile hiyo haipo au imekataliwa, unaombwa nenosiri kama kawaida.

Kubofya mara mbili hufuata mipangilio chaguomsingi yenye maana: picha, video, na muziki hufunguka katika Omaview, PDF katika Document Viewer, Markdown katika Omawrite, na maandishi ya kawaida katika kihariri chako, Plain isipokuwa uchague kingine chini ya _Setup > Defaults > Editor_.

#### Kompyuta zingine, shea za mtandao, na simu

Mashine zilizo kwenye mtandao wako wa [Tailscale](36-networking.md#tailscale) huonekana kwenye utepe wa Files zenyewe, na hufunguka kupitia SFTP. Hiyo ndiyo njia rahisi zaidi ya kuzifikia kompyuta zako mwenyewe.

Shea ya Windows au NAS huhitaji amri moja kwenye terminal kwanza. Omarchy huja na kinachohitajika kuzipachika, lakini Files haina kitufe cha kufanya hivyo:

```
gio mount smb://nas.local/photos
```

Huomba jina la mtumiaji na nenosiri ikiwa shea inavitaka. Kisha shea huonekana kama folda chini ya `/run/user/$UID/gvfs/`, ambayo unaweza kuifungua katika Files kwa kubonyeza `Ctrl + L` na kuandika njia hiyo, na kuibandika kwa `Ctrl + P` ili iwe mbofyo mmoja wakati ujao. NFS hufanya kazi vivyo hivyo kwa `nfs://server/path`. `gio mount -u smb://nas.local/photos` huiondoa.

Simu ya Android hufanya kazi vivyo hivyo kupitia kebo ya USB. Weka simu kwenye _File transfer_ inapouliza kebo ni ya nini, kisha endesha `gio mount -li` ili kuona anwani yake (huanza na `mtp://`), ipachike kwa `gio mount`, na hifadhi yake huonekana katika folda hiyo hiyo.

Simu za iPhone hazitumiki kupitia kebo. Tumia [LocalSend](#localsend) badala yake, ambayo hufanya kazi na simu yoyote iliyo kwenye Wi-Fi ile ile na haihitaji kebo hata kidogo.

#### Kufungua faili katika programu tofauti

Ili kufungua faili moja katika kitu kingine tofauti na chaguomsingi, ibofye kulia katika Files (au bonyeza `Alt + Enter`) na uchague kuifungua kwa programu nyingine.

Kivinjari chako, terminal, na kihariri huchaguliwa chini ya _Setup > Defaults_ katika menyu ya Omarchy, na kila programu hufuata chaguo hilo.

Kwa aina nyingine yoyote ya faili, unabadilisha chaguomsingi kutoka kwenye terminal. Tuseme unataka PDF zifunguke katika Chrome badala ya Document Viewer:

1. Uliza ni aina gani ya faili: `xdg-mime query filetype ~/Documents/report.pdf` hujibu `application/pdf`.
2. Tafuta jina la programu: `ls /usr/share/applications ~/.local/share/applications` huorodhesha kila programu kama faili ya `.desktop`, na ya Chrome ni `google-chrome.desktop`.
3. Ziunganishe mbili hizo: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` huonyesha kilichowekwa sasa hivi.

### Disktree

Diski inapojaa na huna wazo lolote kinachoila, zindua [Disktree](https://github.com/tobi/disktree) kutoka kwenye menyu ya Omarchy (`Super + Space`). Huonyesha treemap ya picha ya saraka yako ya nyumbani. Vitalu vikubwa huchukua nafasi zaidi; ingia kwenye saraka kwa kibodi au kipanya, weka alama kwenye kinachopaswa kwenda, na uhakiki chaguo zako kabla ya kuondoa chochote. Endesha `disktree --disk` ili kuchanganua diski nzima.

## Kuandika na ofisi

### Plain

[Plain](https://github.com/omacom/plain) ni kihariri cha maandishi cha Omarchy chenyewe, rahisi kabisa, cha faili za usanidi, chenye vitufe vya kawaida kama `Ctrl + S`, `Ctrl + Z`, na `Ctrl + F`. Ni kihariri chaguomsingi kwenye usakinishaji mpya, kwa hiyo ndicho kinachofungua faili za usanidi na za maandishi isipokuwa uchague kingine chini ya _Setup > Defaults > Editor_.

![Plain ikihariri faili ya usanidi ya Lua yenye orodha ya faili kwenye utepe](images/guis-plain.webp)

Unaanzisha Plain kwa `Super + Shift + N`, au kama _Text Editor_ kupitia menyu ya Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ni programu ya kuandika ya Markdown ya Omarchy yenyewe, rahisi kabisa. Hakuna vault, hakuna plugin, ni wewe na maneno tu.

Unaanzisha Omawrite kwa `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ni programu ya kuchukua madokezo ya bure na inayoweza kupanuliwa sana inayotumia faili rahisi za Markdown kwa hifadhi.

Obsidian ni ya bure kwa madhumuni yote, ikiwa ni pamoja na matumizi ya kibinafsi, ya kibiashara, na yasiyo ya faida. Pia hutoa [nyongeza ya kibiashara ya kusawazisha](https://obsidian.md/sync) na programu za simu kwenye iOS na Android (tazama [bei](https://obsidian.md/pricing)).

Unaanzisha Obsidian kwa `Super + Shift + O`. Ili iifuate mandhari yako ya Omarchy, chagua mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ni kifurushi kamili cha ofisi chenye kichakataji maneno, lahajedwali, mawasilisho, programu ya kuchora, na zaidi. Inaoana na faili kutoka Microsoft Office, kwa hiyo hii ni njia bora ya kuweza kufungua nyaraka hizo za Word.

Unaanzisha LibreOffice kupitia menyu ya Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ni programu ya mawasilisho ya Omarchy yenyewe. Deki yako ni faili moja ya Markdown yenye picha na video zake kando yake: andika kila slaidi chini ya hakiki ya moja kwa moja, buruta slaidi katika mpangilio, kisha wasilisha kwa skrini nzima au hamisha hadi PDF na PowerPoint. Hata huchukua mandhari yako ya Omarchy.

![Hype ikihariri slaidi, yenye vijipicha vya slaidi upande wa kushoto na Markdown ya slaidi chini ya hakiki](images/guis-hype.webp)

Unaanzisha Hype kupitia menyu ya Omarchy (`Super + Space`). Bonyeza `?` ndani yake ili kuona kila hotkey.

### Signed

[Signed](https://github.com/omacom/signed) ni njia ya Omarchy yenyewe ya kutia saini PDF na kuzijaza. Weka saini yako iliyohifadhiwa, maandishi, na tarehe ya leo popote kwenye ukurasa, kisha hifadhi nakala iliyotiwa saini kando ya asili. Tazama [Kujaza PDF](21-filling-out-pdfs.md) kwa jinsi ya kufanya hivyo.

![Signed ikiwa na makubaliano ya kupanga yaliyojazwa tarehe na saini](images/guis-signed.webp)

Unaanzisha Signed kupitia menyu ya Omarchy (`Super + Space`), au fungua PDF nayo kutoka kwenye kidhibiti faili.

## Picha, video na muziki

### Omaview

[Omaview](https://github.com/omacom/omaview) ni kitazama picha na kicheza media cha Omarchy chenyewe: dirisha moja kwa picha, video, na muziki wako. Fungua picha na vitufe vya mishale hupita kwenye folda yake yote, `N` na `P` hufanya hivyo kwa chochote, na `Ctrl + M` huonyesha folda nzima kama gridi. Huonyesha picha za HEIC, AVIF, na JPEG XL pia, na huendelea pale ulipoachia katika kitu chochote kirefu.

![Omaview ikionyesha folda ya picha kama gridi ya vijipicha](images/guis-omaview.webp)

Bonyeza `F` kwa skrini nzima, `E` kuhariri picha katika Omasnap au kukata video katika Omacut, `Ctrl + P` kuchapisha picha, na `Delete` kuhamisha faili hadi Trash (`Ctrl + Z` huirudisha). Bonyeza `?` ndani yake ili kuona kila hotkey.

Unaanzisha Omaview kama _Media Viewer_ kupitia menyu ya Omarchy (`Super + Space`), au bofya tu picha, video, au wimbo mara mbili katika kidhibiti faili.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ni kikata video cha Omarchy chenyewe. Unapohitaji tu kukata mwanzo na mwisho wa klipu, hushinda kuwasha kihariri kamili cha video.

Unaanzisha Omacut kupitia menyu ya Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ni kinasa kamera ya wavuti cha Omarchy chenyewe. Chagua kamera na maikrofoni yako mara moja, kisha bonyeza `Space` kurekodi, na tena kusitisha na kuendeleza teki hiyo hiyo. Daima hurekodi kwa ubora wa juu zaidi wa kamera yako, yenye mita ya maikrofoni ya moja kwa moja ili uweze kuangalia viwango vyako kabla ya kuanza.

Simamisha teki na hufunguka mara moja katika kihariri kilichojengwa ndani. Bofya klipu mara mbili ili kuigawanya, buruta vishikio ili kukata kila kipande, na uondoe sehemu usizozitaka. Kisha ihifadhi kama MP4. Rekodi yako asili huhifadhiwa hadi uitupe, kwa hiyo unaweza kurudi daima na kuikata tofauti.

Unaanzisha Monologue kupitia menyu ya Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) hutengeneza picha, klipu za video, na nyimbo kwenye mashine yako mwenyewe kwa [modeli za ndani](32-ai.md#local-models) za Omarchy. Eleza picha na uitazame ikitokea, kisha ibadilishe kwa kusema kinachopaswa kubadilika.

![Fantasi ikionyesha picha iliyotengenezwa yenye matokeo ya awali chini kando](images/guis-fantasi.webp)

Unaanzisha Fantasi kupitia menyu ya Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hucheza muziki usioisha katika aina unayoichagua, uliotengenezwa kwenye mashine yako mwenyewe na modeli ya muziki ya ndani.

![Flowtunes ikicheza wimbo wa lo-fi yenye umbo la wimbi na vidhibiti vya uchezaji](images/guis-flowtunes.webp)

Unaanzisha Flowtunes kupitia menyu ya Omarchy (`Super + Space`).

## Kushiriki na kutuma ujumbe

### LocalSend

[LocalSend](https://localsend.org/) hukuwezesha kutuma faili kwa vifaa vingine vilivyo kwenye mtandao ule ule vinavyoendesha programu, kama AirDrop ya Apple. Hata hivyo, hufanya kazi kwenye majukwaa yote, kwa hiyo unaweza kutuma faili kwenda na kutoka Windows, macOS, Android, iOS, na bila shaka Linux.

Unaweza kufungua menyu ya Share kwa `Super + Ctrl + S` au chini ya _Trigger > Share_ katika menyu ya Omarchy. Hukupa chaguo nne:

- **Clipboard** hutuma chochote ulichonakili kama faili ya maandishi. Bora kwa kupeleka kiungo au kipande kwenye simu yako bila kujitum ia barua pepe.
- **File** hufungua kiteua faili ambapo unaweza kuchagua kadhaa mara moja.
- **Folder** hutuma saraka nzima.
- **Receive** hufungua LocalSend yenyewe ili kifaa kingine kiweze kukutumia kitu.

Jambo hilo hilo hufanya kazi kutoka kwenye terminal kwa `omarchy share clipboard`, `omarchy share file [path]`, na `omarchy share folder [path]`. Acha njia na unapata kiteuzi.

Unaweza pia kutuma moja kwa moja kutoka kwenye kidhibiti faili: bofya kulia chaguo lolote katika Files na ulishiriki kwa LocalSend.

Ngome ya Omarchy imefungwa kwa chaguomsingi isipokuwa kwa port ya LocalSend, kwa hiyo hii hufanya kazi mara moja kwenye usakinishaji mpya. Tazama [usalama](49-security.md).

### Signal

[Signal](https://signal.org/) ni mwanzilishi wa utumaji ujumbe uliosimbwa mwanzo hadi mwisho, na chaguo bora la mawasiliano kwa yeyote angependelea kutopitia mojawapo ya makampuni makubwa ya teknolojia.

Unaanzisha Signal kwa `Super + Shift + G`. Si sehemu ya usakinishaji wa msingi, kwa hiyo mara ya kwanza unapobonyeza hiyo, Omarchy itajitolea kukusakinishia (pia iko chini ya _Install > Service_ katika menyu ya Omarchy).

## Huduma na michezo

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ni kikokotoo cha Omarchy chenyewe, ambacho hufunguka katika dirisha linaloelea.

Unaanzisha Omacalc kwa `Super + Shift + Q` (au kitufe cha kikokotoo, ikiwa kibodi yako inacho).

### Aether

[Aether](https://github.com/bjarneo/aether) ni programu ya mandhari inayoweza kutoa rangi kutoka kwenye picha ya usuli na kuzigeuza kuwa mandhari kamili, yenye uwiano. Ni njia rahisi zaidi ya [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

Unaanzisha Aether kupitia menyu ya Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, katika menyu ya Omarchy (`Super + Space`), ni mahali michezo midogo ya Omarchy inapoishi. Kila moja ni ukurasa mmoja wa wavuti unaofuata mandhari yako:

![Kizindua cha Game Vibes kikiwa na Cards imechaguliwa na michezo zaidi upande wa kulia](images/guis-game-vibes.webp)

- **Checkmate** ni mchezo wa chesi wa 3D dhidi ya rafiki au mpinzani aliyejengwa ndani.
- **Cards** ni Klondike solitaire.
- **Death Wish** ni mchezo wa majukwaa ulio sahihi kwa pikseli wa vyumba kumi vilivyojaa miiba na misumeno.
- **Neon Swarm** ni mchezo wa upigaji wa arcade.

Game Vibes hufunguka kwa skrini nzima: `Super + F` huifanya kuwa dirisha, na `Super + W` huifunga.

| Kitufe | Kazi |
| --- | --- |
| Mishale na `Return` | Chagua mchezo |
| `Esc` kutoka kwenye skrini ya kichwa cha mchezo, au `Q` ukiwa umesitishwa | Rudi kwenye orodha |
| `N` katika orodha | Anza mchezo mpya na [agent](32-ai.md) yako |
| `V` kwenye mchezo | Ufungue na soga ya agent kando yake na uendelee kuufanyia kazi moja kwa moja |

Michezo unayoitengeneza na agent huonekana hapa pia: chagua _Make something cool > Game_ katika paneli ya agents na ueleze mmoja, au taja mchezo tayari uliopo katika Game Vibes ili kuendelea kuufanyia kazi. Agent huunakili hadi `~/Games/vibes`, ambapo ni wako kubadilisha, na huufungua ukiisha. Unaweza kutengeneza nakala hiyo mwenyewe kwa `omarchy games vibes copy <game>`.

Mchezo anaoushiriki mtu mwingine husakinika kama mandhari: chagua _Install > Gaming > Game Vibes_ na ubandike anwani yake ya git, au endesha `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ huondoa mmoja tena, na _Update > Game Vibes Games_ huleta matoleo mapya. Michezo hutumia nakala ya three.js inayokuja na Omarchy, kwa hiyo hucheza bila muunganisho.
