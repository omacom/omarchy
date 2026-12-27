# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein skrá með litum, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni til að velja þema.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ á spjaldinu fyrir umboðsmenn, opnaðu Theme Studio úr ræsiforritinu fyrir forrit eða keyrðu `omarchy studio theme` og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin og aftur til að sjá aðeins veggfóðrið, breyttu hvaða lit eða veggfóðri sem er sjálfur og ýttu á _Apply theme_ þegar þú ert ánægður með það. Hakaðu við _A full theme_ til að fá þema með öllu sem þema getur innihaldið: ljóst og dökkt, hornum glugga, bilum og röndum, hreyfimyndum, gegnsæjum útstöðvum, valmyndum, bendilum og lógóum. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`) og fínstilltu svo þangað til þú ert himinlifandi.
- **Með Aether.** Innifalda forritið Aether gerir þér kleift að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritarúðunni með `Super + Alt + Space`.

### Hvað colors.toml þemastillar

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy skelina (efstu stikuna, valmynd, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Útstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium vafra
- Neovim, Helix, VSCode og Obsidian
- Qt forrit, táknmyndir forrita, innsláttaraðferðina og valgluggann fyrir skjádeilingu
- Baklýsingu lyklaborðsins
- Nokkur AI verkfæri (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós stilling

Ef þú ert að búa til þema með ljósri stillingu skaltu setja `mode = "light"` efst í `colors.toml` skrána þína. Þá verður henni sjálfkrafa parað við ljósa stillingu fyrir öll forritin. (Það virkar líka að sleppa tómri skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu og innskráningarskjárinn teikna Omarchy lógóið í `accent` lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það er ekkert auka sem þarf að fylgja með fyrir þá og `unlock.png` eða `preview-unlock.png` í þema er ekki notað. Á Apple Silicon Mac tölvum heldur skjárinn fyrir lykilorð drifsins sjálfgefnu útliti Omarchy, hvaða þema sem er.

### Ræsingarhljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` á um það bil tveggja sekúndna lengd við í rót þemans þíns; allt lengra en tvær og hálf sekúnda er skorið af. Ræsingarhljóð eru óvirk þangað til þú kveikir á þeim undir _Appearance > Sounds > Startup_, þar sem einnig er spilað hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Slepptu skrá í `~/.config/omarchy/themed/` sem er nefnd eftir stillingunni sem hún býr til auk `.tpl` endingar og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og restinni af litaspjaldinu sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Það er fullkomlega útskýrð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Hún telur upp allar breytur sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem tugakerfis RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy hefur sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git netþjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy valmyndinni (`Super + Space`) með þeirri URL slóð.

Nefndu geymsluna `omarchy-[themename]-theme` og þemað birtist rétt sem bara `[themename]` í valmyndinni til að velja þema eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur fyrir það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru breyttir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` má innihalda hvað sem þú vilt. Þetta er tölvan þín og skráin þín og Omarchy beitir öllu því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur og missir þær fáu skrár sem myndu keyra kóða á tölvunni þinni.

Því sem er sleppt úr uppsettu þema og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Öll `.lua` skrá | `hyprland.lua` þema er Lua sem samsetningarforritið þitt keyrir við innskráningu |
| Stillingar útstöðvarinnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling útstöðvarinnar nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Hún nefnir VSCode viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir og forskoðanirnar haldast öll. Aðeins það sem var sleppt er endurgerð úr `colors.toml` á tölvunni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn og það virkar fyrir alla sem setja það upp.

Omarchy greinir þessar tvær tegundir í sundur eftir því hvort þemað hefur sína eigin git geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur innihaldið allt: litina, hversu gegnsæjar útstöðvar eru, uppsetningu glugganna, bil, horn, skugga og hreyfimyndir, stikuna, valmynd og spjöld, bendla músarinnar og lógóið í About. Þá sitja aðeins myndirnar við hlið hennar og eldri skrárnar eru hunsaðar. Hún getur líka innihaldið ljósa og dökka útgáfu af þemanu:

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
