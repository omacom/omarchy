# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litasía, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemu.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ í spjaldinu fyrir umboðsmenn, opnaðu Theme Studio úr ræsiforritinu fyrir forrit eða keyrðu `omarchy studio theme` og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin, og aftur til að sjá aðeins veggfóðrið, breyttu hvaða lit eða veggfóðri sem er sjálfur og ýttu á _Apply theme_ þegar þú ert ánægður með það. Hakaðu við _A full theme_ til að fá eitt með öllu sem þema getur haldið: ljósu og dökku, gluggahornum, bilum og römmum, hreyfimyndum, hálfgagnsæjum skjáhermum, valmyndum, bendlum og merkjum. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`) og stilltu síðan eftir þínum óskum.
- **Með Aether.** Meðfylgjandi Aether-forritið gerir þér kleift að búa til nýtt þema með yndislegu myndrænu viðmóti til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritarúðunni með `Super + Alt + Space`.

### Hvað `colors.toml` þemastillar

Aðalskráin sem þú þarft að stilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu stikuna, valmyndina, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Skjáherminn (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, tákn forritanna, innsláttaraðferðina og valgluggann fyrir skjádeiling
- Baklýsingu lyklaborðsins
- Nokkur gervigreindartól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós stilling

Ef þú ert að búa til þema með ljósri stillingu skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður hún sjálfkrafa pöruð við ljósa stillingu fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna merki Omarchy í litnum `accent` í þemanu þínu á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það er ekkert auka sem þarf að senda með fyrir þá, og `unlock.png` eða `preview-unlock.png` þema er ekki notuð. Á Apple Silicon Mac-tölvum heldur skjárinn fyrir lykilorð drifsins sjálfgefnu útliti Omarchy, hvaða þema sem er.

### Ræsihljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` sem er um það bil tvær sekúndur við rót þemans þíns; allt lengra en tvær og hálf sekúnda er skorið af. Ræsihljóð eru slökkt þar til þú kveikir á þeim undir _Appearance > Sounds > Startup_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Tákn, bendlar, skjáhvíla og letur

Þema getur gengið lengra en litir og haft sitt eigið af hverju þessara. Þau sjást á meðan þemað þitt er virkt, og það sem fólk hafði valið sjálft kemur til baka með því næsta:

- `icons/` geymir tákn forrita, lögð út eins og [táknasafn](39-themes.md).
- `cursors/` geymir músarbendla, lagða út eins og bendlasafn.
- `screensaver/` geymir `screensaver.mp4` sem spilast í lykkju, eða `screensaver.frag`-skyggnara fyrir skjákortið að teikna.
- `fonts/` geymir letur fyrir stikuna, valmyndirnar og tilkynningarnar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir eitt með `theme.toml`, sem heldur öllu þemanu og kemur í stað `colors.toml`. Skjáhermirinn heldur letrinu sem fólk valdi.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem er nefnd eftir stillingunni sem hún býr til auk endingarinnar `.tpl`, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og restinni af litavalinu sem staðgenglum. Í hvert skipti sem þú skiptir um þemu er skráin búin til aftur með litum þess þema.

Það er að finna að fullu útskýrða `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Hún telur upp allar breytur sem þú getur notað, auk breytanna `_strip` og `_rgb` fyrir forrit sem vilja liti sína án `#` eða sem aukastafa-RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy hefur sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með því að nota _Appearance > Theme > Install_ í valmynd Omarchy (`Super + Space`) með þeirri vefslóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem bara `[themename]` í valmyndinni fyrir þemu eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru breyttir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki á ensku, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp án vandræða.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site-geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið hvað sem þú vilt. Þetta er þín vél og þín skrá, og Omarchy notar allt af því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og tapar þeim fáu skrám sem myndu keyra kóða á vélinni þinni.

Hvaða skrám er sleppt úr uppsettu þema, og hvers vegna:

| Skrá | Hvers vegna henni er sleppt |
| --- | --- |
| Öll `.lua`-skrá | `hyprland.lua` þema er Lua sem gluggasmiðurinn þinn keyrir við innskráningu |
| Stillingar skjáhermis (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling skjáhermis nefnir forritið sem skjáhermirinn þinn ræsir |
| `vscode.json` | Hún nefnir VSCode-viðbót sem á að setja upp |

Nema þemað hafi `theme.toml`, virkar allt annað enn nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar og öll tákn, bendlar, skjáhvíla og letur eru geymd. Aðeins það sem var sleppt er búið til aftur úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlitið í `theme.toml` í staðinn, og þau virka fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur haldið öllu: litunum, hversu gagnsæir skjáhermarnir eru, uppröðun glugganna, bilum, hornum, skuggum og hreyfimyndum, stikunni, valmyndinni og spjöldunum, músarbendlunum og merkinu í About. Þá sitja aðeins myndirnar við hliðina á henni, og eldri skrárnar eru hunsaðar. Hún getur líka haldið ljósri og dökkri útgáfu af þemanu:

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

Skiptu á milli þeirra með `omarchy theme mode light` og `omarchy theme mode dark`. [Öll stillingarnar eru taldar upp hér](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
