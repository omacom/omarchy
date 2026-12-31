# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litaskrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemu.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Þema_ í umboðsmannaspjaldinu, opnaðu Theme Studio úr ræsiforritavalmyndinni eða keyrðu `omarchy studio theme` og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin og aftur til að sjá aðeins bakgrunninn, breyttu hvaða lit eða bakgrunn sem er sjálfur og ýttu á _Nota þema_ þegar þér líkar það. Hakaðu við _Fullt þema_ til að fá eitt með öllu sem þema getur haldið: ljósu og dökku, gluggahornum, bilum og römmum, hreyfimyndum, gegnsæjum útstöðvum, valmyndum, bendilum og merkjum. _Í þessu þema_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af núverandi þemunum sem grunn (skoðaðu í `/usr/share/omarchy/themes`), lagfærðu það síðan að vild.
- **Með Aether.** Innifalda Aether-forritið leyfir þér að búa til nýtt þema með fallegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritaristinni með `Super + Alt + Space`.

### Hvað `colors.toml` þemastillar

Aðalskráin sem þú þarft að lagfæra er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu stikuna, valmyndina, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Útstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, tákn forritanna, innsláttaraðferðina og valgluggann fyrir skjádeiling
- Lýsingu lyklaborðsins
- Nokkur AI-tól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú býrð til þema með ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu og innskráningarskjárinn teikna Omarchy-merkið í `accent` lit þemans á `background` þess, með lykilorðsreitinn í `foreground` þess og `red` fyrir rangt lykilorð. Ekkert auka þarf að fylgja þeim, en þema getur það: `splash/unlock.png` kemur í stað merkisins og `splash/shutdown.png` í stað táknsins á slökkvunarskjánum. Litlar myndir allt að 320 sinnum 200 dílar eru meðhöndlaðar sem dílamyndlist og stækkaðar í heilum skrefum; stærri myndir birtast mjúklega í fullri upplausn (allt að 1920 sinnum 1200 fyrir upplæsingu og 960 sinnum 540 fyrir slökkvun). Til að láta eina hreyfast skaltu bæta næstu römmum hennar við hliðina á henni sem `unlock-2.png`, `unlock-3.png` og svo framvegis (eða `shutdown-2.png`), allt að 16 af sömu stærð: upplæsingarmyndin spilast á meðan drifið er upplæst og slökkvunarmyndin þar til slökkt er á vélinni. `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notuð. Á Apple Silicon Mac-tölvum heldur lykilorðsskjár drifsins sjálfgefnu útliti Omarchy, hvað sem þemað gerir.

### Ræsihljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` sem er um það bil tvær sekúndur við rót þemans þíns; allt fram yfir tvær og hálfa sekúndu er skorið af. Ræsihljóð eru slökkt þar til þú kveikir á þeim undir _Útlit > Hljóð > Ræsing_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Tákn, bendlar, skjávari og letur

Þema getur farið lengra en litir og komið með sín eigin af hverju. Þau birtast á meðan þemað þitt er virkt og það sem fólk hafði valið sjálft kemur til baka með næsta þema:

- `icons/` geymir tákn forrita, raðað eins og [táknasett](39-themes.md). Til að nota sett sem Omarchy hefur þegar skaltu nefna það í `theme.toml` í staðinn: `name = "Cutout"` undir `[icons]`.
- `cursors/` geymir músarbendla, raðað eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem spilast í lykkju eða `screensaver.frag` shadera sem skjákortið á að teikna.
- `fonts/` geymir letur fyrir stikuna, valmyndir og tilkynningar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir þema með `theme.toml`, sem geymir allt þemað og kemur í stað `colors.toml`. Útstöðin heldur letrinu sem fólk valdi, nema `theme.toml` hafi `font` undir `[terminal]`.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til plús endinguna `.tpl` og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` í gegnum `{{ color15 }}` og restinni af litaspjaldinu sem staðgenglum. Í hvert skipti sem þú skiptir um þemu er skráin endurgerð með litum þess þema.

Það er ítarlega útskýrð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Hún listar allar breytur sem þú getur notað, plús breytileikana `_strip` og `_rgb` fyrir forrit sem vilja liti sína án `#` eða sem RGB í tugakerfi. Sniðmát þín hafa forgang fram yfir þau sem Omarchy hefur sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Útlit > Þema > Setja inn_ í Omarchy-valmyndinni (`Super + Space`) með þeirri URL-slóð.

Nefndu geymsluna `omarchy-[themename]-theme` og þemað birtist rétt sem bara `[themename]` í valmyndinni fyrir þemu eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það eru reglur fyrir það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lækkaðir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp án vandræða.

Þú getur látið bæta þemanu þínu við [síðuna með aukapemum](https://omarchy.org/themes/) með því að senda pull request til [omarchy-site-geymslunnar](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á mismunandi hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið hvað sem þér dettur í hug. Þetta er vélin þín og skráin þín og Omarchy notar allt.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Það sem er fellt út úr uppsettu þema og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Sérhver `.lua` skrá | `hyprland.lua` þema er Lua sem compositorinn þinn keyrir við innskráningu |
| Útstöðvarstillingarnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Útstöðvarstilling nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Það nefnir VSCode-viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar og öll tákn, bendlar, skjávari og letur eru geymd. Aðeins því sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú dreifir þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn og þau virka fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur haldið öllu: litunum, hversu gegnsæjar útstöðvar eru, uppsetningu glugganna, bilum, hornum, skuggum, hreyfimyndum, titilstikum og myndarömmum, stikunni, valmyndinni og spjöldunum, músarbendlunum og merkinu í About. Það getur líka raðað stikunni, bryggjunni og táknunum á skjáborðinu og þín koma til baka þegar þú skiptir yfir í annað þema. Þá sitja aðeins myndirnar við hliðina á því og eldri skrárnar eru hunsaðar. Það getur líka haldið ljósri og dökkri útgáfu af þemanu:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Skiptu á milli þeirra með `omarchy theme mode light` og `omarchy theme mode dark`. [Sérhver stilling er listuð hér](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
