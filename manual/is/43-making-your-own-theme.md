# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litasKrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmynd þema.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ á umboðsmannaspjaldinu, opnaðu Theme Studio úr ræsiforriti forrita eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin, og aftur til að sjá aðeins veggfóðrið, breyttu hvaða lit eða veggfóðri sem er sjálfur og ýttu á _Apply theme_ þegar þú ert ánægður með það. Hakaðu við _A full theme_ til að fá eitt með öllu sem þema getur haldið: ljósum og dökkum ham, gluggahornum, bilum og röndum, hreyfimyndum, gegnsæjum útstöðvum, valmyndum, bendulum og merkjum. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (leitaðu í `/usr/share/omarchy/themes`), breyttu því síðan eftir eigin smekk.
- **Með Aether.** Meðfylgjandi Aether-forritið gerir þér kleift að búa til nýtt þema með fallegu myndrænu viðmóti til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritanetinum með `Super + Alt + Space`.

### Hvað `colors.toml` þemar

Aðalskráin sem þú þarft að breyta er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu slána, valmyndina, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Útstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, táknmyndir forrita, innsláttaraðferðina og valgluggann fyrir skjádeiling
- Baklýsingu lyklaborðsins
- Nokkur AI-tól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú býrð til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að sleppa tómri skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð disksins við ræsingu, og innskráningarskjárinn, teikna Omarchy-merkið í `accent`-lit þemans þíns á `background` þess, með lykilorðsreitinn í `foreground` og `red` fyrir rangt lykilorð. Ekkert þarf að fylgja sérstaklega fyrir þá, en þema getur haft það: `splash/unlock.png` tekur stað merkisins, og `splash/shutdown.png` táknmyndar skjásins fyrir lokun. Teiknaðu þær sem pixlalist með allt að 320 sinnum 200 pixla og 16 liti. Stærri myndir eru minnkaðar niður í það. `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notað. Á Apple Silicon Mac-tölvum heldur skjárinn fyrir lykilorð disksins sjálfgefnu útliti Omarchy, sama hvaða þema er notað.

### Upphafshljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` sem er um það bil tvær sekúndur við rót þemans þíns; allt sem er lengra en tvær og hálf sekúnda er skorið niður. Upphafshljóð eru slökkt þangað til þú kveikir á þeim undir _Appearance > Sounds > Startup_, þar sem einnig er spilað hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Táknmyndir, bendlar, skjávörn og leturgerðir

Þema getur gengið lengra en litir og haft sitt eigið af hverju þessu. Þau sjást á meðan þemað þitt er virkt, og það sem fólk hafði valið sjálft kemur til baka með næsta þema:

- `icons/` geymir táknmyndir forrita, skipulagðar eins og [táknmyndasett](39-themes.md).
- `cursors/` geymir bendla fyrir mús, skipulagða eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem fer í lykkju, eða `screensaver.frag` skyggni sem skjákortið teiknar.
- `fonts/` geymir leturgerðir fyrir slána, valmyndir og tilkynningar. `family`, nafn leturgerðarinnar, og `file`, skrá hennar í möppunni, velja eina: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir þema með `theme.toml`, sem heldur öllu þemanu og tekur stað `colors.toml`. Útstöðin heldur leturgerðinni sem fólk valdi, nema `theme.toml` sé með `font` undir `[terminal]`.

### Að þema forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þema það sjálfur með sniðmáti. Slepptu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til auk `.tpl`-endingar, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og afganginum af litaskalanum sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Það er fulllýst `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Það telur upp hverja breytu sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem aukastafa RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy hefur sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemað.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy-valmyndinni (`Super + Space`) með þeirri vefslóð.

Nefndu gagnageymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem aðeins `[themename]` í valmynd þema eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það eru reglur fyrir það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Afgangurinn má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lágstafaðir fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki úr ensku, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp án vandræða.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda dráttarbeiðni til [omarchy-site gagnageymslunnar](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema getur innihaldið

Að setja upp þema einhvers annars á að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þær tvær tegundir þema á mismunandi hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið það sem þú vilt. Þetta er vélin þín og skráin þín, og Omarchy beitir öllu því.
- **Þema sem er sett upp úr gagnageymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Því sem er sleppt úr uppsettu þema, og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Sérhver `.lua` skrá | `hyprland.lua` þema er Lua sem samsettirinn þinn keyrir við innskráningu |
| Stillingar útstöðvarinnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling útstöðvar nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Það nefnir VSCode-viðbót sem á að setja upp |

Nema þemað sé með `theme.toml` virkar allt annað enn nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forsýningarnar og allar táknmyndir, bendlar, skjávörn og leturgerðir eru geymd. Aðeins það sem var sleppt er endugert úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn, og þau virka fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað er með sína eigin git-gagnageymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur haldið öllu: litunum, hversu gegnsæjar útstöðvar eru, skipulagi glugganna, bilum, hornum, skuggum, hreyfimyndum, titilslám og myndarömmum, slánni, valmyndinni og spjöldunum, bendlunum fyrir músina og merkinu í About. Þá sitja aðeins myndirnar við hliðina á henni, og eldri skrárnar eru hunsaðar. Hún getur líka haldið ljósri og dökkri útgáfu af þemanu:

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
