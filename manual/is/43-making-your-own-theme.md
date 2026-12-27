# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litaraskrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmynd þema.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Þema_ í umboðsmannaspjaldinu, opnaðu Theme Studio úr forritaræsinum eða keyrðu `omarchy studio theme` og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá veggfóðrið án glugga, breyttu sjálfur hvaða lit eða veggfóðri sem er og ýttu á _Nota þema_ þegar þú ert ánægður með það.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`) og fínstilltu svo eftir þínum óskum.
- **Með Aether.** Meðfylgjandi Aether-forritið lætur þig búa til nýtt þema í yndislegu GUI þar sem þú getur leikið þér með liti og leitað að bakgrunnum. Ræstu það úr forritaristinni með `Super + Alt + Space`.

### Hvað colors.toml þemar

Helsta skráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu stikuna, valmyndina, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Skjáherminn (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, forritatáknin, innsláttaraðferðina og valgluggann fyrir skjádeilingu
- Baklýsingu lyklaborðsins
- Nokkur AI-tól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú ert að búa til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu og innskráningarskjárinn teikna Omarchy-merkið í `accent` lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert auka að senda með fyrir þá og `unlock.png` eða `preview-unlock.png` þema er ekki notað. Á Apple Silicon Mac-tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, hvaða þema sem er.

### Hljóð við ræsingu

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` á um það bil tvær sekúndur við í rót þemans þíns; allt fram yfir tvær og hálfa sekúndu er klippt af. Hljóð við ræsingu eru óvirk þar til þú kveikir á þeim undir _Útlit > Hljóð > Ræsing_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Að þema forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þema það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til auk endingarinnar `.tpl` og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og restinni af litavalinu sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Það er fullkomlega útskýrð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Hún telur upp allar breytur sem þú getur notað, auk breytivirkjanna `_strip` og `_rgb` fyrir forrit sem vilja liti sína án `#` eða sem RGB í tugakerfi. Sniðmátin þín hafa forgang fram yfir Omarchy sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemað.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá geta aðrir sett það upp með _Útlit > Þema > Setja upp_ í Omarchy-valmyndinni (`Super + Space`) með þeirri vefslóð.

Nefndu geymsluna `omarchy-[themename]-theme` og þemað birtist rétt sem bara `[themename]` í valmynd þema eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástöfum er breytt í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp án vandræða.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars á að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á mismunandi hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` má innihalda hvað sem þú vilt. Þetta er þín vél og þín skrá og Omarchy beitir öllu því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur og missir þau fáu skrár sem myndu keyra kóða á vélinni þinni.

Því sem er sleppt úr uppsettu þema og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Hvaða `.lua` skrá sem er | `hyprland.lua` þema er Lua sem samsetjari þinn keyrir við innskráningu |
| Stillingar skjáhermis (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling skjáhermis nefnir forritið sem skjáhermirinn þinn ræsir |
| `vscode.json` | Hún nefnir VSCode-viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir og forskoðanirnar eru allt geymt. Aðeins því sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn og það virkar fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær að eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur haldið öllu: litunum, hversu gagnsæir skjáhermar eru, uppröðun glugganna, bilum, hornum, skuggum og hreyfimyndum, stikunni, valmyndinni og spjöldunum, músabendlinum og merkinu í About. Þá sitja aðeins myndirnar við hliðina á því og eldri skrárnar eru hunsaðar. Það getur líka haldið ljósri og dökkri útgáfu af þemanu:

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
