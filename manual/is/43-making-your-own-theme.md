# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litaskrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni til að velja þema.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ í spjaldi umboðsmanna, opnaðu Theme Studio úr ræsiforriti forrita eða keyrðu `omarchy studio theme` og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin og aftur til að sjá aðeins veggfóðrið, breyttu hvaða lit eða veggfóðri sem er sjálfur og ýttu á _Apply theme_ þegar þú ert ánægður með það. Hakaðu við _A full theme_ til að fá þema með öllu sem þema getur geymt: ljóst og dökkt, gluggahorn, bil og rammar, hreyfingar, gegnsæjar útstöðvar, valmyndir, bendlar og merki. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af þeim þemum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`) og lagfærðu svo eftir þinni ánægju.
- **Með Aether.** Innifalda Aether forritið gerir þér kleift að búa til nýtt þema með yndislegu grafísku viðmóti til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritaristinni á `Super + Alt + Space`.

### Hvað colors.toml þemar

Helsta skráin sem þú þarft að lagfæra er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Öll Omarchy skelin (efri stikan, valmyndin, tilkynningar, OSD og lásaskjárinn) og Hyprland
- Útstöðin (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðrir Chromium vafrar
- Neovim, Helix, VSCode og Obsidian
- Qt forrit, táknmyndir forrita, innsláttaraðferðin og valið fyrir skjádeiling
- Baklýsing lyklaborðsins
- Nokkur gervigreindartól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú gerir þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` hjá þér. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu og innskráningarskjárinn teikna Omarchy merkið í `accent` lit þemans á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert auka að senda með þeim, en þema getur það: `splash/unlock.png` tekur sæti merkisins og `splash/shutdown.png` sæti táknsins á lokunarskjánum. Teiknaðu þau sem pixlamyndir allt að 320 á 200 pixlar og 16 litir. Stærri myndir eru minnkaðar niður í það. `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notuð. Á Apple Silicon Mac tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, hver svo sem þemað er.

### Ræsingarhljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` upp á um tvær sekúndur við rót þemans; allt fram yfir tvær og hálfa sekúndu er klippt af. Ræsingarhljóð eru slökkt þar til þú kveikir á þeim undir _Appearance > Sounds > Startup_, þar sem einnig er spilað hljóð núverandi þema svo þú getir heyrt í því. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Táknmyndir, bendlar, skjáverndari og letur

Þema getur gengið lengra en litir og haft sitt eigið af hverju. Þau sjást á meðan þemað þitt er virkt og það sem fólk hafði valið sjálft kemur til baka með næsta þema:

- `icons/` geymir táknmyndir forrita, settar upp eins og [táknmyndasett](39-themes.md).
- `cursors/` geymir músabendla, setta upp eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem spilast í lykkju, eða `screensaver.frag` shader fyrir skjákortið að teikna.
- `fonts/` geymir letur fyrir stikuna, valmyndir og tilkynningar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir þema með `theme.toml`, sem geymir allt þemað og kemur í stað `colors.toml`. Útstöðin heldur letrinu sem fólk valdi.

### Að þema forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan getur þú kennt Omarchy að þema það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til auk `.tpl` endingar og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og með `{{ color15 }}` og restinni af litavalinu sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Í þeirri möppu er `alacritty.toml.tpl.sample` með ítarlegum athugasemdum til að afrita frá. Þar eru taldar upp allar breytur sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem tugabrota RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy hefur sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemað.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy valmyndinni (`Super + Space`) með þeirri vefslóð.

Nefndu geymsluna `omarchy-[themename]-theme` og þemað birtist rétt sem aðeins `[themename]` í valmyndinni til að velja þema eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lækkaðir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur látið bæta þemanu þínu við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema getur innihaldið

Að setja upp þema einhvers annars á að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið hvað sem þú vilt. Þetta er þín vél og þín skrá og Omarchy beitir öllu.
- **Þema sem sett er upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Því sem er hent úr uppsettu þema og hvers vegna:

| Skrá | Hvers vegna henni er hent |
| --- | --- |
| Öll `.lua` skrá | `hyprland.lua` þema er Lua sem gluggastjórinn þinn keyrir við innskráningu |
| Útstöðarstillingarnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Útstöðarstilling nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Hún nefnir VSCode viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar og allar táknmyndir, bendlar, skjáverndari og letur haldast. Aðeins það sem var hent er endurgerð úr `colors.toml` á vélinni þinni. Svo ef þú dreifir þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn og það virkar fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær að eftir því hvort þemað hefur sína eigin git geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur geymt allt: litina, hversu gegnsæjar útstöðvar eru, uppsetningu glugganna, bil, horn, skugga, hreyfingar, titilstikur og myndaramma, stikuna, valmynd og spjöld, músabendla og merkið í About. Þá sitja aðeins myndirnar við hliðina á því og eldri skrárnar eru hunsaðar. Það getur líka geymt ljósa og dökka útgáfu af þemanu:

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

Skiptu á milli þeirra með `omarchy theme mode light` og `omarchy theme mode dark`. [Allar stillingar eru taldar upp hér](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
