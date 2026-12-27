# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litaskrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemu.

Þrjár leiðir eru til að búa eitt til:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ í umboðsmannaspjaldinu, opnaðu Theme Studio úr forritaræsinum, eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá veggfóðrið án glugga, breyttu hvaða lit eða veggfóðri sem er sjálfur, og ýttu á _Apply theme_ þegar þér líkar það.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (leitaðu í `/usr/share/omarchy/themes`), og fínstilltu svo þér til ánægju.
- **Með Aether.** Meðfylgjandi Aether-forritið gerir þér kleift að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritaristinni á `Super + Alt + Space`.

### Hvað colors.toml þemastillar

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu stikuna, valmyndina, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Skjáherminn (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, forritatáknin, innsláttaraðferðina og valgluggann fyrir skjádeilingu
- Baklýsingu lyklaborðsins
- Nokkur AI-tól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú ert að búa til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tóma skrá með nafninu `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy-merkið í `accent`-lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert aukalega að senda með fyrir þá, og `unlock.png` eða `preview-unlock.png` þema er ekki notað. Á Apple Silicon Mac-tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, hvaða þema sem er.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til auk `.tpl`-endingar, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og restinni af litaspjaldiðinu sem staðgenglum. Í hvert sinn sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Það er að finna ítarlega útskýrt `alacritty.toml.tpl.sample` í þeirri möppu til að afrita frá. Það telur upp allar breytur sem þú getur notað, auk `_strip`- og `_rgb`-breytanna fyrir forrit sem vilja liti sína án `#` eða sem tugabrota RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy á sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy-valmyndinni (`Super + Space`) með þeirri slóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem bara `[themename]` í valmyndinni fyrir þemu eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lækkaðir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki á ensku, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur fengið þemað þitt bætt á [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request á [omarchy-site-geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` má innihalda hvað sem þú vilt. Þetta er þín vél og þín skrá, og Omarchy beitir öllu því.
- **Þema sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og tapar þeim fáu skrám sem myndu keyra kóða á vélinni þinni.

Hvað er fjarlægt úr uppsettu þema, og hvers vegna:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Sérhver `.lua` skrá | `hyprland.lua` þema er Lua sem samsetningarforritið þitt keyrir við innskráningu |
| Stillingar skjáhermis (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling skjáhermis nefnir forritið sem skjáhermirinn þinn ræsir |
| `vscode.json` | Það nefnir VSCode-viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað enn nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir og forskoðanirnar varðveitast allt. Aðeins það sem var fjarlægt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn, og það virkar fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur haldið öllu: litunum, hversu gegnsæir skjáhermar eru, uppröðun glugganna, bilum, hornum, skuggum og hreyfimyndum, stikunni, valmyndinni og spjöldunum, músabendlinum og merkinu í About. Þá sitja aðeins myndirnar við hlið þess, og eldri skrárnar eru hunsaðar. Það getur líka haldið ljósri og dökkri útgáfu af þemanu:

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
