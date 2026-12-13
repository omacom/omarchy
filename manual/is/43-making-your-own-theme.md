# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein skrá með litum, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmynd þema.

Það eru tvær leiðir til að búa til eitt:

- **Í höndunum.** Afritaðu eitt af fyrirliggjandi þemunum sem grunn (leitaðu í `/usr/share/omarchy/themes`), fínstilltu síðan eftir hjartans lyst.
- **Með Aether.** Innifalda Aether forritið gerir þér kleift að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritayfirlitinu með `Super + Alt + Space`.

### Hvað colors.toml þemastillar

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Allt Omarchy skeljarviðmótið (efri stiku, valmynd, tilkynningar, OSD og læsiskjá) og Hyprland
- Flugstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium vafra
- Neovim, Helix, VSCode og Obsidian
- Qt forrit, forritatáknin, innsláttaraðferðina og skjádeilingarvalinn
- Baklýsingu lyklaborðsins
- Nokkur AI-verkfæri (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú gerir þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` hjá þér. Þá verður því sjálfkrafa parað við ljósan ham fyrir öll forritin. (Að setja tóma skrá sem heitir `light.mode` í rót þemans þíns virkar líka.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy merkið í `accent` lit þemans á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert auka að fylgja með fyrir þá, og `unlock.png` eða `preview-unlock.png` þema er ekki notað. Á Apple Silicon Mac tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, hvaða þema sem er.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til auk `.tpl` endingar, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og með `{{ color15 }}`, og restinni af litapallettunni sem staðgenglum. Í hvert sinn sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Í þeirri möppu er að fullu útskýrð `alacritty.toml.tpl.sample` til að afrita frá. Hún listar allar breytur sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem tugabrot RGB. Sniðmát þín hafa forgang fram yfir þau sem Omarchy á sjálft, þannig að þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Install > Style > Theme_ í Omarchy valmyndinni (`Super + Space`) með þeirri URL.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem aðeins `[themename]` í valmynd þema eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástöfum er breytt í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enska, er hafnað við uppsetningu.

Þannig að `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp án vandræða.

Þú getur látið bæta þemanu þínu við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request til [omarchy-site geymslunnar](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Því fer Omarchy með þessar tvær tegundir þema á mismunandi hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` má innihalda það sem þú vilt. Þetta er þín vél og þín skrá, og Omarchy beitir öllu því.
- **Þema sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og missir þau fáu skrár sem myndu keyra kóða á vélinni þinni.

Því sem er sleppt úr uppsettu þema, og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Öll `.lua` skrá | `hyprland.lua` þema er Lua sem gluggasamsetjarinn þinn keyrir við innskráningu |
| Flugstöðvarstillingarnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Flugstöðvarstilling nefnir forritið sem flugstöðin þín ræsir |
| `vscode.json` | Hún nefnir VSCode viðbót til að setja upp |

Allt annað virkar áfram nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir og forskoðanirnar varðveitast öll. Aðeins það sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú dreifir þema skaltu ekki byggja það í kringum þær skrár.

Omarchy greinir tegundirnar tvær að eftir því hvort þemað hefur eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.
