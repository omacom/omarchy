# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Kjarninn í því er ein litasKrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemastillar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmyndinni fyrir þemaval.

Það eru þrjár leiðir til að búa til eitt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ í spjaldinu fyrir umboðsmenn, opnaðu Theme Studio úr ræsiforritinu fyrir forrit, eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur að því. Skiptu því á milli glugga, valmyndarinnar og spjalda, og aðeins bakgrunnsins, breyttu hvaða lit eða bakgrunn sem er sjálfur, og ýttu á _Apply theme_ þegar þér líkar það. Veldu _Full theme_ til að fá eitt með öllu sem þema getur geymt: bjart og dökkt, gluggahorn, bil og rammar, hreyfingar, gegnsæjar útstöðvar, valmyndir, bendlar og lógó. _Add to this theme_ bætir við því sem þema vantar, svo einfalt þema getur vaxið síðar.
- **Í höndunum.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (skoðaðu í `/usr/share/omarchy/themes`), lagfærðu síðan að vild þinni.
- **Með Aether.** Innifalið Aether-forrit gerir þér kleift að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritarúðunni á `Super + Alt + Space`.

### Hvað colors.toml þemastillar

Aðalskráin sem þú þarft að lagfæra er `colors.toml`. Hún skilgreinir litasettið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu stikuna, valmynd, tilkynningar, OSD og læsiskjávann) og Hyprland
- Útstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, forritatáknin, innsláttaraðferðina og valið fyrir skjádeiling
- Baklýsingu lyklaborðsins
- Nokkur gervigreindartól (Claude, Pi, Hermes, T3 Code, Herdr)

### Bjartur hamur

Ef þú ert að búa til þema í björtum ham skaltu setja `mode = "light"` efst í `colors.toml` hjá þér. Þá verður það sjálfkrafa parað við bjartan ham fyrir öll forritin. (Það virkar líka að sleppa tómri skrá sem heitir `light.mode` í rót þemans þíns.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy-lógóið í `accent` lit þemans þíns á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það er ekkert auka sem þarf að fylgja þeim, en þema getur: `splash/unlock.png` kemur í stað lógósins, og `splash/shutdown.png` í stað táknsins á slökktunarskjánum. Litlar myndir allt að 320 sinnum 200 dílar eru meðhöndlaðar sem dílamyndlist og stækkaðar í heilum skrefum; stærri myndir birtast mjúklega í fullri upplausn (allt að 1920 sinnum 1200 fyrir aflæsingu og 960 sinnum 540 fyrir slökktun). Til að láta eina hreyfast skaltu bæta næstu römmum hennar við hliðina á henni sem `unlock-2.png`, `unlock-3.png` og svo framvegis (eða `shutdown-2.png`), allt að 16 af sömu stærð: aflæsingarmyndin spilast á meðan drifið aflæsist, og slökktunarmyndin þar til slökkt er á vélinni. `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notuð. Á Apple Silicon Mac-tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy hvað sem þemað er.

### Ræsingarhljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` sem er um það bil tvær sekúndur við rót þemans þíns; allt fram yfir tvær og hálfa sekúndu er klippt af. Slökkt er á ræsingarhljóðum þar til þú kveikir á þeim undir _Appearance > Sounds > Startup_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Tákn, bendlar, skjávari og letur

Þema getur gengið lengra en litir og komið með sitt eigið af hverju. Þau birtast á meðan þemað þitt er á, og það sem fólk hafði valið sjálft kemur til baka með því næsta:

- `icons/` geymir forritatákn, lögð út eins og [táknasett](39-themes.md). Til að nota sett sem Omarchy hefur þegar skaltu nefna það í `theme.toml` í staðinn: `name = "Cutout"` undir `[icons]`. Með báðum fara táknin þín yfir það sett.
- `cursors/` geymir músarbendla, lagða út eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem spilast í lykkju, eða `screensaver.frag` skyggni sem skjákortið teiknar.
- `fonts/` geymir letur fyrir stikuna, valmyndir og tilkynningar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir eitt með `theme.toml`, sem geymir allt þemað og kemur í stað `colors.toml`. Útstöðin heldur letrinu sem fólk valdi, nema `theme.toml` hafi `font` undir `[terminal]`.

### Að þemastilla forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan geturðu kennt Omarchy að þemastilla það sjálfur með sniðmáti. Slepptu skrá í `~/.config/omarchy/themed/` sem er nefnd eftir stillingunni sem hún býr til auk `.tpl` endingar, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og með `{{ color15 }}`, og restinni af litapallettunni sem staðgenglum. Í hvert skipti sem þú skiptir um þemu er skráin endurgerð með litum þess þema.

Það er ítarlega útskýrð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita frá. Hún listar hverja breytu sem þú getur notað, auk `_strip` og `_rgb` breytanna fyrir forrit sem vilja liti sína án `#` eða sem aukastafa RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy hefur sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemastillt.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy-valmyndinni (`Super + Space`) með þeirri vefslóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem bara `[themename]` í valmyndinni fyrir þemaval eftir uppsetningu. Það `[themename]` verður nafn á möppu þemans, svo það gilda reglur um það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru breyttir í lágstafi fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki enskur, er hafnað við uppsetningu.

Svo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp án vandræða.

Þú getur fengið þemað þitt bætt við [síðuna með aukaþemum](https://omarchy.org/themes/) með því að senda pull request til [omarchy-site geymslunnar](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema getur innihaldið

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Svo meðhöndlar Omarchy þessar tvær tegundir þema á mismunandi hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið hvað sem þú vilt. Þetta er vél þín og skrá þín, og Omarchy beitir öllu því.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Hverju er sleppt úr uppsettu þema, og hvers vegna:

| Skrá | Hvers vegna henni er sleppt |
| --- | --- |
| Öll `.lua` skrá | `hyprland.lua` þema er Lua sem samsetjarinn þinn keyrir við innskráningu |
| Stillingar útstöðvarinnar (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling útstöðvar nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Það nefnir VSCode-viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað enn nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar og öll tákn, bendlar, skjávari og letur eru geymd. Aðeins það sem var sleppt er endurgert úr `colors.toml` á vélinni þinni. Svo ef þú ert að dreifa þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn, og þau virka fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur geymt allt: litina, hversu gegnsæjar útstöðvar eru, uppsetningu glugganna, bil, horn, skugga, hreyfingar, titilstikur og myndaramma, stikuna, valmynd og spjöld, músarbendlana og lógóið í About. Það getur líka raðað stikunni, dokkunni og táknunum á skjáborðinu, og þín koma til baka þegar þú skiptir yfir í annað þema. Þá sitja aðeins myndirnar við hliðina á því, og eldri skrám er hunsað. Það getur líka geymt bjarta og dökka útgáfu af þemanu:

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

Skiptu á milli þeirra með `omarchy theme mode light` og `omarchy theme mode dark`. [Sérhver stilling er listuð hér](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
