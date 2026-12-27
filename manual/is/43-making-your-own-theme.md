# Að búa til þitt eigið þema

Þema er mappa í `~/.config/omarchy/themes`. Kjarninn er ein litaskrá, `colors.toml`, sem Omarchy breytir í samsvarandi stillingar fyrir hvert forrit sem það þemar. Svo lengi sem þemað þitt er inni í þeirri möppu er það með í valmynd þema.

Það eru þrjár leiðir til að búa til slíkt:

- **Með umboðsmanni.** Veldu _Vibe Studios > Theme_ á spjaldinu fyrir umboðsmenn, opnaðu Theme Studio úr forritaræsinum, eða keyrðu `omarchy studio theme`, og lýstu útliti, stemningu eða stað. Theme Studio teiknar þemað sem skjáborð á meðan umboðsmaðurinn þinn vinnur í því. Smelltu á skjáborðið til að sjá valmyndina og spjöldin, og aftur til að sjá aðeins veggfóðrið, breyttu hvaða lit eða veggfóðri sem er sjálfur, og ýttu á _Apply theme_ þegar þér líkar það. Hakaðu við _A full theme_ til að fá þema með öllu sem þema getur geymt: ljósu og dökku, gluggahornum, bilum og röndum, hreyfimyndum, gegnsæjum útstöðvum, valmyndum, bendilum og merkjum. _In this theme_ sýnir hvað þema hefur og bætir við því sem það vantar, þannig að einfalt þema getur vaxið síðar.
- **Handvirkt.** Afritaðu eitt af þemunum sem þegar eru til sem grunn (leitaðu í `/usr/share/omarchy/themes`), lagfærðu það svo að vild.
- **Með Aether.** Innifalið Aether-forrit gerir þér kleift að búa til nýtt þema með yndislegu GUI til að leika þér með liti og leita að bakgrunnum. Ræstu það úr forritayfirlitinu með `Super + Alt + Space`.

### Hvað colors.toml þemar

Aðalskráin sem þú þarft að lagfæra er `colors.toml`. Hún skilgreinir litavalið sem er notað til að búa til stillingar fyrir:

