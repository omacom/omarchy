# Stillingarskrár (Dotfiles)

Næstum allt í Omarchy er stillt í venjulegum textaskrám, og til að breyta uppsetningunni þinni þarftu að breyta einni þeirra. Á Linux eru þetta kallaðar dotfiles, vegna þess að þær búa í földum möppum sem heita eitthvað sem byrjar á punkti. Það eru tveir staðir sem þarf að þekkja:

- `~/.config` geymir skrárnar þínar, fyrir breytingarnar þínar. Uppfærslur láta þær í friði, nema í þeim sjaldgæfu tilfellum þegar uppfærsla þarf að endurheimta stillingu í upprunalegt horf, og þá er útgáfan þín geymd við hliðina á henni sem `.bak.<timestamp>` skrá.
- `/usr/share/omarchy` geymir staðalstillingar Omarchy sjálfs. Ekki breyta þessum: þær tilheyra Omarchy pakkanum, svo breytingarnar þínar verða einfaldlega yfirskrifaðar í næstu uppfærslu. Til að breyta staðalstillingu skaltu í staðinn yfirskrifa gildi hennar í `~/.config`.

Auðveldasta leiðin inn er Omarchy valmyndin (`Super + Space`): _Uppsetning > Lyklaborð > Lyklabindingar_, _Uppsetning > Vélbúnaður > Inntak_ og _Uppsetning > Stillingar > [file]_ opna lykilstillingarnar í ritlinum þínum (Plain í nýjum uppsetningum, Neovim í vélum sem voru settar upp fyrir 4.6; breyttu því undir _Uppsetning > Staðalstillingar > Ritill_). Þegar þú breytir skrá á þennan hátt er allt sem þarf að endurræsa endurræst fyrir þig þegar þú lokar ritlinum.

### Lykilskrárnar

