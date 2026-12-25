# Skeljarviðbætur

Næstum allt sem þú sérð á Omarchy-skjáborðinu er viðbót: efsta stikan og hver einasta græja á henni, spjöldin sem falla niður frá henni, yfirlögin á öllum skjánum eins og emoji-valið og klippiborðsstjórinn, Omarchy-valmyndin sjálf, læsiskjárinn og bakgrunnsþjónusturnar sem fylgjast með rafhlöðunni þinni og hita skjáinn upp á nóttunni. Þau keyra öll inni í einu langlífu forriti sem heitir `omarchy-shell`, byggt á Quickshell.

Það skiptir þig máli vegna þess að það þýðir að þú getur slökkt á hlutum skjáborðsins, skipt þeim út, bætt við þeim sem aðrir hafa búið til eða skrifað þína eigin, án þess að snerta eina einustu línu í frumkóða Omarchy.

Það eru tvær tegundir:

- **Innbyggðar viðbætur** fylgja Omarchy og búa í `$OMARCHY_PATH/shell/plugins/`. Auðkenni þeirra byrja öll á `omarchy.`, eins og `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Það forskeyti er frátekið, svo viðbót frá neinum öðrum getur ekki gert tilkall til þess.
- **Viðbætur frá þriðja aðila** eru allt sem þú bætir við sjálfur, þínar eigin tilraunir eða eitthvað sem þú fannst á netinu. Þær búa í `~/.config/omarchy/plugins/` og fá takmarkaðri sýn á skelina en þær innbyggðu.

## Að sjá hvað þú ert með

```
omarchy plugin list
```

Það prentar hverja viðbót með auðkenni hennar, hvort hún sé virk, hvort hún sé innbyggð eða frá þriðja aðila, tegundir hennar og birtingarnafn hennar. Bættu við `--json` ef þú ætlar að mata eitthvað annað með þessu.

## Að kveikja og slökkva á þeim

Notaðu _Setup > Plugins_ í Omarchy-valmyndinni (`Super + Space`), þar sem eru Enable, Disable, Add, Clone og Remove, hvert með veljara sem býður aðeins upp á þær viðbætur sem eiga við fyrir þá aðgerð. Eða frá útstöðinni:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Stikan sjálf er viðbót sem ekki er hægt að slökkva á. Það er alltaf nákvæmlega ein stika, svo þú skiptir henni út með því að virkja aðra. Hvar græjur sitja á stikunni er fjallað um í [efstu stikunni](09-the-top-bar.md).

## Að bæta við viðbót sem einhver annar bjó til

Byrjaðu á [plugins.omarchy.org](https://plugins.omarchy.org), markaðstorginu fyrir Omarchy skeljarviðbætur. Viðbót frá þriðja aðila er bara git-geymsla með `manifest.json` í rótinni, svo þú bætir einni við með vefslóð hennar, frá _Setup > Plugins > Add_ eða útstöðinni:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Áður en hún gerir nokkuð sýnir hún þér vefslóðina og biður þig um að staðfesta. Taktu því alvarlega: viðbót er kóði án sandkassa sem keyrir inni í skjáborðinu þínu, með aðgang að öllu sem notandareikningurinn þinn nær til. Omarchy heldur auðkenningarþjónustum sínum utan seilingar viðbóta frá þriðja aðila, en það er eini veggurinn. Bættu aðeins við geymslum sem þú ert tilbúinn að keyra, og lestu þær áður en þú virkjar þær.

Að bæta við viðbót afritar aðeins skrár. Hún sækir geymsluna, athugar að hún sé gild viðbót, neitar ef önnur viðbót gerir þegar tilkall til sama auðkennis og færir hana inn í `~/.config/omarchy/plugins/<id>/`. Hún keyrir aldrei neitt úr viðbótinni, keyrir aldrei uppsetningarkrók og biður aldrei um sudo. Án `--enable` spyr hún hvort þú viljir kveikja á henni núna, og þú getur sagt nei og farið að lesa kóðann fyrst.

Til að segja til um hvar græja á stiku fer skaltu gefa henni staðsetningu: `--section tray`, `--index 2` eða `--before`/`--after` aðra græju. Það kveikir á henni þar, án þess að spyrja.

### Uppfærsla

```
omarchy plugin update acme.weather
omarchy plugin update
```

Án auðkennis uppfærir hún hverja viðbót sem þú bættir við frá git. Hún sýnir þér mismuninn áður en hún beitir honum, neitar að uppfæra ef þú ert með staðbundnar breytingar sem hún getur ekki flýtt framhjá og bakkar til baka ef nýja útgáfan stenst ekki sannprófun.

### Fjarlæging

```
omarchy plugin remove acme.weather
```

Fjarlæging gerir viðbótina óvirka fyrst, eyðir henni síðan ef hún kom frá git (geymslan er enn á netinu) eða aftengir hana ef hún er tákntengill. Handgerð viðbótarmappa án git-geymslu er færð í öryggisafrit með tímastimpli inni í viðbótamöppunni í stað þess að henni sé eytt alveg.

## Að klóna innbyggða viðbót til að breyta henni

Þetta er uppáhaldshlutinn minn. Ef þú vilt breyta því hvernig innbyggð græja hegðar sér skaltu ekki breyta skránum undir `$OMARCHY_PATH`. Þær tilheyra pakkanum og næsta uppfærsla mun skrifa yfir þær. Klónaðu hana í staðinn:

```
omarchy plugin clone omarchy.clock
```

Það afritar alla viðbótina inn í `~/.config/omarchy/plugins/dhh.clock` (notandanafnið þitt, ekki mitt), endurnefnir hana í "My Clock", virkjar hana og skiptir skelinni yfir úr innbyggðu viðbótinni yfir í afritið þitt, um leið og hún heldur stöðu og stillingum græju sem þegar er á stikunni. Bættu við `--edit` til að opna nýju möppuna í `$EDITOR` þínum strax, sem er það sem _Setup > Plugins > Clone_ í valmyndinni gerir fyrir þig.

Forskeytið með notandanafninu heldur auðkenni klónsins þíns þínu, svo það að deila honum rekst ekki á við neinn annan. Öllu sem vísaði í `omarchy.clock` er beint til klónsins þíns, svo ekkert annað þarf að uppfæra. Og ef þú klúðrar þessu setur `omarchy plugin remove dhh.clock` innbyggðu viðbótina aftur á sinn stað.

Að vista skrá hvar sem er undir `~/.config/omarchy/plugins/` endurhleður viðbótinni sjálfkrafa, svo þú getur látið ritilinn vera opinn og horft á breytingarnar þínar lenda.

## Að skrifa þína eigin

Viðbót er mappa með `manifest.json` og einhverju QML, tungumálinu sem Quickshell-viðmót eru skrifuð á. Skráin lýsir yfir `schemaVersion: 1`, `id`, `name`, `version`, einni eða fleiri `kinds` og `entryPoints` hlut sem bendir á QML-skrána fyrir hverja tegund:

| Tegund | Hvað það er |
|------|------------|
| `bar-widget` | Íhlutur sem virka stikan getur sleppt í hluta |
| `panel` | Varanlegt eða framkallað fljótandi spjald |
| `overlay` | Yfirlag á öllum skjánum |
| `menu` | Framkallað valmyndaryfirborð |
| `service` | Höfuðlaus einvera án notendaviðmóts |
| `bar` | Full stika sem kemur í stað innbyggðu stikunnar |

Viðbót getur lýst yfir nokkrum tegundum í einu: fjölmiðlaviðbótin er bæði `service` og `bar-widget`. Græjur á stiku fá auka `barWidget` blokk með birtingarnafni, flokki, valkvæðum `defaultSection` og `allowMultiple`, sem segir til um hvort það eigi sens að hafa fleiri en eina á stikunni. Flestar græjur stilla það á `false`; bil og vísar stilla það á `true`.

Áður en þú birtir nokkuð skaltu kanna það:

```
omarchy plugin validate ./my-plugin
```

Það keyrir sömu athuganir og skelin gerir við hleðslutíma: útgáfu skemans, nauðsynlega reiti, auðkenni sem er ekki frátekið, inngangspunkta sem eru öruggar afstæðar slóðir og eru í raun til, inngangspunkt fyrir hverja tegund sem þú gerðir tilkall til og enga tákntengla neins staðar inni í möppunni.

Fyrir þróun viðbóta, sjá [tilvísun fyrir skelina](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [vörulista yfir viðbætur frá fyrsta aðila](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hvað viðbætur frá þriðja aðila geta og geta ekki gert

- Viðbót frá þriðja aðila fær viðmót sem er afmarkað við hennar eigin þjónustu og lífsferil, án beins aðgangs að auðkenningarþjónustum. Sjónrænar viðbætur deila samt QML-senu skeljarinnar, og allur viðbótakóði keyrir með aðgang að öllu sem notandareikningurinn þinn nær til.
- Klón af innbyggðri viðbót heldur aðeins stillingum og köllum í notendaviðmót sem upprunalega viðbótin þurfti.
- Skiptistika getur sýnt uppsettar græjur, en græja frá þriðja aðila sem reiðir sig á sína eigin bakgrunnsþjónustu gæti haft skerta virkni þar, vegna þess að stikunni er ekki leyft að biðja um virka þjónustu annarrar viðbótar. Skiptu aftur yfir í innbyggðu `omarchy.bar` ef slík græja þarf fylgiþjónustuna sína.

### Hvernig virk staða er geymd

Virk staða býr í `~/.config/omarchy/shell.json`. Viðbót frá þriðja aðila er virk nákvæmlega þegar auðkenni hennar birtist einhvers staðar í þeirri skrá: sem færsla í uppsetningu stiku, sem færsla í `plugins[]` eða sem `bar.id`. Innbyggðar viðbætur sem eru ekki græjur á stiku eru öfugt: þær eru virkar sjálfgefið og slökkva aðeins á sér með því að vera taldar upp í `disabledPlugins[]`.

## Að deila þinni með heiminum

Þegar þú hefur búið til eitthvað sem þér líkar skaltu setja það í opinbera git-geymslu. Það er allt dreifingarkerfið: hver sem er getur þá keyrt `omarchy plugin add` á móti vefslóðinni þinni og haft hana í gangi á nokkrum sekúndum.

Til að hjálpa fólki að finna hana í raun skaltu skrá hana á [plugins.omarchy.org](https://plugins.omarchy.org). Það er líka fyrsti staðurinn til að leita þegar þú ert að velta fyrir þér hvort einhver hafi þegar byggt græjuna sem þú ert að fara að skrifa. Skoðaðu það áður en þú byrjar!
