# Viðbætur fyrir skelina

Skrifborðið í Omarchy keyrir sem eitt langlíft Quickshell-ferli sem heitir `omarchy-shell`, og næstum allt sem þú sérð á skjánum er viðbót inni í því. Stikan er viðbót. Svo eru líka spjöldin sem falla niður úr henni, yfirlögin í fullum skjá eins og emoji-valið og klippiborðsstjórinn, Omarchy-valmyndin sjálf, læsiskjárinn, polkit-glugginn og bakgrunnsþjónusturnar sem fylgjast með rafhlöðunni þinni og hita skjáinn þinn upp á nóttunni.

Það er ekki bara útfærsluatriði. Það þýðir að þú getur slökkt á hlutum skrifborðsins, skipt þeim út eða skrifað þína eigin án þess að snerta eina einustu línu af frumkóða Omarchy.

Innbyggðu viðbæturnar fylgja Omarchy og búa í `$OMARCHY_PATH/shell/plugins/`. Allt sem þú bætir við sjálfur — eigin tilraunir, eða eitthvað sem þú fannst á GitHub — býr í `~/.config/omarchy/plugins/`. Bæði uppgötvast á sama hátt við ræsingu, en innbyggðar viðbætur fá traust skeljarviðmót á meðan viðbætur frá þriðja aðila fá takmarkað viðmót sem er bundið við þeirra eigin þjónustu og lífskeið. Klónar af innbyggðum viðbótum halda aðeins stillingunum og viðmótsköllunum sem eru sértæk fyrir frumkóðann og þarf fyrir upprunalegu hegðunina.

## Að sjá hvað þú ert með

```
omarchy plugin list
```

Það prentar hverja uppgötvaða viðbót með auðkenni hennar, hvort hún sé virk, hvort hún sé innbyggð eða frá þriðja aðila, tegundum hennar og birtingarnafni hennar. Bættu við `--json` ef þú ert að mata eitthvað annað á því.

