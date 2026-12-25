# Programu za Eneo-kazi

Hizi ni programu za picha zinazokuja na Omarchy, kwa mambo ambayo usingependa kuyafanya kwenye terminal. Nyingi huanzia kwenye menyu ya Omarchy (`Super + Space`, kisha andika jina), na zile utakazotumia kila siku zina kitufe chao cha mkato. Vivinjari vina [sura yao wenyewe](18-browsers.md), kama ilivyo kwa [programu za wavuti](19-web-apps.md) na [programu za terminal](29-tuis.md).

## Faili na diski

### Files

Files (Folio) ni kidhibiti cha faili cha picha. `Super + Shift + F` huifungua, na `Super + Shift + Alt + F` huifungua katika saraka ambayo terminal yako imekaa, jambo ambalo huokoa kubofya sana. `Ctrl + L` hukuruhusu kuandika njia, na kubonyeza `Space` kwenye faili yoyote huionyesha kwa ukubwa kamili bila kuifungua.

![Files ikionyesha folda ya Pictures katika safuwima na onyesho la kukagua na maelezo ya picha iliyochaguliwa](images/guis-folio.webp)

Chomeka kijiti cha USB au kadi ya SD na hupachikwa kiotomatiki, kwa hiyo huonekana tu kwenye utepe. Kwa jambo lolote gumu zaidi — kuumbiza diski, kuangalia afya ya SMART, kuunda partitions — zindua _Disks_ kutoka kwenye menyu ya Omarchy (`Super + Space`). SMART ni ripoti ya afya ya diski yenyewe.

Diski iliyosimbwa huuliza nenosiri lake inapochomekwa. Ili moja ijifungue yenyewe:

1. Ongeza keyfile kwenye hiyo kwa `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Tafuta UUID ya partition iliyosimbwa kwa `lsblk -dno UUID /dev/sdX1`.
3. Weka keyfile kwenye `~/.config/omarchy/drive-keys/<UUID>`, inayoweza kusomwa na wewe tu (`chmod 600`).

Kama keyfile hiyo haipo au imekataliwa, unaulizwa nenosiri kama kawaida.

Kubofya mara mbili hufuata mipangilio chaguo-msingi yenye mantiki: picha, video, na muziki hufunguka katika Omaview, PDF katika Document Viewer, Markdown katika Omawrite, na maandishi ya kawaida katika kihariri chako, Plain isipokuwa uchague kingine chini ya _Setup > Defaults > Editor_.

#### Kompyuta nyingine, share za mtandao, na simu

Mashine zilizoko kwenye mtandao wako wa [Tailscale](36-networking.md#tailscale) huonekana zenyewe kwenye utepe wa Files, na hufunguka kupitia SFTP. Hiyo ndiyo njia rahisi zaidi ya kufikia kompyuta zako mwenyewe.

Share ya Windows au NAS huhitaji amri moja kwenye terminal kwanza. Omarchy huja na kinachohitajika kuzipachika, lakini Files haina kitufe cha kufanya hivyo:

```
gio mount smb://nas.local/photos
```

Huuliza jina la mtumiaji na nenosiri kama share inavitaka. Kisha share huonekana kama folda chini ya `/run/user/$UID/gvfs/`, ambayo unaweza kuifungua katika Files kwa kubonyeza `Ctrl + L` na kuandika njia hiyo, na kuibandika kwa `Ctrl + P` ili iwe kubofya mara moja wakati ujao. NFS hufanya kazi vivyo hivyo kwa `nfs://server/path`. `gio mount -u smb://nas.local/photos` huiondoa.

Simu ya Android hufanya kazi vivyo hivyo kupitia kebo ya USB. Weka simu kwenye _File transfer_ inapouliza kebo ni ya nini, kisha endesha `gio mount -li` ili kuona anwani yake (huanza na `mtp://`), ipachike kwa `gio mount`, na hifadhi yake huonekana katika folda hiyo hiyo.

