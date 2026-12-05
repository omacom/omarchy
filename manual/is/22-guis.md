# Grafísk forrit

## Files

Files (Folio) er grafíski skráarstjórinn. `Super + Shift + F` opnar hann og `Super + Shift + Alt + F` opnar hann í möppunni sem útstöðin þín er í, sem sparar þér fullt af smellum. Með `Ctrl + L` geturðu slegið inn slóð og með því að ýta á `Space` á einhverja skrá færðu forskoðun af henni í fullri stærð án þess að opna hana.

Stingdu USB-lykli eða SD-korti í samband og það tengist sjálfkrafa, svo það birtist bara í hliðarstikunni. Fyrir allt sem er flóknara — að forsníða drif, athuga SMART-heilsu, búa til disksneiðar — ræstu _Disks_ úr forritaræsinum (`Super + Space`).

Dulritað drif biður um lykilorðið sitt þegar því er stungið í samband. Til að láta eitt aflæsast sjálfkrafa skaltu bæta lykilskrá við það með `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` og setja þá lykilskrá í `~/.config/omarchy/drive-keys/<UUID>`, nefnda eftir UUID-inu sem `lsblk -dno UUID /dev/sdX1` prentar fyrir dulrituðu disksneiðina, og aðeins læsilega af þér (`chmod 600`). Ef sú lykilskrá vantar eða henni er hafnað ertu beðin um lykilorðið eins og venjulega.

Tvísmellur fylgir skynsamlegum sjálfgefnum stillingum: myndir, myndbönd og tónlist opnast í Omaview, PDF-skjöl í Document Viewer, Markdown í Omawrite og venjulegur texti í ritlinum þínum, Plain nema þú veljir annan undir _Setup > Defaults > Editor_.

## Disktree

