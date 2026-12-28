# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Kjarni þess er ein litasía, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastýrir. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemaval.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ í umboðsmannaspjaldinu, opnaðu Theme Studio úr forritaræsinum, eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin, og aftur til að sjá aðeins bakgrunnsmyndina, breyttu hvaða lit eða bakgrunnsmynd sem er sjálfur og ýttu á _Apply theme_ þegar þú ert sáttur við það. Hakaðu við _A full theme_ til að fá þema með öllu sem þema getur geymt: ljóst og dökkt, gluggahorn, bil og rammar, hreyfingar, gegnsæjar útstöðvar, valmyndir, bendla og merki. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`), og fínstilltu svo eftir þínum smekk.
- **Með Aether.** Meðfylgjandi forritið Aether gerir þér kleift að búa til nýtt þema í yndislegu GUI til að leika þér með liti og leita að bakgrunnsefni. Ræstu það úr forritaristinu með `Super + Alt + Space`.

### Hvað colors.toml þemastýrir

Aðalskráin sem þú þarft að fínstilla er `colors.toml`. Hún skilgreinir litavalið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy skelina (efri stikuna, valmyndina, tilkynningar, OSD og læsiskjáinn) og Hyprland
- Útstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium vafra
- Neovim, Helix, VSCode og Obsidian
- Qt forrit, forritatáknmyndirnar, innsláttaraðferðina og valgluggann fyrir skjádeilingu
- Baklýsingu lyklaborðsins
- Nokkur AI verkfæri (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú ert að búa til þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` skrána þína. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy merkið í `accent` lit þemans þíns á `background` þess, með lykilorðsreitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það er ekkert auka sem þarf að fylgja þeim, en þema getur það: `splash/unlock.png` tekur sæti merkisins, og `splash/shutdown.png` tekur sæti táknmyndar slökkviskjásins. Teiknaðu þær sem pixlalist allt að 320 sinnum 200 pixla og 16 lita. Stærri myndir eru minnkaðar niður í það. `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notuð. Á Apple Silicon Mac tölvum heldur lykilorðsskjár drifsins sjálfgefnu útliti Omarchy, sama hvaða þema er notað.

### Upphafshljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` á um það bil tvær sekúndur við rót þemans þíns; allt sem er lengra en tvær og hálf sekúnda er skorið af. Upphafshljóð eru slökkt þar til þú kveikir á þeim undir _Appearance > Sounds > Startup_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Táknmyndir, bendlar, skjáhvíla og letur

Þema getur gengið lengra en litir og haft sitt eigið af hverju þessara. Þau birtast á meðan þemað þitt er á, og það sem fólk hafði valið sjálft kemur til baka með því næsta:

- `icons/` geymir forritatáknmyndir, í uppsetningu eins og [táknmyndasett](39-themes.md).
- `cursors/` geymir músarbendla, í uppsetningu eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem spilast í lykkju, eða `screensaver.frag` skyggni fyrir skjákortið að teikna.
- `fonts/` geymir letur fyrir stikuna, valmyndir og tilkynningar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir þema með `theme.toml`, sem geymir allt þemað og kemur í stað `colors.toml`. Útstöðin heldur letrinu sem fólk valdi, nema `theme.toml` hafi `font` undir `[terminal]`.

### Að þemastýra forritum sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastýra því sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til auk endingarinnar `.tpl`, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og afganginum af litavalinu sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin endurgerð með litum þess þema.

Það er fullkomlega útlistað `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Það listar allar breytur sem þú getur notað, auk breytanna `_strip` og `_rgb` fyrir forrit sem vilja liti sína án `#` eða sem tugabrota RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy á sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastýrt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git netþjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy valmyndinni (`Super + Space`) með þeirri URL slóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem bara `[themename]` í valmyndinni fyrir þemaval eftir uppsetningu. Þetta `[themename]` verður nafn möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Afgangurinn má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lágstafaðir fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema getur innihaldið

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo Omarchy meðhöndlar þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið það sem þér sýnist. Þetta er þín vél og þín skrá, og Omarchy notar allt af því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er á litinn, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Því sem er sleppt úr uppsettu þema, og hvers vegna:

| Skrá | Hvers vegna henni er sleppt |
| --- | --- |
| Hvaða `.lua` skrá sem er | `hyprland.lua` þema er Lua sem samsetningarforritið þitt keyrir við innskráningu |
| Útstöðvarstillingarnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Útstöðvarstilling nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Það nefnir VSCode viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað enn nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar, og allar táknmyndir, bendlar, skjáhvíla og letur eru geymd. Aðeins það sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlitið í `theme.toml` í staðinn, og þau virka fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur geymt allt: litina, hversu gegnsæjar útstöðvar eru, uppsetningu glugganna, bil, horn, skugga, hreyfingar, titilstikur og myndaramma, stikuna, valmynd og spjöld, músarbendlana og merkið í About. Það getur líka raðað stikunni, bryggjunni og táknmyndunum á skjáborðinu, og þínar eru til baka þegar þú skiptir yfir í annað þema. Þá sitja aðeins myndirnar við hliðina á því, og eldri skrárnar eru hunsaðar. Það getur líka geymt ljósa og dökka útgáfu af þemanu:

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

Skiptu á milli þeirra með `omarchy theme mode light` og `omarchy theme mode dark`. [Sérhver stilling er skráð hér](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
