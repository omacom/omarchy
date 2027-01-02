# Skeljarviðbætur

Nánast allt sem þú sérð á Omarchy-skjáborðinu er viðbót: efsta stikan og hver græja á henni, spjöldin sem falla niður úr henni, yfirlögin á öllum skjánum eins og emoji-valið og klippiborðsstjórinn, Omarchy-valmyndin sjálf, læsingarskjárinn og bakgrunnsþjónusturnar sem fylgjast með rafhlöðunni þinni og ylja skjáinn þinn á kvöldin. Þau keyra öll inni í einu langlífu forriti sem heitir `omarchy-shell` og er byggt á Quickshell.

Það skiptir þig máli vegna þess að það þýðir að þú getur slökkt á hlutum af skjáborðinu, skipt þeim út, bætt við hlutum sem aðrir hafa búið til eða skrifað þína eigin, án þess að snerta eina einustu línu í frumkóða Omarchy.

Það eru tvær tegundir:

- **Innbyggðar viðbætur** fylgja Omarchy og búa í `$OMARCHY_PATH/shell/plugins/`. Auðkenni þeirra byrja öll á `omarchy.`, eins og `omarchy.clock`, `omarchy.network` og `omarchy.notifications`. Það forskeyti er frátekið, svo engin viðbót frá neinum öðrum getur gert tilkall til þess.
- **Viðbætur frá þriðja aðila** eru allt sem þú bætir við sjálfur, eigin tilraunir þínar eða eitthvað sem þú fannst á netinu. Þær búa í `~/.config/omarchy/plugins/` og fá takmarkaðra sýn á skelina en þær innbyggðu.

## Að sjá hvað þú ert með

```
omarchy plugin list
```

Það prentar hverja viðbót með auðkenni hennar, hvort hún er virk, hvort hún er innbyggð eða frá þriðja aðila, tegundum hennar og birtingarnafni. Bættu við `--json` ef þú ætlar að mata eitthvað annað með þessu.

## Að kveikja og slökkva á þeim

Notaðu _Setup > Plugins_ í Omarchy-valmyndinni (`Super + Space`), þar eru Enable, Disable, Add, Clone og Remove, hver með veljara sem býður aðeins upp á þær viðbætur sem eiga erindi í þeirri aðgerð. Eða úr útstöðinni:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Stikan sjálf er viðbót án óvirks ástands. Það er alltaf nákvæmlega ein stika, svo þú skiptir henni út með því að virkja aðra. Fjallað er um hvar græjur sitja á stikunni í [efstu stikunni](09-the-top-bar.md).

Heimildarbeiðnir Omarchy fyrir skjáborðið (Polkit) þurfa læsingarskjáinn til að staðfesta að þú hafir aflæst. Ef þú gerir `omarchy.lock` óvirka án virkrar staðgönguviðbótar hafnar skjáborðið beiðnum án þess að sýna kvaðningu, jafnvel á meðan þú ert að nota skjáborðið. Keyrðu `omarchy plugin enable omarchy.lock` og reyndu aðgerðina aftur. Þetta breytir því ekki hvernig `sudo` virkar í útstöð.

## Að bæta við viðbót sem einhver annar bjó til

