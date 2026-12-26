# Programu za Eneo-kazi

Hizi ni programu za picha zinazokuja na Omarchy, kwa mambo ambayo ungependelea kuyafanya nje ya terminali. Nyingi huanzia kwenye menyu ya Omarchy (`Super + Space`, kisha andika jina), na zile utakazotumia kila siku zina hotkey yao wenyewe. Vivinjari vina [sura yao wenyewe](18-browsers.md), kama ilivyo kwa [programu za wavuti](19-web-apps.md) na [programu za terminali](29-tuis.md).

## Faili na diski

### Files

Files (Folio) ni kidhibiti cha faili cha picha. `Super + Shift + F` huifungua, na `Super + Shift + Alt + F` huifungua kwenye saraka ambayo terminali yako iko kwa sasa, jambo linalokuokoa kubofya mara nyingi. `Ctrl + L` hukuruhusu kuandika njia, na kubofya `Space` kwenye faili yoyote huihakiki kwa ukubwa kamili bila kuifungua.

![Files ikionyesha folda ya Pictures katika safuwima na hakiki na maelezo ya picha iliyochaguliwa](images/guis-folio.webp)

Chomeka kijiti cha USB au kadi ya SD na itapandishwa kiotomatiki, hivyo inaonekana tu kwenye utepe. Kwa jambo lolote la ndani zaidi — kuumbiza diski, kuangalia afya ya SMART, kuunda sehemu — fungua _Disks_ kutoka kwenye menyu ya Omarchy (`Super + Space`). SMART ni ripoti ya afya ya diski yenyewe.

Diski iliyosimbwa kwa njia fiche huomba nenosiri lake inapochomekwa. Ili moja ifunguke yenyewe:

1. Ongeza keyfile kwake kwa `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Tafuta UUID ya sehemu iliyosimbwa kwa njia fiche kwa `lsblk -dno UUID /dev/sdX1`.
3. Weka keyfile katika `~/.config/omarchy/drive-keys/<UUID>`, isomwe na wewe tu (`chmod 600`).

Ikiwa keyfile hiyo haipo au imekataliwa, utaombwa nenosiri kama kawaida.

Kubofya mara mbili hufuata chaguo-msingi zenye maana: picha, video, na muziki hufunguka katika Omaview, PDF katika Document Viewer, Markdown katika Omawrite, na maandishi ya kawaida katika kihariri chako, Plain isipokuwa ukichagua kingine chini ya _Setup > Defaults > Editor_.

#### Kompyuta nyingine, migawanyo ya mtandao, na simu

Mashine zilizoko kwenye mtandao wako wa [Tailscale](36-networking.md#tailscale) huonekana zenyewe kwenye utepe wa Files, na hufunguka kupitia SFTP. Hiyo ndiyo njia rahisi zaidi ya kufikia kompyuta zako mwenyewe.

Mgawanyo wa Windows au NAS huhitaji amri moja kwenye terminali kwanza. Omarchy huja na kinachohitajika kuzipandisha, lakini Files haina kitufe cha kufanya hivyo:

```
gio mount smb://nas.local/photos
```

Huomba jina la mtumiaji na nenosiri ikiwa mgawanyo unavitaka. Kisha mgawanyo huonekana kama folda chini ya `/run/user/$UID/gvfs/`, ambayo unaweza kuifungua katika Files kwa kubofya `Ctrl + L` na kuandika njia hiyo, na kuibandika kwa `Ctrl + P` ili iwe kubofya mara moja wakati ujao. NFS hufanya kazi vivyo hivyo kwa `nfs://server/path`. `gio mount -u smb://nas.local/photos` huiondoa.

Simu ya Android hufanya kazi vivyo hivyo kupitia kebo ya USB. Weka simu kwenye _File transfer_ inapouliza kebo ni ya nini, kisha endesha `gio mount -li` ili kuona anwani yake (huanza na `mtp://`), ipandishe kwa `gio mount`, na hifadhi yake itaonekana kwenye folda hiyo hiyo.

