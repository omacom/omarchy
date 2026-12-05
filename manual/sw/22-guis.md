# GUI

## Files

Files (Folio) ni kidhibiti faili cha picha. `Super + Shift + F` hukifungua, na `Super + Shift + Alt + F` hukifungua katika saraka ambayo terminali yako iko, jambo linalookoa kubofya mara nyingi. `Ctrl + L` hukuruhusu kuandika njia, na kubonyeza `Space` kwenye faili yoyote huihakiki kwa ukubwa kamili bila kuifungua.

Chomeka kifimbo cha USB au kadi ya SD na hupachikwa kiotomatiki, kwa hivyo huonekana tu kwenye utepe. Kwa jambo lolote gumu zaidi — kuumbiza kiendeshi, kuangalia afya ya SMART, kuunda vizuizi — zindua _Disks_ kutoka kwenye kizindua programu (`Super + Space`).

Kiendeshi kilichosimbwa kwa njia fiche huomba nenosiri lake kinapochomekwa. Ili kimoja kijifungue chenyewe, ongeza keyfile kwake kwa `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` na uweke keyfile hiyo katika `~/.config/omarchy/drive-keys/<UUID>`, iliyopewa jina la UUID ambayo `lsblk -dno UUID /dev/sdX1` huchapisha kwa kizuizi kilichosimbwa kwa njia fiche, na inayoweza kusomwa na wewe tu (`chmod 600`). Ikiwa keyfile hiyo haipo au imekataliwa, unaombwa nenosiri kama kawaida.

Kubofya mara mbili hufuata chaguo-msingi zenye maana: picha, video, na muziki hufunguka katika Omaview, PDF katika Document Viewer, Markdown katika Omawrite, na maandishi ya kawaida katika kihariri chako, Plain isipokuwa ukichagua kingine chini ya _Setup > Defaults > Editor_.

## Disktree

