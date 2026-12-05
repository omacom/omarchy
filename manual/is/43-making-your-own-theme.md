# Að búa til þitt eigið þema

Þú getur bætt þínum eigin þemum við í `~/.config/omarchy/themes`. Afritaðu bara eitt af þemunum sem þegar eru til og notaðu það sem grunn (þau eru í `/usr/share/omarchy/themes`), og fínstilltu það svo eftir þínu höfði. Svo lengi sem þemað þitt er inni í þeirri möppu verður það með í valmyndinni fyrir þemu.

Aðalskráin sem þú þarft að breyta er `colors.toml`. Hún skilgreinir litasettið sem síðan er notað til að búa til stillingar fyrir útstöðina (Foot/Alacritty/Ghostty/Kitty), btop, Chrome og aðra Chromium-vafra, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt-forrit, baklýsingu lyklaborðsins, innsláttaraðferðina, valgluggann fyrir skjádeilingu, tákn forrita, nokkur gervigreindartól (Claude, Pi, Hermes, T3 Code, Herdr) og alla Omarchy-skelina (efstu stikuna, valmyndina, tilkynningar, OSD og læsiskjáinn).

Þú getur líka notað meðfylgjandi Aether-forritið til að búa til nýtt þema í yndislegu GUI-viðmóti þar sem þú getur leikið þér með liti og leitað að bakgrunnum. Ræstu það bara úr forritayfirlitinu með `Super + Alt + Space`.

### Hvað uppsett þema getur innihaldið

Þema sem þú skrifar sjálfur í `~/.config/omarchy/themes` getur innihaldið hvað sem þú vilt — þetta er þín vél og þín skrá, og Omarchy notar allt saman.

Þema sem þú setur upp úr geymslu einhvers annars með `omarchy theme install` heldur öllu sem er litur, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni: allar `.lua`-skrár, stillingar útstöðvarinnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) og `vscode.json`. `hyprland.lua` þema er Lua sem samsettari þinn keyrir við innskráningu, stilling útstöðvar nefnir forritið sem útstöðin þín ræsir, og `vscode.json` nefnir VSCode-viðbót sem á að setja upp. Að setja upp þema einhvers annars á að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir.

Allt annað virkar áfram nákvæmlega eins og höfundur þemans skrifaði það — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir og forskoðanirnar haldast öll. Aðeins því sem var fellt út er endurskapað úr `colors.toml` á vélinni þinni.

Omarchy greinir þetta tvennt í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar. Þannig helst þema sem þú skrifaðir þitt, og þema sem þú sóttir af internetinu helst litir.

### Ljós hamur

Ef þú ert að búa til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml`. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Gamla aðferðin, að sleppa tómri skrá sem heitir `light.mode` í rót þemans þíns, virkar líka enn.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy-merkið í `accent`-lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert auka að senda með fyrir þá: Omarchy notar ekki lengur `unlock.png` eða `preview-unlock.png` þema. Á Apple Silicon Mac-tölvum heldur skjárinn fyrir lykilorð drifsins sjálfgefnu útliti Omarchy, hver svo sem þemað er.

### Að setja þema á forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á þeim lista getur þú kennt Omarchy að setja þema á það sjálfur með sniðmáti. Slepptu skrá í `~/.config/omarchy/themed/` sem er nefnd eftir stillingunni sem hún býr til, auk endingarinnar `.tpl`, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og afganginum af litapallettunni sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endursköpuð með litum þess þema.

Það er ítarlega útskýrð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita eftir — hún telur upp allar breytur sem þú getur notað, auk breytanna `_strip` og `_rgb` fyrir forrit sem vilja liti sína án `#` eða sem tugabrots-RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy á sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit fær þema.

### Að dreifa þemanu þínu

Ef þú vilt dreifa þemanu þínu svo aðrir geti notað það þarftu að setja það á opinberan git-þjón, eins og GitHub. Þá geta aðrir sett það upp með _Install > Style > Theme_ í Omarchy-valmyndinni með því að nota þá vefslóð. Mælt er með að þú fylgir nafnakerfinu `omarchy-[themename]-theme`, þar sem þemað mun birtast rétt sem bara `[themename]` í valmyndinni fyrir þemu eftir uppsetningu.

Þessi afgangur, `[themename]`, verður heiti möppu þemans, svo það verður að vera heiti sem Omarchy getur meðhöndlað á öruggan hátt: það verður að byrja á bókstaf, tölustaf eða undirstriki, og afgangurinn má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`. Hástöfum er breytt í lágstafi fyrir þig, en öllu öðru — bili, gæsalöpp, staf sem er ekki úr enska stafrófinu — er hafnað við uppsetningu í stað þess að það verði að heiti möppu. Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Mundu að þegar það hefur verið sett upp úr geymslu er öllum `.lua`-skrám, stillingum útstöðvar eða `vscode.json` sem það sendir með fellt út, svo ekki byggja þemað í kringum þær.

Þú getur fengið þemað þitt bætt við [síðuna með aukþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site-geymsluna](https://github.com/omacom-io/omarchy-site).