Byrjaðu á [plugins.omarchy.org](https://plugins.omarchy.org), markaðstorginu fyrir Omarchy-skeljarviðbætur. Viðbót frá þriðja aðila er bara git-geymsla með `manifest.json` í rótinni, svo þú bætir einni við með slóð hennar, úr _Setup > Plugins > Add_ eða útstöðinni:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Áður en hún gerir nokkuð sýnir hún þér slóðina og biður þig um að staðfesta. Taktu því alvarlega: viðbót er kóði án sandkassa sem keyrir inni í skjáborðinu þínu, með öllu sem notandareikningurinn þinn nær til. Omarchy heldur auðkenningarþjónustum sínum utan seilingar viðbótar frá þriðja aðila, en það er eini veggurinn. Bættu aðeins við geymslum sem þú ert reiðubúinn að keyra og lestu þær áður en þú virkjar þær.

Að bæta við viðbót afritar aðeins skrár. Hún sækir geymsluna, athugar að hún sé gild viðbót, hafnar henni ef önnur viðbót gerir þegar tilkall til sama auðkennis og færir hana inn í `~/.config/omarchy/plugins/<id>/`. Hún keyrir aldrei neitt úr viðbótinni, keyrir aldrei uppsetningarkrók og biður aldrei um sudo. Án `--enable` spyr hún hvort þú viljir kveikja á henni núna og þú getur sagt nei og farið að lesa kóðann fyrst.

Til að segja til um hvar stikugræja fer, gefðu henni staðsetningu: `--section tray`, `--index 2` eða `--before`/`--after` aðra græju. Það kveikir á henni þar á staðnum, án þess að spyrja.

### Að uppfæra

```
omarchy plugin update acme.weather
omarchy plugin update
```

Án auðkennis uppfærir hún hverja viðbót sem þú bættir við frá git. Hún sýnir þér breytingamuninn áður en hún beitir honum og hafnar uppfærslum sem myndu skrifa yfir staðbundnar breytingar eða hunsaðar skrár. Hún sannreynir uppfærsluna ásamt öllum varðveittum staðbundnum breytingum áður en hún breytir uppsetta eintakinu. Ef sannreyning mistekst verða uppsetta útgáfan og staðbundnu breytingarnar eins og þær voru.

### Að fjarlægja

```
omarchy plugin remove acme.weather
```

Þegar viðbót er fjarlægð er hún fyrst gerð óvirk, síðan er henni eytt ef hún kom frá git (geymslan er enn á netinu), eða hún aftengd ef hún er tákntenging. Handgerð viðbótarmappa án git-geymslu er færð í tímastimplað öryggisafrit inni í viðbótamöppunni í stað þess að henni sé eytt alveg.

## Að klóna innbyggða viðbót til að breyta henni

Þetta er uppáhaldshlutinn minn. Ef þú vilt breyta því hvernig innbyggð græja hegðar sér skaltu ekki breyta skránum undir `$OMARCHY_PATH`. Þær tilheyra pakkanum og næsta uppfærsla mun skrifa yfir þær. Klónaðu hana í staðinn:

```
omarchy plugin clone omarchy.clock
```

Það afritar alla viðbótina inn í `~/.config/omarchy/plugins/dhh.clock` (notandanafnið þitt, ekki mitt), endurnefnir hana í "My Clock", virkjar hana og skiptir skelinni yfir frá innbyggðu viðbótinni yfir í eintakið þitt, um leið og staðsetning og stillingar stikugræju sem þegar er til haldast. Bættu við `--edit` til að opna nýju möppuna í `$EDITOR` þínum strax, sem er það sem _Setup > Plugins > Clone_ í valmyndinni gerir fyrir þig.

Forskeyti notandanafnsins heldur auðkenni klónsins þíns þínu, svo það að deila honum rekst ekki á neinn annars. Öllu sem vísaði til `omarchy.clock` er beint til klónsins þíns, svo ekkert annað þarf að uppfæra. Og ef þú klúðrar þessu setur `omarchy plugin remove dhh.clock` innbyggðu viðbótina aftur.

Að vista skrá hvar sem er undir `~/.config/omarchy/plugins/` endurhleður viðbótinni sjálfkrafa, svo þú getur látið ritilinn vera opinn og horft á breytingar þínar taka gildi.

## Að skrifa þína eigin

Viðbót er mappa með `manifest.json` og einhverju QML, tungumálinu sem Quickshell-viðmót eru skrifuð á. Í lýsingarskránni eru skráð `schemaVersion: 1`, `id`, `name`, `version`, ein eða fleiri `kinds` og `entryPoints`-hlutur sem bendir á QML-skrána fyrir hverja tegund:

| Tegund | Hvað hún er |
|------|------------|
| `bar-widget` | Íhlutur sem virka stikan getur sett í hluta |
| `panel` | Þrálátur eða framkallaður fljótandi gluggi |
| `overlay` | Yfirlag á öllum skjánum |
| `menu` | Framkallað valmyndaryfirborð |
| `service` | Höfuðlaus einhlutur án notendaviðmóts |
| `bar` | Öll stika sem kemur í stað innbyggðu stikunnar |

Viðbót getur lýst yfir nokkrum tegundum í einu: fjölmiðlaviðbótin er bæði `service` og `bar-widget`. Stikugræjur fá auka `barWidget`-blokk með birtingarnafni, flokki, valkvæðum `defaultSection` og `allowMultiple`, sem segir til um hvort það eigi við að hafa fleiri en eina á stikunni. Flestar græjur stilla það á `false`; bilhaldarar og vísar stilla það á `true`.

Áður en þú birtir nokkuð skaltu athuga það:

```
omarchy plugin validate ./my-plugin
```

Það keyrir sömu athuganir og skelin gerir við hleðslu: útgáfu skemans, nauðsynlegu reitina, auðkenni sem er ekki frátekið, inngangspunkta sem eru öruggar afstæðar slóðir og eru raunverulega til, inngangspunkt fyrir hverja tegund sem þú gerðir tilkall til og engar tákntengingar hvar sem er inni í möppunni.

Fyrir þróun viðbóta, sjá [tilvísunina fyrir skelina](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [vörulistann fyrir viðbætur frá fyrsta aðila](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Hvað viðbætur frá þriðja aðila geta og geta ekki gert

- Viðbót frá þriðja aðila fær viðmót sem er afmarkað við eigin þjónustu og lífskeið, án beins aðgangs að auðkenningarþjónustum. Sjónrænar viðbætur deila enn QML-senu skeljarinnar og allur viðbótakóði keyrir með öllu sem notandareikningurinn þinn nær til.
- Klónn af innbyggðri viðbót heldur aðeins þeim stillinga- og notendaviðmótskallum sem upprunalega viðbótin þurfti.
- Skiptistika getur sýnt uppsettar græjur, en græja frá þriðja aðila sem reiðir sig á eigin bakgrunnsþjónustu kann að hafa skerta virkni þar, því stikunni er ekki leyft að biðja um virka þjónustu annarrar viðbótar. Skiptu aftur yfir í innbyggðu `omarchy.bar` ef slík græja þarf fylgiþjónustu sína.

### Hvernig virkt ástand er geymt

Virkt ástand býr í `~/.config/omarchy/shell.json`. Viðbót frá þriðja aðila er virk nákvæmlega þegar auðkenni hennar kemur fyrir einhvers staðar í þeirri skrá: sem færsla í útliti stiku, sem færsla í `plugins[]` eða sem `bar.id`. Innbyggðar viðbætur sem eru ekki stikugræjur eru öfugt: þær eru sjálfgefið virkar og slökkva aðeins með því að vera skráðar í `disabledPlugins[]`.

## Að deila þinni með heiminum

Þegar þú hefur búið til eitthvað sem þér líkar skaltu setja það í opinbera git-geymslu. Það er allt dreifikerfið: hver sem er getur þá keyrt `omarchy plugin add` á slóðina þína og haft hana í gangi á nokkrum sekúndum.

Til að hjálpa fólki að finna hana í alvörunni skaltu skrá hana á [plugins.omarchy.org](https://plugins.omarchy.org). Það er líka fyrsti staðurinn til að líta á þegar þú ert að velta fyrir þér hvort einhver hafi þegar búið til græjuna sem þú ert að fara að skrifa. Skoðaðu það áður en þú byrjar!