iPhone hazitumiki kupitia kebo. Tumia [LocalSend](#localsend) badala yake, ambayo hufanya kazi na simu yoyote iliyoko kwenye Wi-Fi hiyo hiyo na haihitaji kebo kabisa.

#### Kufungua faili katika programu tofauti

Ili kufungua faili moja katika kitu kingine tofauti na chaguo-msingi, ibofye kwa kitufe cha kulia katika Files (au bonyeza `Alt + Enter`) na uchague kuifungua kwa programu nyingine.

Kivinjari chako, terminal, na kihariri huchaguliwa chini ya _Setup > Defaults_ katika menyu ya Omarchy, na kila programu hufuata chaguo hilo.

Kwa aina nyingine yoyote ya faili, unabadilisha chaguo-msingi kutoka kwenye terminal. Tuseme unataka PDF zifunguke katika Chrome badala ya Document Viewer:

1. Uliza ni aina gani ya faili: `xdg-mime query filetype ~/Documents/report.pdf` hujibu `application/pdf`.
2. Tafuta jina la programu: `ls /usr/share/applications ~/.local/share/applications` huorodhesha kila programu kama faili ya `.desktop`, na ya Chrome ni `google-chrome.desktop`.
3. Viunganishe viwili hivyo: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` huonyesha kilichowekwa sasa hivi.

### Disktree

Diski inapojaza na huna wazo lolote la kinachoila, zindua [Disktree](https://github.com/tobi/disktree) kutoka kwenye menyu ya Omarchy (`Super + Space`). Huonyesha ramani ya mti ya picha ya saraka yako ya nyumbani. Vitalu vikubwa huchukua nafasi zaidi; tembea ndani ya saraka kwa kibodi au kipanya, weka alama kwenye kinachopaswa kuondoka, na upitie chaguo zako kabla ya kuondoa chochote. Endesha `disktree --disk` ili kuchanganua diski nzima.

## Kuandika na ofisini

### Plain

[Plain](https://github.com/omacom/plain) ni kihariri cha maandishi cha Omarchy chenyewe kilicho rahisi mno kwa faili za config, na chenye vitufe vya kawaida kama `Ctrl + S`, `Ctrl + Z`, na `Ctrl + F`. Ni kihariri chaguo-msingi kwenye usakinishaji mpya, kwa hiyo ndicho kinachofungua faili za config na za maandishi isipokuwa uchague kingine chini ya _Setup > Defaults > Editor_.

![Plain ikihariri faili ya config ya Lua na orodha ya faili kwenye utepe](images/guis-plain.webp)

Unazindua Plain kwa `Super + Shift + N`, au kama _Text Editor_ kupitia menyu ya Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ni programu ya kuandika ya Markdown ya Omarchy yenyewe iliyo rahisi mno. Hakuna vault, hakuna plugin, ni wewe na maneno tu.

Unazindua Omawrite kwa `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ni programu ya bure na inayoweza kupanuliwa sana ya kuandika madokezo ambayo hutumia faili rahisi za Markdown kwa hifadhi.

Obsidian ni bure kwa madhumuni yote, ikiwa ni pamoja na matumizi ya kibinafsi, ya kibiashara, na yasiyo ya faida. Pia hutoa [nyongeza ya kibiashara ya kusawazisha](https://obsidian.md/sync) na programu za simu kwenye iOS na Android (tazama [bei](https://obsidian.md/pricing)).

Unazindua Obsidian kwa `Super + Shift + O`. Ili iifuate mandhari yako ya Omarchy, chagua mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ni kifurushi kamili cha ofisini chenye kichakataji maneno, lahajedwali, mawasilisho, programu ya kuchora, na zaidi. Hufanya kazi na faili kutoka Microsoft Office, kwa hiyo hii ni njia bora ya kuweza kufungua nyaraka hizo za Word.

Unazindua LibreOffice kupitia menyu ya Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ni programu ya mawasilisho ya Omarchy yenyewe. Deck yako ni faili moja ya Markdown yenye picha na video zake kando yake: andika kila slaidi chini ya onyesho la kukagua la moja kwa moja, buruta slaidi katika mpangilio, kisha wasilisha kwa skrini nzima au hamisha hadi PDF na PowerPoint. Hata huchukua mandhari yako ya Omarchy.

![Hype ikihariri slaidi, na vijipicha vya slaidi upande wa kushoto na Markdown ya slaidi chini ya onyesho la kukagua](images/guis-hype.webp)

Unazindua Hype kupitia menyu ya Omarchy (`Super + Space`). Bonyeza `?` ndani yake ili kuona kila kitufe cha mkato.

### Signed

[Signed](https://github.com/omacom/signed) ni njia ya Omarchy yenyewe ya kusaini PDF na kuzijaza. Weka sahihi yako iliyohifadhiwa, maandishi, na tarehe ya leo popote kwenye ukurasa, kisha hifadhi nakala iliyosainiwa kando ya asili. Tazama [Kujaza PDF](21-filling-out-pdfs.md) kwa jinsi ya kufanya hivyo.

![Signed na mkataba wa kupanga uliojazwa tarehe na sahihi](images/guis-signed.webp)

Unazindua Signed kupitia menyu ya Omarchy (`Super + Space`), au fungua PDF nayo kutoka kwenye kidhibiti cha faili.

## Picha, video na muziki

### Omaview

[Omaview](https://github.com/omacom/omaview) ni kitazamaji cha picha na kichezaji cha media cha Omarchy chenyewe: dirisha moja kwa picha zako, video, na muziki. Fungua picha na vitufe vya mishale hupita kwenye sehemu iliyobaki ya folda yake, `N` na `P` hufanya hivyo kwa chochote, na `Ctrl + M` huonyesha folda nzima kama gridi. Huonyesha picha za HEIC, AVIF, na JPEG XL pia, na huendelea kutoka ulipoachia katika chochote kirefu.

![Omaview ikionyesha folda ya picha kama gridi ya vijipicha](images/guis-omaview.webp)

Bonyeza `F` kwa skrini nzima, `E` kuhariri picha katika Omasnap au kupunguza video katika Omacut, `Ctrl + P` kuchapisha picha, na `Delete` kuhamishia faili kwenye Trash (`Ctrl + Z` huirudisha). Bonyeza `?` ndani yake ili kuona kila kitufe cha mkato.

Unazindua Omaview kama _Media Viewer_ kupitia menyu ya Omarchy (`Super + Space`), au bofya tu mara mbili picha, video, au wimbo katika kidhibiti cha faili.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ni kipunguza video cha Omarchy chenyewe. Unapohitaji tu kukata mwanzo na mwisho wa klipu, kinashinda kuwasha kihariri kamili cha video.

Unazindua Omacut kupitia menyu ya Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ni kinasa sauti cha webcam cha Omarchy chenyewe. Chagua kamera na maikrofoni yako mara moja, kisha bonyeza `Space` kurekodi, na tena kusitisha na kuendelea na rekodi hiyo hiyo. Daima hurekodi kwa azimio la juu zaidi la kamera yako, na kipimo cha maikrofoni cha moja kwa moja ili uweze kuangalia viwango vyako kabla ya kuanza.

Simamisha rekodi na hufunguka mara moja katika kihariri kilichojengwa ndani. Bofya klipu mara mbili ili kuigawanya, buruta vipini ili kupunguza kila kipande, na uondoe sehemu usizozitaka. Kisha ihifadhi kama MP4. Rekodi yako ya asili huhifadhiwa hadi utakapoiondoa, kwa hiyo unaweza kurudi daima na kuikata tofauti.

Unazindua Monologue kupitia menyu ya Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) hutengeneza picha, klipu za video, na nyimbo kwenye mashine yako mwenyewe kwa [modeli za ndani](32-ai.md#local-models) za Omarchy. Eleza picha na uitazame ikionekana, kisha ibadilishe kwa kusema kinachopaswa kubadilika.

![Fantasi ikionyesha picha iliyotengenezwa na matokeo ya awali pembeni](images/guis-fantasi.webp)

Unazindua Fantasi kupitia menyu ya Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hucheza muziki usioisha katika aina unayoichagua, uliotengenezwa kwenye mashine yako mwenyewe na modeli ya muziki ya ndani.

![Flowtunes ikicheza wimbo wa lo-fi na umbo la wimbi na vidhibiti vya kucheza](images/guis-flowtunes.webp)

Unazindua Flowtunes kupitia menyu ya Omarchy (`Super + Space`).

## Kushiriki na kutuma ujumbe

### LocalSend

[LocalSend](https://localsend.org/) hukuruhusu kutuma faili kwa vifaa vingine vilivyo kwenye mtandao huo huo vinavyoendesha programu hiyo, kama AirDrop ya Apple. Hata hivyo, hufanya kazi kwenye mifumo yote, kwa hiyo unaweza kutuma faili kwenda na kutoka Windows, macOS, Android, iOS, na bila shaka Linux.

Unaweza kufungua menyu ya Share kwa `Super + Ctrl + S` au chini ya _Trigger > Share_ katika menyu ya Omarchy. Inakupa chaguo nne:

- **Clipboard** hutuma chochote ulichonakili kama faili ya maandishi. Ni bora kwa kupeleka kiungo au kipande cha maandishi kwenye simu yako bila kujitumia barua pepe mwenyewe.
- **File** hufungua kichagua faili ambapo unaweza kuchagua kadhaa kwa mara moja.
- **Folder** hutuma saraka nzima.
- **Receive** hufungua LocalSend yenyewe ili kifaa kingine kiweze kukutumia kitu.

Jambo hilo hilo hufanya kazi kutoka kwenye terminal kwa `omarchy share clipboard`, `omarchy share file [path]`, na `omarchy share folder [path]`. Acha njia na utapata kichagua faili.

Unaweza pia kutuma moja kwa moja kutoka kwenye kidhibiti cha faili: bofya kwa kitufe cha kulia chaguo lolote katika Files na ulishiriki kwa LocalSend.

Firewall ya Omarchy imefungwa kwa chaguo-msingi isipokuwa kwa port ya LocalSend, kwa hiyo hii hufanya kazi mara moja kwenye usakinishaji mpya. Tazama [usalama](49-security.md).

### Signal

[Signal](https://signal.org/) ni mwanzilishi wa ujumbe uliosimbwa kutoka mwanzo hadi mwisho, na ni chaguo bora la mawasiliano kwa mtu yeyote ambaye angependa kutopitia moja ya makampuni makubwa ya teknolojia.

Unazindua Signal kwa `Super + Shift + G`. Si sehemu ya usakinishaji wa msingi, kwa hiyo mara ya kwanza unapobonyeza hivyo, Omarchy itajitolea kukusakinishia (pia iko chini ya _Install > Service_ katika menyu ya Omarchy).

## Huduma na michezo

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ni kikokotoo cha Omarchy chenyewe, ambacho hufunguka katika dirisha linaloelea.

Unazindua Omacalc kwa `Super + Shift + Q` (au kitufe cha kikokotoo, kama kibodi yako inacho).

### Aether

[Aether](https://github.com/bjarneo/aether) ni programu ya mandhari ambayo inaweza kutoa rangi kutoka kwenye picha ya usuli na kuzigeuza kuwa mandhari kamili na yenye mshikamano. Ni njia rahisi zaidi ya [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

Unazindua Aether kupitia menyu ya Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, katika menyu ya Omarchy (`Super + Space`), ndipo michezo midogo ya Omarchy inapokaa. Kila moja ni ukurasa mmoja wa wavuti unaofuata mandhari yako:

![Kizindua cha Game Vibes na Cards imechaguliwa na michezo zaidi upande wa kulia](images/guis-game-vibes.webp)

- **Checkmate** ni mchezo wa chess wa 3D dhidi ya rafiki au mpinzani aliyejengwa ndani.
- **Cards** ni Klondike solitaire.
- **Death Wish** ni mchezo wa platformer sahihi kwa pixel wenye vyumba kumi vilivyojaa miiba na misumeno.
- **Neon Swarm** ni mchezo wa upigaji wa arcade.

Game Vibes hufunguka kwa skrini nzima: `Super + F` huigeuza kuwa dirisha, na `Super + W` huifunga.

| Kitufe | Kazi |
| --- | --- |
| Mishale na `Return` | Chagua mchezo |
| `Esc` kutoka kwenye skrini ya kichwa cha mchezo, au `Q` ukiwa umesitishwa | Rudi kwenye orodha |
| `N` katika orodha | Anza mchezo mpya na [agent](32-ai.md) wako |
| `T` katika orodha | Badilisha mandhari ya kizindua: Cracktro, Synthwave, Arcade, au Terminal |
| `V` kwenye mchezo | Ifungue na soga ya agent kando yake na uendelee kuifanyia kazi moja kwa moja |

Michezo unayoitengeneza na agent huonekana hapa pia: chagua _Make something cool > Game_ katika paneli ya agents na ueleze moja, au taja mchezo ambao tayari uko katika Game Vibes ili kuendelea kuufanyia kazi. Agent huinakili katika `~/Games/vibes`, ambapo ni yako kuibadilisha, na huifungua inapomaliza. Unaweza kutengeneza nakala hiyo mwenyewe kwa `omarchy games vibes copy <game>`.

Mchezo ambao mtu mwingine anashiriki husakinishwa kama mandhari: chagua _Install > Gaming > Game Vibes_ na ubandike anwani yake ya git, au endesha `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ huiondoa tena, na _Update > Game Vibes Games_ huleta matoleo mapya. Michezo hutumia nakala ya three.js inayokuja na Omarchy, kwa hiyo hucheza bila muunganisho.
