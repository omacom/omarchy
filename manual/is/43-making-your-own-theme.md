# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Hjarta þess er ein litaskrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í þemavalmyndinni.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ í umboðsmannaspjaldinu, opnaðu Theme Studio úr forritavalmyndinni, eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin, og aftur til að sjá aðeins veggfóðrið, breyttu hvaða lit eða veggfóðri sem er sjálfur, og ýttu á _Apply theme_ þegar þú ert ánægður með það. Hakaðu við _A full theme_ til að fá þema með öllu sem þema getur innihaldið: ljóst og dökkt, gluggahorn, bil og ramma, hreyfimyndir, gegnsæjar útstöðvar, valmyndir, bendla og merki. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af fyrirliggjandi þemunum sem grunn (sjáðu í `/usr/share/omarchy/themes`), og fínstilltu svo eftir eigin smekk.
- **Með Aether.** Innifalda forritið Aether leyfir þér að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritanetinu með `Super + Alt + Space`.

### Hvað colors.toml þemar

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litamengið sem er notað til að búa til stillingar fyrir:

- Allri Omarchy skelinni (efstu stikunni, valmyndinni, tilkynningum, OSD og læsiskjánum) og Hyprland
- Útstöðinni (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og öðrum Chromium vöfrum
- Neovim, Helix, VSCode og Obsidian
- Qt forritum, forritatáknunum, innsláttaraðferðinni og valglugganum fyrir skjádeiling
- Lýsingunni undir lyklaborðinu
- Nokkrum AI verkfærum (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós stilling

Ef þú býrð til þema með ljósri stillingu skaltu setja `mode = "light"` efst í `colors.toml`. Þá verður það sjálfkrafa parað við ljósa stillingu fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy merkið í `accent` lit þemans á `background` þess, með lykilorðsreitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert aukalega að fylgja með fyrir þá, en þema getur það: `splash/unlock.png` tekur sæti merkisins, og `splash/shutdown.png` sæti táknsins á slökkvunarskjánum. Litlar myndir allt að 320 sinnum 200 dílar eru meðhöndlaðar sem pixlalist og stækkaðar í heilum skrefum; stærri myndir birtast mjúklega í fullri upplausn (allt að 1920 sinnum 1200 fyrir aflæsingu og 960 sinnum 540 fyrir slökkvun). `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notuð. Á Apple Silicon Mac tölvum heldur lykilorðsskjár drifsins sjálfgefnu útliti Omarchy, hvaða þema sem er.

### Ræsihljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` sem er um það bil tvær sekúndur við rót þemans; allt lengra en tvær og hálf sekúnda er klippt af. Ræsihljóð eru slökkt þar til þú kveikir á þeim undir _Appearance > Sounds > Startup_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Tákn, bendlar, skjávari og letur

Þema getur gengið lengra en litir og haft sitt eigið af hverju þessara. Þau birtast á meðan þemað þitt er virkt, og það sem fólk hafði valið sjálft kemur aftur með næsta þema:

- `icons/` geymir forritatákn, sett upp eins og [táknasetti](39-themes.md).
- `cursors/` geymir músabendla, sett upp eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem spilast í lykkju, eða `screensaver.frag` shader fyrir skjákortið að teikna.
- `fonts/` geymir letur fyrir stikuna, valmyndirnar og tilkynningarnar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir þema með `theme.toml`, sem geymir allt þemað og tekur sæti `colors.toml`. Útstöðin heldur letrinu sem fólk valdi, nema `theme.toml` hafi `font` undir `[terminal]`.

### Að þema forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þema það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingaskránni sem hún býr til auk `.tpl` endingar, og skrifaðu stillingarnar með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og restinni af litapallettunni sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Í þeirri möppu er að fullu útskýrð `alacritty.toml.tpl.sample` til að afrita úr. Hún telur upp allar breytur sem þú getur notað, auk breytivalanna `_strip` og `_rgb` fyrir forrit sem vilja liti sína án `#` eða sem tugabrota RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy hefur sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemað.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy valmyndinni (`Super + Space`) með þeirri URL.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem aðeins `[themename]` í þemavalmyndinni eftir uppsetningu. Þetta `[themename]` verður heiti möppu þemans, svo reglur gilda um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástöfum er breytt í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki úr enska stafrófinu, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur fengið þemað þitt bætt við [síðu aukapemanna](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema getur innihaldið

Að setja upp þema einhvers annars á að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið hvað sem þú vilt. Þetta er þín vél og þín skrá, og Omarchy beitir öllu því.
- **Þema sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem snýr að litum, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Hvað er fjarlægt úr uppsettu þema, og hvers vegna:

| Skrá | Hvers vegna henni er sleppt |
| --- | --- |
| Sérhver `.lua` skrá | `hyprland.lua` þema er Lua sem samsettirinn þinn keyrir við innskráningu |
| Stillingaskrár útstöðvarinnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stillingaskrá útstöðvar nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Hún nefnir VSCode viðbót sem á að setja upp |

Nema þemað hafi `theme.toml`, virkar allt annað enn nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar og öll tákn, bendlar, skjávari og letur eru geymd. Aðeins það sem var fjarlægt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú dreifir þema skaltu ekki byggja það í kringum þær skrár. Settu sama útlit í `theme.toml` í staðinn, og það virkar fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær að eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur geymt allt: litina, hversu gegnsæjar útstöðvarnar eru, uppsetningu glugganna, bil, horn, skugga, hreyfimyndir, titilstikur og myndaramma, stikuna, valmyndina og spjöldin, músabendana og merkið í About. Hún getur líka raðað stikunni, bryggjunni og táknunum á skjáborðinu, og þín koma aftur þegar þú skiptir yfir í annað þema. Þá sitja aðeins myndirnar við hlið hennar, og eldri skrárnar eru hunsaðar. Hún getur líka geymt ljósa og dökka útgáfu af þemanu:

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
