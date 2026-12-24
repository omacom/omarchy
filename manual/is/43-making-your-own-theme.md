# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er eitt lita­skjal, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillir. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmynd þema.

Það eru þrjár leiðir til að búa eitt til:

- **Með umboðsmanni.** Veldu _Búðu til eitthvað flott > Þema_ á umboðsmannaspjaldinu, opnaðu Theme Studio úr forritaræsinum, eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá veggfóðrið án glugga, breyttu hvaða lit eða veggfóðri sem er sjálfur, og ýttu á _Nota þema_ þegar þú ert ánægður með það.
- **Handvirkt.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`), og sníddu það svo að vild.
- **Með Aether.** Innbyggða Aether forritið gerir þér kleift að búa til nýtt þema með yndislegu GUI þar sem þú getur leikið þér með liti og leitað að bakgrunnum. Ræstu það úr forritayfirlitinu með `Super + Alt + Space`.

### Það sem colors.toml þemastillir

Aðalskjalið sem þú þarft að sníða er `colors.toml`. Það skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy skelina (efri stiku, valmynd, tilkynningar, OSD og læsiskjá) og Hyprland
- Skjáherminn (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium vafra
- Neovim, Helix, VSCode og Obsidian
- Qt forrit, forritatáknin, innsláttaraðferðina og valið fyrir skjádeilingu
- Baklýsingu lyklaborðsins
- Nokkur AI verkfæri (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú býrð til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þitt. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tómt skjal sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy merkið í `accent` lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert auka að senda með fyrir þá, og `unlock.png` eða `preview-unlock.png` þema er ekki notað. Á Apple Silicon Mac tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, sama hvert þemað er.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan getur þú kennt Omarchy að þemastilla það sjálfur með sniðmáti. Settu skjal í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem það býr til auk `.tpl` endingar, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og restinni af litavaliðinu sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skjalið endurgerð með litum þess þema.

Í þeirri möppu er `alacritty.toml.tpl.sample` með ítarlegum athugasemdum til að afrita úr. Það listar allar breyturnar sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem RGB í tugakerfi. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy á sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Setja upp > Stíll > Þema_ í Omarchy valmyndinni (`Super + Space`) með þeirri slóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem bara `[themename]` í valmynd þema eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástöfum er breytt í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Það sem uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` má innihalda hvað sem þú vilt. Þetta er þín vél og þitt skjal, og Omarchy beitir öllu því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og tapar þeim fáu skjölum sem myndu keyra kóða á vélinni þinni.

Því sem er fellt út úr uppsettu þema, og hvers vegna:

| Skrá | Hvers vegna henni er fellt út |
| --- | --- |
| Öll `.lua` skrá | `hyprland.lua` þema er Lua sem samsetjarinn þinn keyrir við innskráningu |
| Stillingar skjáhermis (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling skjáhermis nefnir forritið sem skjáhermirinn þinn ræsir |
| `vscode.json` | Það nefnir VSCode viðbót sem á að setja upp |

Allt annað virkar áfram nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnunum og forskoðununum er öllu haldið eftir. Aðeins það sem var fellt út er endurgerð úr `colors.toml` á vélinni þinni. Svo ef þú dreifir þema skaltu ekki byggja það í kringum þessar skrár.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.