| Skrá                  | Tilgangur              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Aðalstilling Hyprland. Hleður inn staðalstillingum Omarchy auk yfirskriftarskránna þinna hér að neðan. [Frekari upplýsingar um Hyprland stillingar](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Þínir eigin flýtilyklar og yfirskriftir á staðalstillingunum. |
| `~/.config/hypr/monitors.lua` | Skjástillingar sem skjáborðið nær ekki yfir, eins og snúningur, aukahamir eða að hafa skjá slökktan. |
| `~/.config/hypr/input.lua` | Stjórnar lyklaborðsuppsetningu þinni, mús og snertiflata. |
| `~/.config/hypr/looknfeel.lua` | Stjórnar bilum, römmum, hreyfimyndum og öllu öðru útliti. |
| `~/.config/hypr/autostart.lua` | Stjórnar aukaferlum sem ræstir eru með setunni. |
| `~/.config/omarchy/shell.json` | Stjórnar Omarchy skelinni: staðsetningu stiku, uppsetningu og græjum, auk skjásævis, læsingar og tímastillinga fyrir aðgerðaleysi. |
| `~/.config/foot/foot.ini` | Stjórnar útstöðinni þinni (foot er sjálfgefin). |
| `~/.XCompose` | Skilgreinir flýtiaðgang þinn að emoji og sjálfvirka útfyllingu á nafni/netfangi. Gakktu úr skugga um að keyra `omarchy restart xcompose` eftir að þú gerir breytingar. |

Ef þú endar með að gera margar breytingar til að fínstilla þína eigin uppsetningu er góð hugmynd að taka afrit af öllum þessum dotfiles. [Stow er frábær leið til þess](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Að endurstilla í staðalstillingar

Ef þú klúðrar stillingunum þínum eru þrjú stig afturköllunar, frá vægu til róttæks:

| Hvað | Hvernig | Hvað það gerir |
| --- | --- | --- |
| Ein stilling | _Uppfærsla > Stillingar_ í Omarchy valmyndinni | Endurstillir stillinguna sem þú velur í staðalstillingu Omarchy |
| Allar stillingar | `omarchy reinstall configs` | Endurstillir allar stillingar í staðalstillingu |
| Stillingar og pakkar | `omarchy reinstall` | Setur aftur upp alla sjálfgefna Omarchy pakka, setur þig á stable rásina (edge á Apple Silicon), niðurfærir alla pakka sem eru of nýir og endurstillir allar stillingarskrárnar |

Allt þrennt yfirskrifar þínar eigin breytingar á stillingunum sem það endurstillir, svo afritaðu allt sem þú vilt halda áður.

Ef vandamálið kom frá uppfærslu frekar en þínum eigin breytingum skaltu [fara aftur í skyndimynd](48-system-snapshots.md) í staðinn.

### Að breyta flýtilykli

Þú getur breytt næstum öllum staðalstillingum frá `~/.config`, eins og sjálfgefnu flýtilyklunum. Breyttu `~/.config/hypr/bindings.lua` til að, segjum, skipta [Obsidian](https://obsidian.md/) út fyrir [Joplin](https://joplinapp.org/) (settu upp með `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjarlægir fyrirliggjandi bindingu áður en það bætir við staðgenglinum. Það tekur sömu röksemdir og `o.bind`, þar á meðal ræsingarhjálpartól og valkosti fyrir bindingar. Notaðu `o.bind` til að bæta við bindingu, eða `hl.unbind` til að fjarlægja eina án þess að skipta henni út.

### Að ræsa þín eigin forrit með setunni

Ef þú vilt að eitthvað keyri í hvert sinn sem þú skráir þig inn, eins og samstillingarþjónn, spjallforrit eða þitt eigið forskrift, settu það í `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Það ræsir skipunina sem hluta af setunni, svo það er hreinsað almennilega til þegar þú skráir þig út aftur.

### Að bæta við þínum eigin útflutningi úr skel, föllum og aliasum

Omarchy kemur með fullt af þægilegum aliasum og gagnlegum föllum, en það er mjög algengt að vilja bæta við sínum eigin. Bættu aliasum, föllum og útflutningi við í `~/.bashrc`. Þessi skrá verður ekki yfirskrifuð í uppfærslum. Ef þú vilt breyta einhverjum af staðalstillingum Omarchy geturðu líka gert það á öruggan hátt hér.

### Að stilla umhverfisbreytur fyrir skjáborðið

Breytur sem allt skjáborðið ætti að sjá, þar á meðal grafísk forrit, eiga heima í skrám undir `~/.config/uwsm/env.d/`. Hjálpartól Omarchy fyrir setur les þessar Bash skrár áður en Hyprland er ræst. Hafðu virka útstöð opna á meðan þú breytir þeim. Til að slökkva á yfirskrift skaltu færa hana út úr `env.d`. Sjá [endurheimt innskráningar](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ef breyting kemur í veg fyrir innskráningu.

### Að bæta við þínum eigin valmyndarfærslum

Hægt er að stækka Omarchy valmyndina (`Super + Space`) með þínum eigin röðum með því að breyta `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Færslur eru lyklaðar með punktakenndri auðkenni, og það er auðkennið sem staðsetur þær í trénu, svo `personal` birtist í rótarvalmyndinni og `personal.notes` birtist inni í henni:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Endurnotaðu fyrirliggjandi auðkenni og þú yfirskrifar þá röð í stað þess að bæta við nýrri. Skráin kemur með öll tiltæk svæði skjalfest sem athugasemdir.

### Að keyra forskriftir við kerfisatburði

Omarchy kveikir á krókum á nokkrum augnablikum, og þú getur hengt þínar eigin forskriftir á þá. Þeir búa í `~/.config/omarchy/hooks/<event>.d/`, ein mappa fyrir hvern atburð, og hver skrá þar inni sem endar ekki á `.sample` keyrir með bash, sem notandinn þinn, þegar atburðurinn gerist:

| Atburður | Hvenær hann keyrir |
| ----- | ------------ |
| `post-boot` | Strax eftir að skjáborðið hefur ræst |
| `post-update` | Undir lok `omarchy update`, eftir pakka, flutninga og endurræsingar á þjónustu, áður en mise verkfæri eru uppfærð |
| `pre-refresh-pacman` | Eftir að `omarchy refresh pacman` samstillir pakkastillingarnar aftur, áður en það uppfærir pakka; rásaskipti keyra það á sama endurnýjunarskrefi |
| `theme-set` | Eftir þemabreytingu (þemanafn í `$1`) |
| `font-set` | Eftir leturbreytingu (leturheiti í `$1`) |
| `battery-low` | Þegar rafhlaðan verður lág (prósentutala í `$1`) |

Hver þessara mappa geymir þegar `.sample` skrá sem sýnir lögun króks. Fjarlægðu `.sample` úr nafninu til að setja hann í vinnu. Til að setja upp forskrift sem þú hefur skrifað annars staðar skaltu nota `omarchy hook install post-boot ~/my-hook`, sem afritar hana inn og gerir hana keyranlega.

Tvær athugasemdir fyrir pakkakrókana:

- `pre-refresh-pacman` er þar sem sérsniðnar hugbúnaðarsafnir eða `IgnorePkg` línur eiga heima, þar sem hann keyrir áður en pakkafærslan fer fram.
- Krókur sem notar `sudo` mun ekki biðja um lykilorðið þitt aftur: `post-update` keyrir á meðan sudo heimild `omarchy update` er enn fersk, og `pre-refresh-pacman` keyrir strax eftir að `omarchy refresh pacman` hefur sjálft notað sudo.

### Að hakka Omarchy sjálft

Sjáðu, þetta er þín tölva. Þú getur gert hvað sem þú vilt við hana. En ef þú krefst þess að breyta innri skrám Omarchy skaltu ekki breyta `/usr/share/omarchy`. Skiptu í staðinn yfir á dev rásina í gegnum _Uppfærsla > Rás > Dev_. Það tengir Omarchy við git útgáfu af frumkóðanum í `~/omarchy`, sem þú mátt breyta eins og þér sýnist. Það er enginn hér til að segja þér hvað þú eigir að gera!