iPhone hazitumiki kupitia kebo. Tumia [LocalSend](#localsend) badala yake, ambayo hufanya kazi na simu yoyote iliyo kwenye Wi-Fi ile ile na haihitaji kebo kabisa.

#### Kufungua faili katika programu tofauti

Ili kufungua faili moja katika kitu kingine tofauti na chaguo-msingi, ibofye kwa kitufe cha kulia katika Files (au bofya `Alt + Enter`) na uchague kuifungua kwa programu nyingine.

Kivinjari chako, terminali, na kihariri huchaguliwa chini ya _Setup > Defaults_ katika menyu ya Omarchy, na kila programu hufuata chaguo hilo.

Kwa aina nyingine yoyote ya faili, unabadilisha chaguo-msingi kutoka kwenye terminali. Kwa mfano unataka PDF zifunguke katika Chrome badala ya Document Viewer:

1. Uliza ni aina gani ya faili: `xdg-mime query filetype ~/Documents/report.pdf` hujibu `application/pdf`.
2. Tafuta jina la programu: `ls /usr/share/applications ~/.local/share/applications` huorodhesha kila programu kama faili ya `.desktop`, na ya Chrome ni `google-chrome.desktop`.
3. Viunganishe viwili hivyo: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` huonyesha kilichowekwa sasa hivi.

### Disktree

Diski inapojaza na huna wazo lolote la kinachoila, fungua [Disktree](https://github.com/tobi/disktree) kutoka kwenye menyu ya Omarchy (`Super + Space`). Huonyesha ramani ya mti ya picha ya saraka yako ya nyumbani. Vitalu vikubwa huchukua nafasi zaidi; tembea ndani ya saraka kwa kibodi au kipanya, weka alama kwenye kinachopaswa kuondoka, na upitie machaguo yako kabla ya kuondoa chochote. Endesha `disktree --disk` ili kuchanganua diski nzima.

## Kuandika na ofisi

### Plain

[Plain](https://github.com/omacom/plain) ni kihariri cha maandishi rahisi mno cha Omarchy mwenyewe kwa ajili ya faili za usanidi, chenye vitufe vya kawaida kama `Ctrl + S`, `Ctrl + Z`, na `Ctrl + F`. Ndicho kihariri chaguo-msingi kwenye usakinishaji mpya, hivyo ndicho kinachofungua faili za usanidi na za maandishi isipokuwa ukichagua kingine chini ya _Setup > Defaults > Editor_.

![Plain ikihariri faili ya usanidi ya Lua na orodha ya faili kwenye utepe](images/guis-plain.webp)

Unaanzisha Plain kwa `Super + Shift + N`, au kama _Text Editor_ kupitia menyu ya Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ni programu ya uandishi wa Markdown rahisi mno ya Omarchy mwenyewe. Hakuna vault, hakuna plugin, ni wewe na maneno tu.

Unaanzisha Omawrite kwa `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) ni programu ya kuchukua madokezo isiyolipishwa na inayoweza kupanuliwa sana inayotumia faili rahisi za Markdown kwa hifadhi.

Obsidian ni bure kwa madhumuni yote, ikiwa ni pamoja na matumizi ya kibinafsi, ya kibiashara, na yasiyo ya faida. Pia hutoa [nyongeza ya kibiashara ya kusawazisha](https://obsidian.md/sync) na programu za simu kwenye iOS na Android (tazama [bei](https://obsidian.md/pricing)).

Unaanzisha Obsidian kwa `Super + Shift + O`. Ili iifuate mandhari yako ya Omarchy, chagua mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) ni kifurushi kamili cha ofisi chenye kichakataji maneno, lahajedwali, mawasilisho, programu ya kuchora, na zaidi. Inaoana na faili kutoka Microsoft Office, hivyo hii ni njia bora ya kuweza kufungua nyaraka hizo za Word.

Unaanzisha LibreOffice kupitia menyu ya Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) ni programu ya mawasilisho ya Omarchy mwenyewe. Deck yako ni faili moja ya Markdown yenye picha na video zake kando yake: andika kila slaidi chini ya hakiki ya moja kwa moja, buruta slaidi katika mpangilio, kisha wasilisha kwa skrini nzima au hamisha hadi PDF na PowerPoint. Hata huchukua mandhari yako ya Omarchy.

![Hype ikihariri slaidi, na vijipicha vya slaidi upande wa kushoto na Markdown ya slaidi chini ya hakiki](images/guis-hype.webp)

Unaanzisha Hype kupitia menyu ya Omarchy (`Super + Space`). Bofya `?` ndani yake ili kuona kila hotkey.

### Signed

