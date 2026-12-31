# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litaraskrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það setur þema á. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemu.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ á umboðsmannaborðinu, opnaðu Theme Studio úr forritaræsinum eða keyrðu `omarchy studio theme` og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin, og aftur til að sjá aðeins veggfóðrið, breyttu hvaða lit eða veggfóðri sem er sjálfur og ýttu á _Apply theme_ þegar þér líkar það. Hakaðu við _A full theme_ til að fá eitt með öllu sem þema getur haldið: ljóst og dökkt, gluggahorn, bil og rammar, hreyfimyndir, gegnsæjar útstöðvar, valmyndir, bendlar og lógó. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`) og fínstilltu svo þér til ánægju.
- **Með Aether.** Innifalda Aether-forritið gerir þér kleift að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritaristinni með `Super + Alt + Space`.

### Hvað colors.toml setur þema á

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efri stiku, valmynd, tilkynningar, OSD og læsiskjá) og Hyprland
- Útstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, forritatáknin, innsláttaraðferðina og valgluggann fyrir skjádeilingu
- Baklýsingu lyklaborðsins
- Nokkur AI-verkfæri (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú ert að búa til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður henni sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy-lógóið í `accent`-lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það er ekkert auka sem þarf að fylgja þeim, en þema getur það: `splash/unlock.png` tekur sæti lógósins, og `splash/shutdown.png` táknsins á slökkvunarskjánum. Litlar myndir allt að 320 sinnum 200 pixlar eru meðhöndlaðar sem pixlalist og stækkaðar í heilum skrefum; stærri myndir birtast mjúklega í fullri upplausn (allt að 1920 sinnum 1200 fyrir aflæsingu og 960 sinnum 540 fyrir slökkvun). Til að láta eina hreyfast skaltu bæta næstu römmum hennar við hliðina á henni sem `unlock-2.png`, `unlock-3.png` og svo framvegis (eða `shutdown-2.png`), allt að 16 af sömu stærð: aflæsingarmyndin spilast á meðan drifið er aflæst, og slökkvunarmyndin þar til slökkt er á vélinni. `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notuð. Á Apple Silicon Mac-tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, hvað sem þemað segir.

### Ræsihljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` sem er um tvær sekúndur við rót þemans þíns; allt fram yfir tvær og hálfa sekúndu er klippt af. Ræsihljóð eru slökkt þar til þú kveikir á þeim undir _Appearance > Sounds > Startup_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Tákn, bendlar, skjáhvíld og letur

Þema getur farið lengra en litir og komið með sitt eigið af hverju. Þau birtast á meðan þemað þitt er virkt, og það sem fólk hafði valið sjálft kemur til baka með því næsta:

- `icons/` geymir forritatákn, lögð út eins og [táknasett](39-themes.md). Til að nota sett sem Omarchy hefur þegar skaltu nefna það í `theme.toml` í staðinn: `name = "Cutout"` undir `[icons]`. Með hvoru tveggja fara táknin þín yfir það sett.
- `cursors/` geymir músarbendla, lagða út eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem spilast í lykkju, eða `screensaver.frag` shader fyrir skjákortið að teikna.
- `fonts/` geymir letur fyrir stiku, valmyndir og tilkynningar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir þema með `theme.toml`, sem heldur öllu þemanu og tekur sæti `colors.toml`. Útstöðin heldur letrinu sem fólk valdi, nema `theme.toml` hafi `font` undir `[terminal]`.

### Að setja þema á forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að setja þema á það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til auk `.tpl`-endingar, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` í gegnum `{{ color15 }}`, og restinni af litavaliðinu sem staðgenglum. Í hvert skipti sem þú skiptir um þemu er skráin endurgerð með litum þess þema.

Það er ítarlega kommentuð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Hún telur upp hverja breytu sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem aukastafa RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy á sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit fær þema.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy-valmyndinni (`Super + Space`) með þeirri URL-slóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist réttilega sem bara `[themename]` í valmyndinni fyrir þemu eftir uppsetningu. Sá `[themename]` verður möppuheiti þemans, svo það eru reglur fyrir honum:

- Hann verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lækkaðir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki á ensku, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur fengið þemað þitt bætt við [síðuna með viðbótarþemum](https://omarchy.org/themes/) með því að senda pull request til [omarchy-site geymslunnar](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema getur innihaldið

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið hvað sem þér dettur í hug. Þetta er vélin þín og skráin þín, og Omarchy beitir öllu því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Hvað er fellt út úr uppsettu þema, og hvers vegna:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Öll `.lua`-skrá | `hyprland.lua` þema er Lua sem samsetningarforritið þitt keyrir við innskráningu |
| Útstöðvarstillingarnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Útstöðvarstilling nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Hún nefnir VSCode-viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar og öll tákn, bendlar, skjáhvíld og letur eru öll geymd. Aðeins því sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn, og þau virka fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir sig þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur haldið öllu: litunum, hversu gegnsæjar útstöðvarnar eru, uppröðun glugganna, bilum, hornum, skuggum, hreyfimyndum, titilstikum og myndarömmum, stikunni, valmyndinni og spjöldunum, músarbendlunum og lógóinu í About. Hún getur líka raðað stikunni, bryggjunni og táknunum á skjáborðið, og þín eru til baka þegar þú skiptir yfir í annað þema. Þá sitja aðeins myndirnar við hliðina á henni, og eldri skrárnar eru hunsaðar. Hún getur líka haldið ljósri og dökkri útgáfu af þemanu:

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

Skiptu á milli þeirra með `omarchy theme mode light` og `omarchy theme mode dark`. [Öll stilling er talin upp hér](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
