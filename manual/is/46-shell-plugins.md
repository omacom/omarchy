# Skeljaviðbætur

Nánast allt sem þú sérð á Omarchy-skjáborðinu er viðbót: efsta stikan og hver íhlutur á henni, spjöldin sem falla niður úr henni, yfirlagnirnar í fullum skjá eins og emojí-valið og klippiborðsstjórinn, Omarchy-valmyndin sjálf, læsingarskjárinn og bakgrunnsþjónusturnar sem fylgjast með rafhlöðunni þinni og hita skjáinn upp á nóttunni. Þær keyra allar inni í einu langlífu forriti sem heitir `omarchy-shell`, byggt á Quickshell.

Það skiptir þig máli vegna þess að það þýðir að þú getur slökkt á hlutum af skjáborðinu, skipt þeim út, bætt við þeim sem aðrir hafa gert eða skrifað þína eigin, án þess að snerta eina einustu línu í frumkóða Omarchy.

Það eru tvær tegundir:

- **Innbyggðar viðbætur** fylgja Omarchy og búa í `$OMARCHY_PATH/shell/plugins/`. Auðkenni þeirra byrja öll á `omarchy.`, eins og `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Það forskeyti er frátekið, svo viðbót frá neinum öðrum getur ekki gert tilkall til þess.
- **Viðbætur frá þriðja aðila** eru allt sem þú bætir við sjálfur, eigin tilraunir eða eitthvað sem þú fannst á netinu. Þær búa í `~/.config/omarchy/plugins/` og fá takmarkaðra sýn á skelina en þær innbyggðu.

## Að sjá hvað þú ert með

```
omarchy plugin list
```

Það prentar út hverja viðbót með auðkenni hennar, hvort hún er virk, hvort hún er innbyggð eða frá þriðja aðila, tegundum hennar og birtingarnafni hennar. Bættu við `--json` ef þú ætlar að mata eitthvað annað með þessu.

## Að kveikja og slökkva á þeim

Notaðu _Setup > Plugins_ í Omarchy-valmyndinni (`Super + Space`), sem býður upp á Enable, Disable, Add, Clone og Remove, hvert með veljara sem býður aðeins upp á þær viðbætur sem eiga við fyrir þá aðgerð. Eða úr útstöðinni:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Stikan sjálf er viðbót sem hefur ekkert ástand þar sem slökkt er á henni. Það er alltaf nákvæmlega ein stika, svo þú skiptir henni út með því að virkja aðra. Hvar íhlutir sitja á stikunni er fjallað um í [efstu stikunni](09-the-top-bar.md).

## Að bæta við viðbót sem einhver annar gerði

Byrjaðu á [plugins.omarchy.org](https://plugins.omarchy.org), markaðstorginu fyrir Omarchy-skeljarviðbætur. Viðbót frá þriðja aðila er bara git-geymsla með `manifest.json` í rót sinni, svo þú bætir einni við með slóð hennar, frá _Setup > Plugins > Add Plugin_ eða útstöðinni:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Áður en hún gerir nokkuð sýnir hún þér slóðina og biður þig að staðfesta. Taktu það alvarlega: viðbót er ósandkassaður kóði sem keyrir inni í skjáborðinu þínu, með aðgang að öllu sem notandareikningurinn þinn nær til. Omarchy heldur auðkenningarþjónustum sínum utan seilingar viðbótar frá þriðja aðila, en það er eini veggurinn. Bættu aðeins við geymslum sem þú ert tilbúinn að keyra og lestu þær áður en þú virkjar þær.

Að bæta við viðbót afritar aðeins skrár. Hún sækir geymsluna, athugar að hún sé gild viðbót, neitar ef önnur viðbót gerir þegar tilkall til sama auðkennis og færir hana inn í `~/.config/omarchy/plugins/<id>/`. Hún keyrir aldrei neitt úr viðbótinni, keyrir aldrei uppsetningarkrók og biður aldrei um sudo. Án `--enable` spyr hún hvort þú viljir hafa hana virka núna og þú getur sagt nei og farið að lesa kóðann fyrst.

Til að segja til um hvar íhlutur á stiku fer gefur þú henni staðsetningu: `--section tray`, `--index 2` eða `--before`/`--after` annan íhlut. Það kveikir á henni þar á staðnum, án þess að spyrja.

### Uppfærsla

```
omarchy plugin update acme.weather
omarchy plugin update
```

Án auðkennis uppfærir hún hverja viðbót sem þú bættir við frá git. Hún sýnir þér breytingarnar áður en hún beitir þeim, neitar að uppfæra ef þú ert með staðbundnar breytingar sem hún getur ekki flýtt fram hjá og bakkar til baka ef nýja útgáfan stenst ekki sannprófun.

### Fjarlæging

```
omarchy plugin remove acme.weather
```

Fjarlæging gerir viðbótina fyrst óvirka, eyðir henni síðan ef hún kom frá git (geymslan er enn á netinu) eða aftengir hana ef hún er tákntengill. Handgerð viðbótarmappa án git-geymslu er færð í tímastimplað öryggisafrit inni í viðbótamöppunni í stað þess að henni sé eytt alveg.

## Að klóna innbyggða viðbót til að breyta henni

Þetta er uppáhaldshlutinn minn. Ef þú vilt breyta því hvernig innbyggður íhlutur hegðar sér skaltu ekki breyta skránum undir `$OMARCHY_PATH`. Þær tilheyra pakkanum og næsta uppfærsla mun skrifa yfir þær. Klónaðu hana þess í stað:

```
omarchy plugin clone omarchy.clock
```

Það afritar alla viðbótina inn í `~/.config/omarchy/plugins/dhh.clock` (notendanafnið þitt, ekki mitt), endurnefnir hana í "My Clock", virkjar hana og skiptir skelinni yfir frá þeirri innbyggðu yfir í eintakið þitt, um leið og staðsetning og stillingar núverandi íhlutar á stiku haldast. Bættu við `--edit` til að opna nýju möppuna í `$EDITOR` hjá þér strax, sem er það sem _Setup > Plugins > Clone Plugin_ í valmyndinni gerir fyrir þig.

Forskeyti notendanafnsins heldur auðkenni klónsins þíns þínu, svo að deila því rekst ekki á hjá neinum öðrum. Öllu sem vísaði til `omarchy.clock` er beint til klónsins þíns, svo ekkert annað þarf að uppfæra. Og ef þú klúðrar þessu setur `omarchy plugin remove dhh.clock` þá innbyggðu aftur á sinn stað.

Þegar skrá er vistuð einhvers staðar undir `~/.config/omarchy/plugins/` endurhleðst viðbótin sjálfkrafa, svo þú getur haft ritilinn opinn og horft á breytingarnar þínar lenda.

## Að skrifa þína eigin

Viðbót er mappa með `manifest.json` og einhverju QML, tungumálinu sem Quickshell-viðmót eru skrifuð á. Skráin lýsir yfir `schemaVersion: 1`, `id`, `name`, `version`, einni eða fleiri `kinds` og `entryPoints`-hlut sem bendir á QML-skrána fyrir hverja tegund:

| Tegund | Hvað hún er |
|------|------------|
| `bar-widget` | Íhlutur sem virka stikan getur sett í hluta |
| `panel` | Varanlegur eða framkallaður fljótandi gluggi |
| `overlay` | Yfirlögn í fullum skjá |
| `menu` | Framkallaður valmyndarflötur |
| `service` | Eining án viðmóts sem er til í einu eintaki |
| `bar` | Full stika sem kemur í stað þeirrar innbyggðu |

Viðbót getur lýst yfir nokkrum tegundum í einu: margmiðlunarviðbótin er bæði `service` og `bar-widget`. Íhlutir á stiku fá auka `barWidget`-blokk með birtingarnafni, flokki, valkvæðum `defaultSection` og `allowMultiple`, sem segir til um hvort það eigi sens að hafa fleiri en einn á stikunni. Flestir íhlutir setja það á `false`; bil og vísar setja það á `true`.

Áður en þú gefur eitthvað út skaltu athuga það:

```
omarchy plugin validate ./my-plugin
```

Það keyrir sömu athuganir og skelin gerir við hleðslu: útgáfu skemans, nauðsynlegu reitina, auðkenni sem er ekki frátekið, inngangspunkta sem eru öruggar afstæðar slóðir og eru í raun til, inngangspunkt fyrir hverja tegund sem þú gerðir tilkall til og enga tákntengla neins staðar inni í möppunni.

Fyrir þróun viðbóta, sjá [tilvísun fyrir skelina](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [yfirlit yfir viðbætur frá fyrsta aðila](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hvað viðbætur frá þriðja aðila geta og geta ekki gert

- Viðbót frá þriðja aðila fær viðmót sem er afmarkað við eigin þjónustu og lífskeið, án beins aðgangs að auðkenningarþjónustum. Sjónrænar viðbætur deila samt QML-senu skeljarinnar og allur viðbótarkóði keyrir með aðgang að öllu sem notandareikningurinn þinn nær til.
- Klón af innbyggðri viðbót heldur aðeins þeim stillinga- og viðmótskallum sem uppruni hennar þurfti.
- Stika sem kemur í stað annarrar getur sýnt uppsetta íhluti, en íhlutur frá þriðja aðila sem reiðir sig á eigin bakgrunnsþjónustu gæti haft skerta virkni þar, vegna þess að stikunni er ekki leyft að biðja um virka þjónustu annarrar viðbótar. Skiptu aftur yfir í innbyggðu `omarchy.bar` ef slíkur íhlutur þarf fylgiþjónustuna sína.

### Hvernig virk staða er geymd

Virk staða býr í `~/.config/omarchy/shell.json`. Viðbót frá þriðja aðila er virk nákvæmlega þegar auðkenni hennar birtist einhvers staðar í þeirri skrá: sem færsla í útliti stiku, sem færsla í `plugins[]` eða sem `bar.id`. Innbyggðar viðbætur sem eru ekki íhlutir á stiku eru öfugt: þær eru virkar sjálfgefið og slökkva aðeins á sér með því að vera taldar upp í `disabledPlugins[]`.

## Að deila þinni með heiminum

Þegar þú hefur gert eitthvað sem þér líkar skaltu setja það í opinbera git-geymslu. Það er allt dreifingarkerfið: hver sem er getur þá keyrt `omarchy plugin add` á slóðina þína og haft hana í gangi á nokkrum sekúndum.

Til að hjálpa fólki að finna hana í raun skaltu skrá hana á [plugins.omarchy.org](https://plugins.omarchy.org). Það er líka fyrsti staðurinn til að líta á þegar þú ert að velta fyrir þér hvort einhver hafi þegar smíðað íhlutinn sem þú ert að fara að skrifa. Skoðaðu það áður en þú byrjar!