[Signed](https://github.com/omacom/signed) ni njia ya Omarchy mwenyewe ya kutia saini PDF na kuzijaza. Weka saini yako iliyohifadhiwa, maandishi, na tarehe ya leo popote kwenye ukurasa, kisha hifadhi nakala iliyotiwa saini kando ya asili. Tazama [Kujaza PDF](21-filling-out-pdfs.md) ili kujua jinsi gani.

![Signed ikiwa na makubaliano ya kukodi yaliyojazwa tarehe na saini](images/guis-signed.webp)

Unaanzisha Signed kupitia menyu ya Omarchy (`Super + Space`), au fungua PDF nayo kutoka kwenye kidhibiti cha faili.

## Picha, video na muziki

### Omaview

[Omaview](https://github.com/omacom/omaview) ni kitazamaji picha na kicheza media cha Omarchy mwenyewe: dirisha moja kwa picha, video, na muziki wako. Fungua picha na vitufe vya mishale hupita kwenye folda yake yote iliyobaki, `N` na `P` hufanya hivyo kwa chochote, na `Ctrl + M` huonyesha folda nzima kama gridi. Huonyesha pia picha za HEIC, AVIF, na JPEG XL, na huendelea ulipoishia katika kitu chochote kirefu.

![Omaview ikionyesha folda ya picha kama gridi ya vijipicha](images/guis-omaview.webp)

Bofya `F` kwa skrini nzima, `E` kuhariri picha katika Omasnap au kupunguza video katika Omacut, `Ctrl + P` kuchapisha picha, na `Delete` kuhamisha faili hadi kwenye Trash (`Ctrl + Z` huirudisha). Bofya `?` ndani yake ili kuona kila hotkey.

Unaanzisha Omaview kama _Media Viewer_ kupitia menyu ya Omarchy (`Super + Space`), au bofya mara mbili tu picha, video, au wimbo katika kidhibiti cha faili.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) ni kipunguza video cha Omarchy mwenyewe. Wakati unachohitaji tu ni kukata mwanzo na mwisho wa klipu, inashinda kuwasha kihariri kamili cha video.

Unaanzisha Omacut kupitia menyu ya Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) ni kinasa cha webcam cha Omarchy mwenyewe. Chagua kamera na maikrofoni yako mara moja, kisha bofya `Space` kurekodi, na tena kusitisha na kuendeleza take ile ile. Daima hurekodi kwa mwonekano wa juu zaidi wa kamera yako, na mita ya maikrofoni ya moja kwa moja ili uweze kuangalia viwango vyako kabla ya kuanza.

Sitisha take na itafunguka mara moja katika kihariri kilichojengwa ndani. Bofya klipu mara mbili ili kuigawanya, buruta vishikio ili kupunguza kila kipande, na uondoe sehemu usizozitaka. Kisha ihifadhi kama MP4. Rekodi yako ya asili huhifadhiwa hadi uitupilie, hivyo unaweza kurudi kila wakati na kuikata tofauti.

