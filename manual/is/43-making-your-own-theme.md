# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er eitt litasjal, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemu.

Þrjár leiðir eru til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ í umboðsmannaspjaldinu, opnaðu Theme Studio úr forritavalmyndinni eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá veggfóðrið án glugga, breyttu hvaða lit eða veggfóðri sem er sjálfur og ýttu á _Apply theme_ þegar þér líkar það.
- **Handvirkt.** Afritaðu eitt af fyrirliggjandi þemunum sem grunn (leitaðu í `/usr/share/omarchy/themes`) og fínstilltu svo eftir þínum óskum.
- **Með Aether.** Innifalda Aether-forritið gerir þér kleift að búa til nýtt þema með fallegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritaristunni með `Super + Alt + Space`.

### Hvað colors.toml þemastillar

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu stikuna, valmyndina, tilkynningarnar, OSD og læsiskjáinn) og Hyprland
- Skjáherminn (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, forritatáknin, innsláttaraðferðina og valið fyrir deilingu skjás
- Lýsinguna á lyklaborðinu
- Nokkur gervigreindartól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú býrð til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður því sjálfkrafa parað við ljósan ham fyrir öll forritin. (Að setja tóma skrá sem heitir `light.mode` í rót þemans þíns virkar líka.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy-merkið í `accent`-lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það er ekkert auka sem þarf að senda með fyrir þá, og `unlock.png` eða `preview-unlock.png` þema er ekki notað. Á Apple Silicon Mac-tölvum heldur lykilorðsskjár drifsins sjálfgefnu útliti Omarchy, sama hvaða þema er notað.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til, auk endingarinnar `.tpl`, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og restinni af litapallettunni sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Í þeirri möppu er að fullu útskýrð `alacritty.toml.tpl.sample` til að afrita eftir. Hún telur upp allar breytur sem þú getur notað, auk `_strip`- og `_rgb`-breytanna fyrir forrit sem vilja liti sína án `#` eða sem tugabrot í RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy á sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy-valmyndinni (`Super + Space`) með þeirri URL-slóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem bara `[themename]` í valmyndinni fyrir þemu eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lækkaðir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur látið bæta þemanu þínu við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site-geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars á að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` má innihalda hvað sem þér dettur í hug. Þetta er þín vél og þín skrá, og Omarchy beitir öllu því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Hvaða skrám er sleppt úr uppsettu þema, og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Hvaða `.lua`-skrá sem er | `hyprland.lua` þema er Lua sem gluggasmiðurinn þinn keyrir við innskráningu |
| Stillingar skjáhermis (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling skjáhermis nefnir forritið sem skjáhermirinn þinn ræsir |
| `vscode.json` | Hún nefnir VSCode-viðbót sem á að setja upp |

Allt annað virkar áfram nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir og forskoðanirnar eru allt geymt. Aðeins það sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú dreifir þema skaltu ekki byggja það í kringum þessar skrár.

Omarchy greinir þessar tvær tegundir í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.