- Alla Omarchy-skelina (efstu stiku, valmynd, tilkynningar, OSD og læsiskjá) og Hyprland
- Útstöðina (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og aðra Chromium-vafra
- Neovim, Helix, VSCode og Obsidian
- Qt-forrit, táknmyndir forrita, innsláttaraðferðina og veljarann fyrir skjádeilingu
- Baklýsingu lyklaborðsins
- Nokkur AI-tól (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljós hamur

Ef þú gerir þema í ljósum ham skaltu setja `mode = "light"` efst í `colors.toml` þína. Þá verður það sjálfkrafa parað við ljósan ham fyrir öll forritin. (Það virkar líka að setja tóma skrá sem heitir `light.mode` í rót þemans.)

### Ræsi- og innskráningarskjáir

Skjárinn sem biður um lykilorð drifsins við ræsingu, og innskráningarskjárinn, teikna Omarchy-merkið í `accent`-lit þemans á `background` þess, með lykilorðareitinn í `foreground` þess og `red` fyrir rangt lykilorð. Það þarf ekkert aukalega að senda með fyrir þá, en þema getur: `splash/unlock.png` tekur sæti merkisins, og `splash/shutdown.png` sæti táknsins á slökkvunarskjánum. Teiknaðu þær sem pixlalist, allt að 320 sinnum 200 pixlar og 16 litir. Stærri myndir eru minnkaðar niður í það. `unlock.png` eða `preview-unlock.png` við hliðina á `colors.toml` er ekki notað. Á Apple Silicon Mac-tölvum heldur lykilorðaskjár drifsins sjálfgefnu útliti Omarchy, sama hvert þemað er.

### Ræsihljóð

Þema getur heilsað þér með hljóði þegar þú skráir þig inn. Bættu `startup.mp3`, `startup.ogg` eða `startup.wav` upp á um tvær sekúndur við rót þemans; allt fram yfir tvær og hálfa sekúndu er skorið af. Ræsihljóð eru slökkt þar til þú kveikir á þeim undir _Appearance > Sounds > Startup_, sem spilar líka hljóð núverandi þema svo þú getir heyrt það. Til að heyra það aftur skaltu keyra `omarchy theme startup sound play`.

### Táknmyndir, bendilar, skjávari og letur

Þema getur gengið lengra en litir og haft sitt eigið af hverju þessara. Þau sjást á meðan þemað þitt er virkt, og það sem fólk hafði valið sjálft kemur til baka með næsta þema:

- `icons/` geymir táknmyndir forrita, lagðar út eins og [táknmyndasett](39-themes.md).
- `cursors/` geymir músarbendla, lagða út eins og bendlasett.
- `screensaver/` geymir `screensaver.mp4` sem fer í lykkju, eða `screensaver.frag` shader fyrir skjákortið að teikna.
- `fonts/` geymir letur fyrir stikuna, valmyndirnar og tilkynningarnar. `family`, nafn letursins, og `file`, skrá þess í möppunni, velja eitt: undir `[font]` í `shell.toml` fyrir þema með `colors.toml`, eða undir `[shell.font]` fyrir þema með `theme.toml`, sem geymir allt þemað og tekur sæti `colors.toml`. Útstöðin heldur letrinu sem fólk valdi.

### Að þema forrit sem Omarchy nær ekki yfir

Ef þú notar forrit sem er ekki á listanum hér að ofan getur þú kennt Omarchy að þema það sjálfur með sniðmáti. Settu skrá í `~/.config/omarchy/themed/` sem heitir eftir stillingunni sem hún býr til plús endinguna `.tpl`, og skrifaðu stillinguna með `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og með `{{ color15 }}`, og restinni af litavalinu sem staðgenglum. Í hvert skipti sem þú skiptir um þema er skráin búin til að nýju með litum þess þema.

Það er fullkomlega útskýrð `alacritty.toml.tpl.sample` í þeirri möppu til að afrita úr. Hún telur upp hverja breytu sem þú getur notað, plús breytana `_strip` og `_rgb` fyrir forrit sem vilja liti sína án `#` eða sem aukastafa RGB. Sniðmátin þín hafa forgang fram yfir þau sem Omarchy á sjálft, svo þú getur líka notað þetta til að hnekkja því hvernig innbyggt forrit er þemað.

### Að dreifa þemanu þínu

Til að deila þemanu þínu skaltu setja það á opinberan git-þjón, eins og GitHub. Þá getur fólk sett það upp með _Appearance > Theme > Install_ í Omarchy-valmyndinni (`Super + Space`) með þeirri URL-slóð.

Nefndu geymsluna `omarchy-[themename]-theme`, og þemað birtist rétt sem bara `[themename]` í valmynd þema eftir uppsetningu. Þetta `[themename]` verður heiti möppu þemans, svo það eru reglur fyrir það:

- Það verður að byrja á bókstaf, tölustaf eða undirstriki.
- Restin má innihalda bókstafi, tölustafi, `.`, `_`, `+` og `-`.
- Hástafir eru lágstafaðir fyrir þig.
- Öllu öðru, eins og bili, gæsalöpp eða staf sem er ekki á ensku, er hafnað við uppsetningu.

Þannig að `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` setjast öll upp vandræðalaust.

Þú getur látið bæta þemanu þínu við [síðuna með aukalþemum](https://omarchy.org/themes/) með því að senda pull request í [omarchy-site geymsluna](https://github.com/omacom-io/omarchy-site).

### Hvað uppsett þema má innihalda

Að setja upp þema einhvers annars ætti að breyta því hvernig skjáborðið þitt lítur út, aldrei því hvað það keyrir. Því fer Omarchy með þessar tvær tegundir þema á ólíkan hátt:

- **Þema sem þú skrifar sjálfur** í `~/.config/omarchy/themes` getur innihaldið það sem þér sýnist. Þetta er þín vél og þín skrá, og Omarchy notar allt saman.
- **Þema sem er sett upp úr geymslu einhvers annars** með `omarchy theme install` heldur öllu sem er litur, og missir þær fáu skrár sem myndu keyra kóða á vélinni þinni.

Því sem er sleppt úr uppsettu þema, og af hverju:

| Skrá | Af hverju henni er sleppt |
| --- | --- |
| Sérhver `.lua` skrá | `hyprland.lua` þema er Lua sem samsettari þinn keyrir við innskráningu |
| Stillingar útstöðva (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Stilling útstöðvar nefnir forritið sem útstöðin þín ræsir |
| `vscode.json` | Hún nefnir VSCode-viðbót sem á að setja upp |

Nema þemað hafi `theme.toml` virkar allt annað áfram nákvæmlega eins og höfundur þemans skrifaði það: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnarnir, forskoðanirnar og allar táknmyndir, bendilar, skjávari og letur haldast. Aðeins það sem var sleppt er búið til að nýju úr `colors.toml` á vélinni þinni. Svo ef þú dreifir þema skaltu ekki byggja það í kringum þessar skrár. Settu sama útlit í `theme.toml` í staðinn, og það virkar fyrir alla sem setja það upp.

Omarchy greinir tegundirnar tvær í sundur eftir því hvort þemað hefur sína eigin git-geymslu inni í sér, sem er það sem `omarchy theme install` skilur eftir þegar það klónar.

## Ein skrá fyrir allt þemað

`theme.toml` getur geymt allt: litina, hversu gegnsæjar útstöðvar eru, uppsetningu glugganna, bil, horn, skugga og hreyfimyndir, stikuna, valmyndina og spjöldin, músarbendlana og merkið í About. Þá sitja aðeins myndirnar við hliðina á því, og eldri skrárnar eru hunsaðar. Það getur líka geymt ljósa og dökka útgáfu af þemanu:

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

Skiptu á milli þeirra með `omarchy theme mode light` og `omarchy theme mode dark`. [Sérhver stilling er talin upp hér](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