Unaanzisha Monologue kupitia menyu ya Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) hutengeneza picha, klipu za video, na nyimbo kwenye mashine yako mwenyewe kwa [modeli za ndani](32-ai.md#local-models) za Omarchy. Eleza picha na uitazame ikitokea, kisha ibadilishe kwa kusema kinachopaswa kubadilika.

![Fantasi ikionyesha picha iliyotengenezwa na matokeo ya awali chini kando](images/guis-fantasi.webp)

Unaanzisha Fantasi kupitia menyu ya Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hucheza muziki usioisha katika aina unayoichagua, uliotengenezwa kwenye mashine yako mwenyewe na modeli ya muziki ya ndani.

![Flowtunes ikicheza wimbo wa lo-fi na umbo la wimbi na vidhibiti vya uchezaji](images/guis-flowtunes.webp)

Unaanzisha Flowtunes kupitia menyu ya Omarchy (`Super + Space`).

## Kushiriki na kutuma ujumbe

### LocalSend

[LocalSend](https://localsend.org/) hukuruhusu kutuma faili kwa vifaa vingine vilivyo kwenye mtandao ule ule vinavyoendesha programu, kama AirDrop ya Apple. Hata hivyo, inafanya kazi kwenye majukwaa mengi, hivyo unaweza kutuma faili kwenda na kutoka Windows, macOS, Android, iOS, na bila shaka Linux.

Unaweza kufungua menyu ya Share kwa `Super + Ctrl + S` au chini ya _Trigger > Share_ katika menyu ya Omarchy. Inakupa chaguo nne:

- **Clipboard** hutuma chochote ulichonakili kama faili ya maandishi. Nzuri kwa kupeleka kiungo au kijisehemu kwenye simu yako bila kujitumia barua pepe mwenyewe.
- **File** hufungua kichagua faili ambapo unaweza kuchagua kadhaa mara moja.
- **Folder** hutuma saraka nzima.
- **Receive** hufungua LocalSend yenyewe ili kifaa kingine kiweze kukutumia kitu.

Kitu hicho hicho hufanya kazi kutoka kwenye terminali kwa `omarchy share clipboard`, `omarchy share file [path]`, na `omarchy share folder [path]`. Acha njia na utapata kichaguzi.

Unaweza pia kutuma moja kwa moja kutoka kwenye kidhibiti cha faili: bofya kwa kitufe cha kulia uteuzi wowote katika Files na uishiriki na LocalSend.

Ngome ya Omarchy imefungwa kwa chaguo-msingi isipokuwa mlango wa LocalSend, hivyo hii hufanya kazi mara moja kwenye usakinishaji mpya. Tazama [usalama](49-security.md).

### Signal

[Signal](https://signal.org/) ni mwanzilishi wa utumaji ujumbe uliosimbwa kwa njia fiche mwisho hadi mwisho, na ni chaguo bora la mawasiliano kwa yeyote ambaye angependelea asipitie katika moja ya makampuni makubwa ya teknolojia.

Unaanzisha Signal kwa `Super + Shift + G`. Si sehemu ya usakinishaji wa msingi, hivyo mara ya kwanza unapobofya hiyo, Omarchy itajitolea kuisakinisha kwa ajili yako (pia iko chini ya _Install > Service_ katika menyu ya Omarchy).

## Huduma na michezo

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ni kikokotoo cha Omarchy mwenyewe, ambacho hufunguka katika dirisha linaloelea.

Unaanzisha Omacalc kwa `Super + Shift + Q` (au kitufe cha kikokotoo, ikiwa kibodi yako ina kimoja).

### Aether

[Aether](https://github.com/bjarneo/aether) ni programu ya mandhari inayoweza kutoa rangi kutoka kwenye picha ya usuli na kuzigeuza kuwa mandhari kamili, yenye mshikamano. Ndiyo njia rahisi zaidi ya [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

Unaanzisha Aether kupitia menyu ya Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, katika menyu ya Omarchy (`Super + Space`), ndipo michezo midogo ya Omarchy huishi. Kila moja ni ukurasa mmoja wa wavuti unaofuata mandhari yako:

![Kizindua cha Game Vibes kikiwa na Cards imechaguliwa na michezo zaidi upande wa kulia](images/guis-game-vibes.webp)

- **Checkmate** ni mchezo wa chesi wa 3D dhidi ya rafiki au mpinzani aliyejengwa ndani.
- **Cards** ni Klondike solitaire.
- **Death Wish** ni mchezo wa jukwaa wa usahihi wa pikseli wa vyumba kumi vilivyojaa miiba na misumeno.
- **Neon Swarm** ni mchezo wa upigaji wa arcade.

Game Vibes hufunguka kwa skrini nzima: `Super + F` huifanya kuwa dirisha, na `Super + W` huifunga.

| Kitufe | Kazi |
| --- | --- |
| Mishale na `Return` | Chagua mchezo |
| `Esc` kutoka kwenye skrini ya kichwa cha mchezo, au `Q` ukiwa umesitishwa | Rudi kwenye orodha |
| `N` katika orodha | Anza mchezo mpya na [agent](32-ai.md) wako |
| `T` katika orodha | Badilisha mandhari ya kizindua: Cracktro, Synthwave, Arcade, au Terminal |
| `V` kwenye mchezo | Ifungue na soga ya agent kando yake na uendelee kuifanyia kazi moja kwa moja |

Michezo unayoitengeneza na agent pia huonekana hapa: chagua _Vibe Studios > Game_ katika paneli ya agents na ueleze moja, au taja mchezo tayari ulioko katika Game Vibes ili kuendelea kuufanyia kazi. Agent huinakili hadi `~/Games/vibes`, ambapo ni yako kuibadilisha, na huifungua inapomaliza. Unaweza kutengeneza nakala hiyo mwenyewe kwa `omarchy games vibes copy <game>`.

Mchezo anaoushiriki mtu mwingine husakinishwa kama mandhari: chagua _Install > Gaming > Game Vibes_ na ubandike anwani yake ya git, au endesha `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ huiondoa tena, na _Update > Game Vibes Games_ huleta matoleo mapya. Michezo hutumia nakala ya three.js inayokuja na Omarchy, hivyo huchezwa bila muunganisho.