Kiendeshi kinapojaa na huna wazo lolote la kinachokila, zindua [Disktree](https://github.com/tobi/disktree) kutoka kwenye kizindua programu (`Super + Space`). Huonyesha ramani ya mti ya picha ya saraka yako ya nyumbani. Vitalu vikubwa huchukua nafasi zaidi; tembea ndani ya saraka kwa kibodi au kipanya, taja kile kinachopaswa kwenda, na hakiki chaguo zako kabla ya kuondoa chochote. Endesha `disktree --disk` ili kuchanganua diski nzima.

## Obsidian

[Obsidian](https://obsidian.md/) ni programu huru na inayoweza kupanuliwa sana ya kuandika noti inayotumia faili rahisi za Markdown kwa uhifadhi.

Obsidian ni huru kwa madhumuni yote, ikiwa ni pamoja na matumizi ya kibinafsi, ya kibiashara, na yasiyo ya faida.

Obsidian pia hutoa [nyongeza ya kibiashara ya kusawazisha](https://obsidian.md/sync) na programu za simu kwenye iOS na Android. (https://obsidian.md/pricing).

Unaanzisha Obsidian kwa `Super + Shift + O`. Ili kutumia usawazishaji wa mandhari, lazima uchague mandhari ya `Omarchy` chini ya mipangilio.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) ni programu ya Omarchy yenyewe rahisi mno ya kuandika Markdown. Hakuna vault, hakuna programu-jalizi, ni wewe tu na maneno.

Unaanzisha Omawrite kwa `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) ni kihariri cha maandishi cha Omarchy yenyewe rahisi mno kwa faili za usanidi, chenye vitufe vya kawaida kama `Ctrl + S`, `Ctrl + Z`, na `Ctrl + F`. Ndicho kihariri chaguo-msingi kwenye usakinishaji mpya, kwa hivyo ndicho kinachofungua faili za usanidi na maandishi isipokuwa ukichagua kingine chini ya _Setup > Defaults > Editor_.

Unaanzisha Plain kwa `Super + Shift + N`, au kama _Text Editor_ kupitia kizindua programu (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) hutengeneza picha, klipu za video, na nyimbo kwenye mashine yako mwenyewe kwa [miundo ya ndani](17-ai.md#local-models) ya Omarchy. Eleza picha na uitazame ikitokea, kisha ibadilishe kwa kusema kile kinachopaswa kubadilika.

Unaanzisha Fantasi kupitia kizindua programu (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) hucheza muziki usioisha katika aina unayoichagua, uliotengenezwa kwenye mashine yako mwenyewe na muundo wa muziki wa ndani.

Unaanzisha Flowtunes kupitia kizindua programu (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) ni zana ya msingi ya kuhariri picha ambayo ni nzuri kwa kukata, kubadilisha ukubwa, na uendeshaji mwingine wa msingi. Usitegemee tu mbadala wa Photoshop. Lakini bado inayo Magic Wand na tabaka!

Unaanzisha Pinta kupitia kizindua programu (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) ni programu ya mandhari inayoweza kutoa rangi kutoka kwenye picha ya mandharinyuma na kuzigeuza kuwa mandhari kamili, yenye uwiano. Ndiyo njia rahisi zaidi ya [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

Unaanzisha Aether kupitia kizindua programu (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) hukuruhusu kutuma faili kwa vifaa vingine vilivyo kwenye mtandao huo huo vinavyoendesha programu, kama AirDrop ya Apple. Hata hivyo, inafanya kazi kwenye majukwaa mengi, kwa hivyo unaweza kutuma faili kwenda na kutoka Windows, macOS, Android, iOS, na bila shaka Linux.

Unaweza kufungua menyu ya Share kwenye `Super + Ctrl + S` au chini ya _Trigger > Share_ kwenye menyu ya Omarchy. Inakupa chaguo nne:

- **Clipboard** hutuma chochote ulichonakili kama faili ya maandishi. Nzuri kwa kuweka kiungo au kijisehemu kwenye simu yako bila kujitumie barua pepe.
- **File** hufungua kiteua faili ambapo unaweza kuchagua kadhaa mara moja.
- **Folder** hutuma saraka nzima.
- **Receive** hufungua LocalSend yenyewe ili kifaa kingine kiweze kukutumia kitu.

Jambo hilo hilo hufanya kazi kutoka kwenye terminali kwa `omarchy share clipboard`, `omarchy share file [path]`, na `omarchy share folder [path]`. Acha njia na unapata kiteuzi.

Unaweza pia kutuma moja kwa moja kutoka kwenye kidhibiti faili: bofya kulia uteuzi wowote katika Files na uishiriki na LocalSend.

Ngome ya Omarchy imefungwa kwa chaguo-msingi isipokuwa kwa mlango wa LocalSend, kwa hivyo hii hufanya kazi mara moja kwenye usakinishaji mpya. Tazama [usalama](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) ni kifurushi kamili cha ofisi chenye kichakataji maneno, lahajedwali, mawasilisho, programu ya kuchora, na zaidi. Inaoana na faili kutoka Microsoft Office, kwa hivyo hii ni njia nzuri ya kuweza kufungua nyaraka hizo za Word.

Unaanzisha LibreOffice kupitia kizindua programu (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) ni programu ya mawasilisho ya Omarchy yenyewe rahisi mno. Wasilisho lako ni faili moja ya Markdown yenye picha na video zake kando yake: andika kila slaidi chini ya hakiki ya moja kwa moja, buruta slaidi katika mpangilio, kisha wasilisha kwa skrini nzima au hamisha hadi PDF na PowerPoint. Hata huchukua mandhari yako ya Omarchy.

Unaanzisha Hype kupitia kizindua programu (`Super + Space`). Bonyeza `?` ndani yake ili kuona kila mkato.

## Signed

[Signed](https://github.com/omacom/signed) ni njia ya Omarchy yenyewe rahisi mno ya kutia saini PDF na kuzijaza. Weka sahihi yako uliyohifadhi, maandishi, na tarehe ya leo popote kwenye ukurasa, kisha hifadhi nakala iliyotiwa saini kando ya asili. Tazama [Kujaza PDF](27-filling-out-pdfs.md) kwa jinsi ya kufanya.

Unaanzisha Signed kupitia kizindua programu (`Super + Space`), au fungua PDF nayo kutoka kwenye kidhibiti faili.

## Game Vibes

Game Vibes, katika kizindua programu (`Super + Space`), ndipo michezo midogo ya Omarchy huishi: Checkmate, mchezo wa sataranji wa 3D dhidi ya rafiki au mpinzani aliyejengwa ndani; Cards, Klondike solitaire; Death Wish, mchezo wa majukwaa sahihi kwa pikseli wenye vyumba kumi vilivyojaa miiba na misumeno; na Neon Swarm, mchezo wa upigaji risasi wa arcade. Kila mmoja ni ukurasa mmoja wa wavuti unaofuata mandhari yako. Chagua mmoja kwa mishale na `Enter`, na urudi kwenye orodha kwa `Esc` kutoka kwenye skrini ya kichwa ya mchezo au `Q` ukiwa umesitishwa. Hufunguka kwa skrini nzima: `Super + F` huufanya kuwa dirisha, na `Super + W` huufunga. Bonyeza `N` kwenye orodha ili kuanza mchezo mpya na wakala wako, au `V` kwenye mchezo ili kuufungua na gumzo la wakala kando yake na kuendelea kuufanyia kazi moja kwa moja.

Michezo unayoitengeneza na wakala pia huonekana hapa: chagua _Make something cool → Game_ kwenye paneli ya mawakala na ueleze mmoja, au taja mchezo ambao tayari uko katika Game Vibes ili kuendelea kuufanyia kazi. Wakala huunakili hadi `~/Games/vibes`, ambapo ni wako kuubadilisha, na huufungua unapomaliza. Unaweza kutengeneza nakala hiyo mwenyewe kwa `omarchy games vibes copy <game>`. Mchezo ambao mtu mwingine anashiriki husakinishwa kama mandhari: chagua _Install > Gaming > Game Vibes_ na ubandike anwani yake ya git, au endesha `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ huondoa mmoja tena, na _Update > Game Vibes Games_ huleta matoleo mapya. Michezo hutumia nakala ya three.js inayokuja na Omarchy, kwa hivyo hucheza bila muunganisho.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) ni kikokotoo cha Omarchy yenyewe rahisi mno, kinachofunguka katika dirisha linaloelea.

Unaanzisha Omacalc kwa `Super + Shift + Q` (au kitufe cha kikokotoo, ikiwa kibodi yako inacho).

## Signal

[Signal](https://signal.org/) ni mwanzilishi wa utumaji ujumbe uliosimbwa kwa njia fiche wa E2E, na chaguo zuri la mawasiliano kwa yeyote ambaye angalipendelea kutoipitia moja ya makampuni makubwa ya teknolojia.

Unaanzisha Signal kwa `Super + Shift + G`. Si sehemu ya usakinishaji wa msingi, kwa hivyo mara ya kwanza unapobonyeza hiyo, Omarchy itatoa kukusakinishia (pia iko chini ya _Install > Service_ kwenye menyu ya Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) ni kitazama picha na kicheza media cha Omarchy yenyewe rahisi mno: dirisha moja kwa picha, video, na muziki wako. Fungua picha na vitufe vya mishale hupitia folda yake yote iliyobaki, `N` na `P` hufanya hivyo kwa kitu chochote, na `Ctrl + M` huonyesha folda nzima kama gridi. Huonyesha picha za HEIC, AVIF, na JPEG XL pia, na huendelea ulipoishia katika kitu chochote kirefu.

Bonyeza `F` kwa skrini nzima, `E` kuhariri picha katika Omasnap au kupunguza video katika Omacut, `Ctrl + P` kuchapisha picha, na `Delete` kuhamisha faili hadi kwenye Trash (`Ctrl + Z` huirudisha). Bonyeza `?` ndani yake ili kuona kila mkato.

Unaanzisha Omaview kama _Media Viewer_ kupitia kizindua programu (`Super + Space`), au bofya mara mbili tu picha, video, au wimbo katika kidhibiti faili.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) ni kipunguza video cha Omarchy yenyewe rahisi mno. Wakati unachohitaji ni kukata mwanzo na mwisho wa klipu, hushinda kuwasha kihariri kamili cha video.

Unaanzisha Omacut kupitia kizindua programu (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) ni kinasa kamera ya wavuti cha Omarchy yenyewe rahisi mno. Chagua kamera na maikrofoni yako mara moja, kisha bonyeza `Space` ili kurekodi, na tena ili kusitisha na kuendelea na teki hiyo hiyo. Daima hurekodi kwa ubora wa juu zaidi wa kamera yako, na mita ya maikrofoni ya moja kwa moja ili uweze kuangalia viwango vyako kabla ya kuanza.

Sitisha teki na hufunguka mara moja katika kihariri kilichojengwa ndani. Bofya mara mbili klipu ili kuigawanya, buruta vishikio ili kupunguza kila kipande, na ondoa sehemu usizozitaka. Kisha ihifadhi kama MP4. Rekodi yako asili huhifadhiwa hadi utakapoiondoa, kwa hivyo unaweza kurudi daima na kuikata tofauti.

Unaanzisha Monologue kupitia kizindua programu (`Super + Space`).