Þegar drifið fyllist og þú hefur ekki hugmynd um hvað er að éta það upp skaltu ræsa [Disktree](https://github.com/tobi/disktree) úr forritaræsinum (`Super + Space`). Það sýnir grafískt trékort af heimamöppunni þinni. Stærri kubbar taka meira pláss; farðu inn í möppur með lyklaborðinu eða músinni, merktu það sem á að fara og farðu yfir valið þitt áður en þú fjarlægir eitthvað. Keyrðu `disktree --disk` til að skanna allan diskinn.

## Obsidian

[Obsidian](https://obsidian.md/) er ókeypis og mjög útvíkkanlegt glósuforrit sem notar einfaldar Markdown-skrár til geymslu.

Obsidian er ókeypis í öllum tilgangi, þar á meðal til persónulegra nota, í viðskiptum og fyrir félagasamtök án hagnaðarsjónarmiða.

Obsidian býður einnig upp á [viðbót til samstillingar gegn gjaldi](https://obsidian.md/sync) með farsímaforritum á iOS og Android. (https://obsidian.md/pricing).

Þú ræsir Obsidian með `Super + Shift + O`. Til að nota samstillingu þema verðurðu að velja `Omarchy` þemað undir stillingum.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) er eigið, dauðeinfalt Markdown-ritforrit Omarchy. Engar hvelvingar, engar viðbætur, bara þú og orðin.

Þú ræsir Omawrite með `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) er eigið, dauðeinfalt ritforrit Omarchy fyrir stillingarskrár, með venjulegum lyklum á borð við `Ctrl + S`, `Ctrl + Z` og `Ctrl + F`. Það er sjálfgefni ritillinn á nýjum uppsetningum, svo það er það sem opnar stillingar- og textaskrár nema þú veljir annan undir _Setup > Defaults > Editor_.

Þú ræsir Plain með `Super + Shift + N`, eða sem _Text Editor_ í gegnum forritaræsinn (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) býr til myndir, myndbrot og lög á eigin vélinni þinni með [staðbundnu líkönunum](17-ai.md#local-models) frá Omarchy. Lýstu mynd og horfðu á hana birtast, breyttu henni síðan með því að segja hvað eigi að breytast.

Þú ræsir Fantasi í gegnum forritaræsinn (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spilar endalausa tónlist í þeirri tegund sem þú velur, búna til á eigin vélinni þinni af staðbundna tónlistarlíkaninu.

Þú ræsir Flowtunes í gegnum forritaræsinn (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) er einfalt myndvinnsluverkfæri sem er frábært til að skera til, breyta stærð og gera aðrar einfaldar breytingar. Búist bara ekki við valkosti við Photoshop. En það er samt með Magic Wand og lögum!

Þú ræsir Pinta í gegnum forritaræsinn (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) er þemaforrit sem getur dregið liti úr bakgrunnsmynd og breytt þeim í heildstætt, samræmt þema. Það er auðveldasta leiðin til að [búa til þitt eigið þema](43-making-your-own-theme.md).

Þú ræsir Aether í gegnum forritaræsinn (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) gerir þér kleift að senda skrár á önnur tæki á sama neti sem keyra forritið, eins og AirDrop frá Apple. Það virkar þó á mörgum kerfum, svo þú getur sent skrár til og frá Windows, macOS, Android, iOS og auðvitað Linux.

Þú getur opnað Share-valmyndina með `Super + Ctrl + S` eða undir _Trigger > Share_ í Omarchy-valmyndinni. Hún gefur þér fjóra möguleika:

- **Clipboard** sendir allt sem þú hefur afritað sem textaskrá. Frábært til að koma hlekk eða búti á símann þinn án þess að senda sjálfum þér tölvupóst.
- **File** opnar skráaveljara þar sem þú getur valið nokkrar í einu.
- **Folder** sendir heila möppu.
- **Receive** opnar LocalSend sjálft svo annað tæki geti sent þér eitthvað.

Sama hluturinn virkar úr útstöðinni með `omarchy share clipboard`, `omarchy share file [path]` og `omarchy share folder [path]`. Slepptu slóðinni og þú færð veljarann.

Þú getur líka sent beint úr skráarstjóranum: hægrismelltu á eitthvað val í Files og deildu því með LocalSend.

Eldveggur Omarchy er lokaður sjálfgefið nema fyrir port LocalSend, svo þetta virkar beint úr kassanum á nýrri uppsetningu. Sjá [öryggi](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) er heildstæður skrifstofupakki með ritvinnsluforriti, töflureikni, kynningum, teikniforriti og fleira. Hann er samhæfur skrám frá Microsoft Office, svo þetta er frábær leið til að geta opnað þessi Word-skjöl.

Þú ræsir LibreOffice í gegnum forritaræsinn (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) er eigið, dauðeinfalt kynningarforrit Omarchy. Kynningin þín er ein Markdown-skrá með myndum og myndböndum við hliðina: skrifaðu hverja glæru fyrir neðan lifandi forskoðun, dragðu glærurnar í röð, kynntu síðan í fullum skjá eða fluttu út í PDF og PowerPoint. Það tekur meira að segja upp Omarchy-þemað þitt.

Þú ræsir Hype í gegnum forritaræsinn (`Super + Space`). Ýttu á `?` inni í því til að sjá alla flýtilykla.

## Signed

[Signed](https://github.com/omacom/signed) er eigin, dauðeinföld leið Omarchy til að undirrita PDF-skjöl og fylla þau út. Settu vistaða undirskriftina þína, texta og dagsetningu dagsins í dag hvar sem er á síðu, vistaðu síðan undirritað afrit við hlið frumritsins. Sjá [Að fylla út PDF-skjöl](27-filling-out-pdfs.md) til að sjá hvernig.

Þú ræsir Signed í gegnum forritaræsinn (`Super + Space`), eða opnaðu PDF-skjal með því úr skráarstjóranum.

## Game Vibes

Game Vibes, í forritaræsinum (`Super + Space`), er þar sem litlu leikirnir frá Omarchy búa: Checkmate, þrívíður skákleikur gegn vini eða innbyggða andstæðingnum; Cards, Klondike-kaball; Death Wish, pixla-nákvæmur pallaleikur með tíu herbergjum fullum af göddum og sögum; og Neon Swarm, spilakassaskotleikur. Hver og einn er ein vefsíða sem fylgir þemanu þínu. Veldu einn með örvunum og `Enter` og farðu aftur á listann með `Esc` á titilskjá leiks eða `Q` á meðan hann er í hlé. Hann opnast í fullum skjá: `Super + F` gerir hann að glugga og `Super + W` lokar honum. Ýttu á `N` á listanum til að hefja nýjan leik með umboðsmanninum þínum, eða `V` á leik til að opna hann með umboðsmannaspjallinu við hliðina og halda áfram að vinna í honum í beinni.

Leikirnir sem þú býrð til með umboðsmanni birtast líka hér: veldu _Make something cool → Game_ í umboðsmannaborðinu og lýstu einum, eða nefndu leik sem er þegar í Game Vibes til að halda áfram að vinna í honum. Umboðsmaðurinn afritar hann í `~/Games/vibes`, þar sem hann er þinn til að breyta, og opnar hann þegar hann er búinn. Þú getur búið til það afrit sjálfur með `omarchy games vibes copy <game>`. Leikur sem einhver annar deilir setur upp eins og þema: veldu _Install > Gaming > Game Vibes_ og límdu git-vistfang hans, eða keyrðu `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ fjarlægir einn aftur og _Update > Game Vibes Games_ sækir nýjar útgáfur. Leikir nota afritið af three.js sem fylgir Omarchy, svo þeir spilast án nettengingar.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) er eiginn, dauðeinfaldi reiknivél Omarchy, sem opnast í fljótandi glugga.

Þú ræsir Omacalc með `Super + Shift + Q` (eða reiknivélarlyklinum, ef lyklaborðið þitt er með einn).

## Signal

[Signal](https://signal.org/) er brautryðjandi E2E-dulritaðra skilaboða og frábær samskiptamöguleiki fyrir alla sem vilja frekar ekki fara í gegnum eitt af stóru tæknifyrirtækjunum.

Þú ræsir Signal með `Super + Shift + G`. Hann er ekki hluti af grunnuppsetningunni, svo í fyrsta skipti sem þú ýtir á það býður Omarchy þér að setja hann upp fyrir þig (hann er líka undir _Install > Service_ í Omarchy-valmyndinni).

## Omaview

[Omaview](https://github.com/omacom/omaview) er eiginn, dauðeinfaldi myndskoðari og margmiðlunarspilari Omarchy: einn gluggi fyrir myndirnar þínar, myndböndin og tónlistina. Opnaðu mynd og örvalyklarnir þrepa í gegnum restina af möppunni hennar, `N` og `P` gera það fyrir allt, og `Ctrl + M` sýnir alla möppuna sem rist. Hann sýnir líka HEIC-, AVIF- og JPEG XL-myndir og heldur áfram þar sem þú hættir í öllu löngu.

Ýttu á `F` fyrir fullan skjá, `E` til að breyta mynd í Omasnap eða klippa myndband í Omacut, `Ctrl + P` til að prenta mynd og `Delete` til að færa skrá í ruslið (`Ctrl + Z` færir hana til baka). Ýttu á `?` inni í honum til að sjá alla flýtilykla.

Þú ræsir Omaview sem _Media Viewer_ í gegnum forritaræsinn (`Super + Space`), eða tvísmelltu bara á mynd, myndband eða lag í skráarstjóranum.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) er eiginn, dauðeinfaldi myndbands-klippir Omarchy. Þegar allt sem þú þarft er að klippa byrjunina og endann af broti, þá slær hann því við að ræsa fullan myndbandsritil.

Þú ræsir Omacut í gegnum forritaræsinn (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) er eiginn, dauðeinfaldi vefmyndavélarupptökutæki Omarchy. Veldu myndavélina þína og hljóðnemann einu sinni, ýttu síðan á `Space` til að taka upp og aftur til að gera hlé og halda áfram með sömu töku. Hann tekur alltaf upp í hæstu upplausn myndavélarinnar þinnar, með lifandi hljóðnemamæli svo þú getir athugað styrkinn áður en þú byrjar.

Stöðvaðu tökuna og hún opnast strax í innbyggðum klippiforriti. Tvísmelltu á brot til að skipta því, dragðu handföngin til að klippa hvert stykki til og fjarlægðu hlutana sem þú vilt ekki. Vistaðu það síðan sem MP4. Upprunalega upptakan þín er geymd þangað til þú hendir henni, svo þú getur alltaf komið til baka og klippt hana öðruvísi.

Þú ræsir Monologue í gegnum forritaræsinn (`Super + Space`).
