# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litasKrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemaval.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Make something cool > Theme_ í umboðsmannaborðinu, opnaðu Theme Studio úr forritaræsinum eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá veggfóðrið án glugga, breyttu hvaða lit eða veggfóðri sem er sjálfur og ýttu á _Apply theme_ þegar þú ert ánægður með það.
- **Handvirkt.** Afritaðu eitt af þeim þemum sem þegar eru til sem grunn (leitaðu í `/usr/share/omarchy/themes`) og fínstilltu svo eftir eigin geðþótta.
- **Með Aether.** Meðfylgjandi Aether forritið gerir þér kleift að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritaristlinni með `Super + Alt + Space`.

### Hvað colors.toml þemastillar

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Allt Omarchy skeljarumhverfið (efri stikuna, valmyndina, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Skjáherminn (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium vafra
- Neovim, Helix, VSCode og Obsidian
- Qt forrit, forritatáknin, innsláttaraðferðina og skjádeilingarveljarann
- Baklýsingu lyklaborðsins
- Nokkur AI tól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú ert að búa til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` skrána þína. Þá verður því sjálfkrafa parað við ljósan ham fyrir öll forritin. (Að setja tóma skrá sem heitir `light.mode` í rót þemans þíns virkar líka.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu og innskráningarskjárinn teikna Omarchy merkið í `accent` lit þemans þíns á `background` þess, með lykilorðarreitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það er ekkert auka sem þarf að senda með fyrir þá og `unlock.png` eða `preview-unlock.png` þema er ekki notað. Á Apple Silicon Mac tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, hver svo sem þemað er.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem er nefnd eftir stillingunni sem hún býr til auk `.tpl` endingarinnar og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og restinni af litapallettunni sem staðgenglum. Í hvert sinn sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Það er fullkomlega útskýrð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Hún listar allar breytur sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem tugabrots RGB. Sniðmát þín hafa forgang fram yfir sniðmát Omarchy sjálfs, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git þjón, eins og GitHub. Þá geta aðrir sett það upp með _Appearance > Theme > Install_ í Omarchy valmyndinni (`Super + Space`) með þeirri URL slóð.

Nefndu geymsluna `omarchy-[themename]-theme` og þemað birtist rétt sem bara `[themename]` í valmyndinni fyrir þemaval eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru breyttir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Þannig að `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Þess vegna fer Omarchy með þessar tvær tegundir þema á mismunandi hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` má innihalda hvað sem þú vilt. Þetta er þín vél og þín skrá og Omarchy beitir öllu því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Því sem er sleppt úr uppsettu þema og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Öll `.lua` skrá | `hyprland.lua` þema er Lua sem samsetjarinn þinn keyrir við innskráningu |
| Stillingar skjáhermis (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling skjáhermis nefnir forritið sem skjáhermirinn þinn ræsir |
| `vscode.json` | Hún nefnir VSCode viðbót sem á að setja upp |

Allt annað virkar áfram nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir og forskoðanirnar eru allt geymt. Aðeins því sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.
