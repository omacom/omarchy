# Skeljarviðbætur

Næstum allt sem þú sérð á Omarchy skjáborðinu er viðbót: efsta stikan og hver íhlutur á henni, spjöldin sem falla niður af henni, yfirlögin í fullum skjá eins og emoji-valið og klippiborðsstjórinn, Omarchy valmyndin sjálf, læsingarskjárinn og bakgrunnsþjónusturnar sem fylgjast með rafhlöðunni þinni og hita skjáinn þinn upp á kvöldin. Þau keyra öll inni í einu langlífu forriti sem heitir `omarchy-shell`, byggt á Quickshell.

Það skiptir þig máli því það þýðir að þú getur slökkt á hlutum af skjáborðinu, skipt þeim út, bætt við hlutum sem aðrir hafa búið til eða skrifað þína eigin, án þess að snerta eina línu af frumkóða Omarchy.

Það eru tvær tegundir:

- **Innbyggðar viðbætur** fylgja Omarchy og búa í `$OMARCHY_PATH/shell/plugins/`. Auðkenni þeirra byrja öll á `omarchy.`, eins og `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Það forskeyti er frátekið, svo engin viðbót neins annars getur gert tilkall til þess.
- **Viðbætur frá þriðja aðila** eru allt sem þú bætir við sjálfur, þínar eigin tilraunir eða eitthvað sem þú fannst á netinu. Þær búa í `~/.config/omarchy/plugins/` og fá takmarkaðri sýn á skelina en þær innbyggðu.

## Að sjá hvað þú ert með

```
omarchy plugin list
```

Það prentar hverja viðbót með auðkenni hennar, hvort hún sé virk, hvort hún sé innbyggð eða frá þriðja aðila, tegundir hennar og birtingarnafn hennar. Bættu við `--json` ef þú ert að fæða það í eitthvað annað.

## Að kveikja og slökkva á þeim

Notaðu _Setup > Plugins_ í Omarchy valmyndinni (`Super + Space`), sem hefur Enable, Disable, Add, Clone og Remove, hvert með veljara sem býður aðeins upp á þær viðbætur sem eiga skynsamlegt fyrir þá aðgerð. Eða frá skipanalínunni:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Stikan sjálf er viðbót án slökkviástands. Það er alltaf nákvæmlega ein stika, svo þú skiptir henni út með því að virkja aðra. Hvar íhlutir sitja á stikunni er fjallað um í [efstu stikunni](09-the-top-bar.md).

Heimildarbeiðnir Omarchy á skjáborðinu (Polkit) þurfa læsingarskjáinn til að staðfesta að skjáborðið sé ólæst. Ef þú slekkur á `omarchy.lock` án virks arftaka hafnar skjáborðið beiðnum án þess að sýna kvaðningu, jafnvel á meðan þú ert að nota skjáborðið. Keyrðu `omarchy plugin enable omarchy.lock` og reyndu aðgerðina aftur. Þetta breytir ekki hvernig `sudo` virkar í skipanalínu.

## Að bæta við viðbót sem einhver annar bjó til

Byrjaðu á [plugins.omarchy.org](https://plugins.omarchy.org), markaðstorginu fyrir Omarchy skeljarviðbætur. Viðbót frá þriðja aðila er bara git geymsla með `manifest.json` í rótinni, svo þú bætir einni við með vefslóð hennar, frá _Setup > Plugins > Add_ eða skipanalínunni:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Áður en hún gerir nokkuð sýnir hún þér vefslóðina og biður þig um að staðfesta. Taktu því alvarlega: viðbót er kóði án sandkassa sem keyrir inni í skjáborðinu þínu, með allt sem notandareikningurinn þinn nær til. Omarchy heldur auðkenningarþjónustum sínum utan seilingar viðbótar frá þriðja aðila, en það er eini veggurinn. Bættu aðeins við geymslum sem þú treystir þér til að keyra, og lestu þær áður en þú virkjar þær.

Að bæta við viðbót afritar aðeins skrár. Hún sækir geymsluna, athugar að hún sé gild viðbót, hafnar henni ef önnur viðbót gerir þegar tilkall til sama auðkennis, og færir hana í `~/.config/omarchy/plugins/<id>/`. Hún keyrir aldrei neitt úr viðbótinni, keyrir aldrei uppsetningarkrók og biður aldrei um sudo. Án `--enable` spyr hún hvort þú viljir hafa hana virka núna, og þú getur sagt nei og farið að lesa kóðann fyrst.

Til að segja til um hvar stikuhlutur fer skaltu gefa henni staðsetningu: `--section tray`, `--index 2`, eða `--before`/`--after` annan íhlut. Það kveikir á henni þar, án þess að spyrja.

### Uppfærsla

```
omarchy plugin update acme.weather
omarchy plugin update
```

Án auðkennis uppfærir hún hverja viðbót sem þú bættir við frá git. Hún sýnir þér mismuninn áður en hún beitir honum, hafnar uppfærslu ef þú ert með staðbundnar breytingar sem koma í veg fyrir fast-forward, og bakkar til baka ef nýja útgáfan stenst ekki staðfestingu.

### Fjarlæging

```
omarchy plugin remove acme.weather
```

Fjarlæging slekkur fyrst á viðbótinni, eyðir henni síðan ef hún kom frá git (geymslan er enn á netinu), eða aftengir hana ef hún er tákntengill. Handgerð viðbótarmappa án git geymslu er færð í tímastimplað öryggisafrit inni í viðbótamöppunni í stað þess að henni sé eytt alfarið.

## Að klóna innbyggða viðbót til að breyta henni

Þetta er uppáhaldshlutinn minn. Ef þú vilt breyta því hvernig innbyggður íhlutur hegðar sér skaltu ekki breyta skránum undir `$OMARCHY_PATH`. Þær tilheyra pakkanum og næsta uppfærsla mun yfirskrifa þær. Klónaðu hana í staðinn:

```
omarchy plugin clone omarchy.clock
```

Það afritar alla viðbótina í `~/.config/omarchy/plugins/dhh.clock` (notendanafnið þitt, ekki mitt), endurnefnir hana í "My Clock", virkjar hana og skiptir skelinni yfir frá innbyggðu útgáfunni yfir í afritið þitt, og heldur stöðu og stillingum stikuhluts sem þegar er til. Bættu við `--edit` til að opna nýju möppuna í `$EDITOR` þínum strax, sem er það sem _Setup > Plugins > Clone_ í valmyndinni gerir fyrir þig.

Forskeyti notendanafnsins heldur auðkenni klónsins þíns þínu, svo að deila því rekst ekki á neinn annan. Öllu sem vísaði til `omarchy.clock` er beint til klónsins þíns, svo ekkert annað þarf að uppfæra. Og ef þú gerir klúður úr því setur `omarchy plugin remove dhh.clock` innbyggðu útgáfuna aftur á sinn stað.

Að vista skrá hvar sem er undir `~/.config/omarchy/plugins/` endurhleður viðbótinni sjálfkrafa, svo þú getur látið ritilinn vera opinn og horft á breytingarnar þínar lenda.

## Að skrifa þína eigin

Viðbót er mappa með `manifest.json` og einhverju QML, tungumálinu sem Quickshell viðmót eru skrifuð á. Kynningarskráin lýsir yfir `schemaVersion: 1`, `id`, `name`, `version`, einni eða fleiri `kinds`, og `entryPoints` hlut sem vísar á QML skrána fyrir hverja tegund:

| Tegund | Hvað hún er |
|------|------------|
| `bar-widget` | Íhlutur sem virka stikan getur sleppt í hluta |
| `panel` | Viðvarandi eða framkallaður fljótandi gluggi |
| `overlay` | Yfirlag í fullum skjá |
| `menu` | Framkallað valmyndarborð |
| `service` | Höfuðlaus stakhlutur án notendaviðmóts |
| `bar` | Full stika sem kemur í stað innbyggðu stikunnar |

Viðbót getur lýst yfir nokkrum tegundum í einu: fjölmiðlaviðbótin er bæði `service` og `bar-widget`. Stikuhlutir fá auka `barWidget` blokk með birtingarnafni, flokki, valkvæðum `defaultSection` og `allowMultiple`, sem segir til um hvort það eigi skynsamlegt að hafa fleiri en einn á stikunni. Flestir íhlutir stilla það á `false`; bilhaldarar og vísar stilla það á `true`.

Áður en þú birtir nokkuð skaltu athuga það:

```
omarchy plugin validate ./my-plugin
```

Það keyrir sömu athuganir og skelin gerir við hleðslutíma: skemaútgáfuna, nauðsynleg svið, auðkenni sem er ekki frátekið, inngangspunkta sem eru öruggar hlutfallslegar slóðir og eru í raun til, inngangspunkt fyrir hverja tegund sem þú gerðir tilkall til, og enga tákntengla neins staðar inni í möppunni.

Fyrir þróun viðbóta, sjáðu [skeljartilvísunina](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [viðbótayfirlit frá fyrsta aðila](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hvað viðbætur frá þriðja aðila geta og geta ekki gert

- Viðbót frá þriðja aðila fær viðmót sem er afmarkað við hennar eigin þjónustu og lífsferil, án beins aðgangs að auðkenningarþjónustum. Sjónrænar viðbætur deila samt QML sviði skeljarinnar, og allur viðbótakóði keyrir með allt sem notandareikningurinn þinn nær til.
- Klón af innbyggðri viðbót heldur aðeins stillingum og UI köllum sem frumgerð hennar þurfti.
- Varastika getur sýnt uppsetta íhluti, en íhlutur frá þriðja aðila sem reiðir sig á eigin bakgrunnsþjónustu getur haft skerta virkni þar, því stikunni er ekki leyft að biðja um virka þjónustu annarrar viðbótar. Skiptu aftur yfir í innbyggðu `omarchy.bar` ef slíkur íhlutur þarf fylgiþjónustu sína.

### Hvernig virkt ástand er geymt

Virkt ástand býr í `~/.config/omarchy/shell.json`. Viðbót frá þriðja aðila er virk nákvæmlega þegar auðkenni hennar birtist einhvers staðar í þeirri skrá: sem færsla í útliti stiku, sem færsla í `plugins[]`, eða sem `bar.id`. Innbyggðar viðbætur sem eru ekki stikuhlutir virka öfugt: þær eru sjálfgefið virkar og slökkva aðeins með því að vera taldar upp í `disabledPlugins[]`.

## Að deila þinni með heiminum

Þegar þú hefur búið til eitthvað sem þér líkar skaltu setja það í opinbera git geymslu. Það er allt dreifingarkerfið: hver sem er getur þá keyrt `omarchy plugin add` á vefslóðina þína og haft hana í gangi á nokkrum sekúndum.

Til að hjálpa fólki að finna hana í raun skaltu skrá hana á [plugins.omarchy.org](https://plugins.omarchy.org). Það er líka fyrsti staðurinn til að líta á þegar þú ert að velta fyrir þér hvort einhver hafi þegar byggt íhlutinn sem þú ætlar að fara að skrifa. Skoðaðu það áður en þú byrjar!