Auðkenni viðbóta eru í nafnarýmum. Innbyggðu viðbæturnar byrja allar á `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — og það nafnarými er frátekið, svo viðbót frá þriðja aðila getur aldrei gert tilkall til þess.

## Að kveikja og slökkva á þeim

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Eða notaðu valmyndina: _Uppsetning > Viðbætur_ hefur Virkja, Óvirkja, Bæta við, Klóna og Fjarlægja, hvert með veljara sem býður aðeins upp á þær viðbætur sem eiga við fyrir þá aðgerð.

Virkt ástand er geymt í `~/.config/omarchy/shell.json`, og reglan er aðeins ólík fyrir tegundirnar tvær af viðbótum. Viðbót frá þriðja aðila er virk nákvæmlega þegar auðkenni hennar birtist einhvers staðar í þeirri skrá — sem færsla í útliti stiku, sem færsla í `plugins[]`, eða sem `bar.id`. Innbyggðar viðbætur sem eru ekki græjur á stiku virka öfugt: þær eru virkar sjálfgefið og slökkva aðeins með því að vera taldar upp í `disabledPlugins[]`.

Heil stikuviðbót hefur alls ekkert óvirkt ástand. Það er alltaf nákvæmlega ein stika, svo þú skiptir henni út með því að virkja aðra. Staðsetning stikugræja er fjallað um í [efri stikunni](05-the-top-bar.md).

## Að bæta við viðbót frá git

Viðbót frá þriðja aðila er bara git-geymsla með `manifest.json` í rótinni.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Áður en það gerir nokkuð segir það þér berum orðum að viðbætur keyri sem handahófskenndur kóði án sandkassa inni í langlífa skeljarferlinu þínu, sýnir þér slóðina og biður þig um að staðfesta. Taktu það alvarlega. Viðmót viðbóta frá þriðja aðila afhjúpar ekki beint auðkenningarþjónustur, og varastika fær aðeins takmarkaða getu fyrir stillt viðmót án auðkenningar. Sjónrænar viðbætur deila enn QML-atriðinu í skelinni og geta gengið í gegnum venjulega foreldrahluti, á meðan allur viðbótarkóði keyrir með öllu sem notandareikningurinn þinn getur náð til. Auðkenningarástand er varið sérstaklega með því að halda þessum þjónustum fyrir utan graf hýsilhluta sem hægt er að ná til. Bættu aðeins við geymslum sem þú ert tilbúinn til að keyra, og lestu þær áður en þú virkjar þær.

Varastika getur birt uppsettar græjur, en þjónustutengdar græjur frá þriðja aðila geta haft skerta virkni þar vegna þess að stikunni er ekki leyft að biðja um lifandi þjónustuhlut annarrar viðbótar. Skiptu aftur yfir í innbyggðu `omarchy.bar` ef slík græja þarf fylgiþjónustu sína.

Síðan klónar það geymsluna í undirbúningsmöppu, sannprófar lýsingarskrána, neitar uppsetningunni ef önnur viðbót hefur þegar gert tilkall til þess auðkennis, og færir hana í `~/.config/omarchy/plugins/<id>/`. Án `--enable` spyr það hvort þú viljir hafa hana virka núna, og þú getur sagt nei og farið að lesa kóðann fyrst. Til að segja til um hvar stikugræja á að fara skaltu gefa henni staðsetningu — `--section tray`, `--index 2`, eða `--before`/`--after` aðra græju — sem kveikir á henni þar á staðnum, án nokkurra spurninga. Það keyrir aldrei neitt úr viðbótinni, keyrir aldrei uppsetningarhnút og biður aldrei um sudo — það klónar skrár, athugar lýsingarskrána og flettir bita yfir IPC.

Uppfærsla er fast-forward pull af sömu úttektinni:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Án auðkennis uppfærir það hverja git-stýrða viðbót sem þú átt. Það sýnir þér mismuninn áður en það beitir honum, neitar að uppfæra ef þú ert með staðbundnar breytingar sem það getur ekki farið framhjá með fast-forward, og rúllar til baka ef nýja útgáfan stenst ekki sannprófun.

```
omarchy plugin remove acme.weather
```

Fjarlæging óvirkjar viðbótina fyrst, eyðir henni síðan ef hún er git-úttekt (geymslan er enn til uppi) eða aftengir hana ef hún er tákntengill. Handgerð viðbótarmappa án git-geymslu er færð í tímastimplað öryggisafrit inni í viðbótamöppunni í stað þess að henni sé eytt alveg.

## Að klóna innbyggða viðbót til að breyta henni

Þetta er uppáhaldshlutinn minn. Ef þú vilt breyta því hvernig innbyggð græja hegðar sér, skaltu ekki breyta skránum undir `$OMARCHY_PATH` — þær tilheyra pakkanum og næsta uppfærsla mun skrifa yfir þær. Klónaðu hana í staðinn:

```
omarchy plugin clone omarchy.clock
```

Það afritar alla viðbótina í `~/.config/omarchy/plugins/dhh.clock` (notendanafnið þitt, ekki mitt), endurnefnir hana í „My Clock“, virkjar hana og skiptir skelinni yfir úr innbyggðu viðbótinni í eintakið þitt — og heldur stöðu og stillingum núverandi stikugræju. Bættu við `--edit` til að opna nýju möppuna í `$EDITOR` þínum strax, sem er það sem _Uppsetning > Viðbætur > Klóna viðbót_ í valmyndinni gerir fyrir þig.

Forskeyti notendanafnsins heldur auðkenni klónsins þíns þínu, svo það að deila honum rekst ekki á neinn annan. Köllum sem beint er að upprunalega innbyggða auðkenninu er beint áfram til klónsins þíns, svo ekkert sem vísaði til `omarchy.clock` þarf að uppfæra. Og ef þú klúðrar þessu setur `omarchy plugin remove dhh.clock` innbyggðu viðbótina aftur á sinn stað.

Að vista skrá einhvers staðar undir `~/.config/omarchy/plugins/` endurhleður viðbótarkóðann sjálfkrafa, svo þú getur látið ritilinn vera opinn og horft á breytingarnar þínar lenda.

## Að skrifa þína eigin

Viðbót er mappa með `manifest.json` og einhverju QML. Lýsingarskráin tilgreinir `schemaVersion: 1`, `id`, `name`, `version`, eina eða fleiri `kinds`, og `entryPoints` hlut sem bendir á QML-skrána fyrir hverja tegund:

| Tegund | Hvað það er |
|------|------------|
| `bar-widget` | Íhlutur sem virka stikan getur sett í hluta |
| `panel` | Varanlegur eða framkallaður fljótandi gluggi |
| `overlay` | Yfirlag í fullum skjá |
| `menu` | Framkallað valmyndaryfirborð |
| `service` | Bakgrunnseintak án viðmóts |
| `bar` | Heil stika sem kemur í stað þeirrar innbyggðu |

Viðbót getur tilgreint nokkrar tegundir í einu — margmiðlunarviðbótin er bæði `service` og `bar-widget`. Stikugræjur fá auka `barWidget` blokk með birtingarnafni, flokki, valkvæðu `defaultSection`, og `allowMultiple`, sem segir til um hvort það eigi við að hafa fleiri en eina á stikunni. Flestar græjur stilla það á `false`; bil og vísar stilla það á `true`.

Áður en þú birtir nokkuð skaltu athuga það:

```
omarchy plugin validate ./my-plugin
```

Það keyrir sömu athuganir og skelin gerir á hleðslutíma: útgáfu skemans, nauðsynlegu reitina, auðkenni sem er ekki frátekið, inngangspunkta sem eru öruggar afstæðar slóðir og eru raunverulega til staðar, inngangspunkt fyrir hverja tegund sem þú gerðir tilkall til, og enga tákntengla neins staðar inni í möppunni.

Fyrir þróun viðbóta, sjá [tilvísunina fyrir skelina](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) og [skrána yfir innbyggðar viðbætur](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Að deila þinni með heiminum

Þegar þú hefur búið til eitthvað sem þér líkar skaltu setja það í opinbera git-geymslu. Það er allt dreifikerfið — hver sem er getur síðan keyrt `omarchy plugin add` á slóðina þína og haft það í gangi á nokkrum sekúndum.

Til að hjálpa fólki að finna það skaltu skrá það á [plugins.omarchy.org](https://plugins.omarchy.org). Það er markaðstorgið fyrir Omarchy-skeljarviðbætur, og það er fyrsti staðurinn til að leita á þegar þú ert að velta fyrir þér hvort einhver hafi þegar smíðað græjuna sem þú ert að fara að skrifa. Skoðaðu það áður en þú byrjar!
