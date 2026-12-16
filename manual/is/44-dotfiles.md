# Stillingaskrár (Dotfiles)

Næstum allt í Omarchy er stillt í venjulegum textaskrám, og að breyta uppsetningunni þinni þýðir að breyta einni þeirra. Á Linux eru þær kallaðar dotfiles, því þær búa í földum möppum þar sem nöfnin byrja á punkti. Það eru tveir staðir sem þarf að þekkja:

- `~/.config` geymir skrárnar þínar, fyrir þínar breytingar. Uppfærslur láta þær í friði, nema í þeim sjaldgæfu tilvikum þegar uppfærsla þarf að endurstilla stillingu í upprunalegt horf, og þá er útgáfan þín geymd við hliðina á henni sem `.bak.<timestamp>` skrá.
- `/usr/share/omarchy` geymir sjálfgefnar stillingar Omarchy. Ekki breyta þessum: þær tilheyra Omarchy pakkanum, svo breytingarnar þínar verða einfaldlega yfirskrifaðar við næstu uppfærslu. Til að breyta sjálfgefnu gildi skaltu yfirskrifa gildi þess í `~/.config` í staðinn.

Auðveldasta leiðin inn er Omarchy valmyndin (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ og _Setup > Config > [file]_ opna lykilstillingarnar í ritlinum þínum (Plain í nýjum uppsetningum, Neovim á vélum sem settar voru upp fyrir 4.6; breyttu því undir _Setup > Defaults > Editor_). Þegar þú breytir skrá á þennan hátt er allt sem þarf að endurræsa endurræst fyrir þig þegar þú lokar ritlinum.

### Lykilskrárnar

| Skrá | Tilgangur |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Aðalstillingaskrá Hyprland. Hleður sjálfgefnum stillingum Omarchy ásamt yfirskrifunarskránum þínum hér að neðan. [Frekari upplýsingar um Hyprland stillingar](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Eigin flýtilyklar þínir og yfirskrifanir á sjálfgefnum stillingum. |
| `~/.config/hypr/monitors.lua` | Skjástillingar sem skjástjórnborðið nær ekki yfir, eins og snúningur, aukahamir eða að hafa skjá slökktan. |
| `~/.config/hypr/input.lua` | Stjórnar lyklaborðsuppsetningunni þinni, músinni og snertifletinum. |
| `~/.config/hypr/looknfeel.lua` | Stjórnar bilum, römmum, hreyfimyndum og öðru útliti. |
| `~/.config/hypr/autostart.lua` | Stjórnar aukaferlum sem ræstir eru með setunni. |
| `~/.config/omarchy/shell.json` | Stjórnar Omarchy skelinni: staðsetningu stiku, uppsetningu og viðmótshlutum, auk skjáspara, læsingar og tímastillinga fyrir aðgerðaleysi. |
| `~/.config/foot/foot.ini` | Stjórnar útstöðinni þinni (foot er sjálfgefin). |
| `~/.XCompose` | Skilgreinir emoji með flýtiaðgangi hjá þér og sjálfvirka útfyllingu á nafni og netfangi. Gættu þess að keyra `omarchy restart xcompose` eftir að þú gerir breytingar. |

Ef þú endar á því að gera margar breytingar til að fínstilla þína eigin uppsetningu er góð hugmynd að taka öryggisafrit af öllum þessum dotfiles. [Stow er frábær leið til að gera það](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Að endurstilla í sjálfgefnar stillingar

Ef þú klúðrar stillingunum þínum eru þrjú stig til að taka til baka, frá vægu til róttæks:

| Hvað | Hvernig | Hvað það gerir |
| --- | --- | --- |
| Ein stilling | _Update > Config_ í Omarchy valmyndinni | Endurstillir stillinguna sem þú velur í sjálfgefna stillingu Omarchy |
| Allar stillingar | `omarchy reinstall configs` | Endurstillir allar stillingar í sjálfgefnar |
| Stillingar og pakkar | `omarchy reinstall` | Setur aftur upp alla sjálfgefna Omarchy pakka, setur þig á stable rásina (edge á Apple Silicon), niðurfærir alla pakka sem eru of nýir og endurstillir allar stillingaskrárnar |

Allar þrjár yfirskrifa eigin breytingar þínar á stillingunum sem þær endurstilla, svo afritaðu fyrst allt sem þú vilt halda.

Ef vandamálið kom frá uppfærslu frekar en eigin breytingum skaltu [fara til baka í skyndimynd](48-system-snapshots.md) í staðinn.

### Að breyta flýtilykli

Þú getur breytt næstum öllum sjálfgefnum stillingum úr `~/.config`, eins og sjálfgefnu flýtilyklunum. Breyttu `~/.config/hypr/bindings.lua` til að, segjum, skipta [Obsidian](https://obsidian.md/) út fyrir [Joplin](https://joplinapp.org/) (settu upp með `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjarlægir núverandi tengingu áður en það bætir við staðgenglinum. Það tekur sömu frumbreytur og `o.bind`, þar á meðal ræsingarhjálpara og valkosti fyrir tengingar. Notaðu `o.bind` til að bæta við tengingu, eða `hl.unbind` til að fjarlægja eina án þess að setja aðra í staðinn.

### Að ræsa eigin forrit með setunni

Ef þú vilt að eitthvað keyri í hvert sinn sem þú skráir þig inn, eins og samstillingarþjónn, spjallforrit eða þín eigin skrifta, skaltu setja það í `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Það ræsir skipunina sem hluta af setunni, svo það er hreinsað almennilega til þegar þú skráir þig út aftur.

### Að bæta við eigin útfluttum breytum, föllum og samheitum í skel

Omarchy fylgir fullt af þægilegum samheitum og gagnlegum föllum, en það er mjög algengt að vilja bæta við sínum eigin. Bættu samheitum, föllum og útfluttum breytum við í `~/.bashrc`. Þessi skrá verður ekki yfirskrifuð við uppfærslur. Ef þú vilt breyta einhverjum sjálfgefnum stillingum Omarchy geturðu líka gert það á öruggan hátt hér.

### Að stilla umhverfisbreytur fyrir skjáborðið

Breytur sem allt skjáborðið á að sjá, þar á meðal myndræn forrit, eiga heima í skrám undir `~/.config/uwsm/env.d/`. Setuhjálpari Omarchy les þessar Bash skrár áður en hann ræsir Hyprland. Hafðu virka útstöð opna á meðan þú breytir þeim. Til að slökkva á yfirskrifun skaltu færa hana út úr `env.d`. Sjá [endurheimt innskráningar](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ef breyting kemur í veg fyrir innskráningu.

### Að bæta við eigin færslum í valmynd

Hægt er að útvíkka Omarchy valmyndina (`Super + Space`) með þínum eigin röðum með því að breyta `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Færslur eru lyklaðar með punktakenndri auðkenni, og auðkennið er það sem staðsetur þær í trénu, svo `personal` birtist á rótarvalmyndinni og `personal.notes` birtist inni í henni:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Endurnotaðu núverandi auðkenni og þú yfirskrifar þá röð í stað þess að bæta við nýrri. Skráin fylgir með öll tiltæk svæði skjalfest sem athugasemdir.

### Að keyra skriftur við kerfisatburði

Omarchy kveikir á krækjum á nokkrum augnablikum, og þú getur hengt þínar eigin skriftur á þær. Þær búa í `~/.config/omarchy/hooks/<event>.d/`, ein mappa fyrir hvern atburð, og hver skrá þar inni sem endar ekki á `.sample` keyrir með bash, sem notandinn þinn, þegar atburðurinn gerist:

| Atburður | Hvenær hann keyrir |
| ----- | ------------ |
| `post-boot` | Rétt eftir að skjáborðið hefur ræst |
| `post-update` | Undir lok `omarchy update`, eftir pakka, færslur og endurræsingar á þjónustum, áður en mise verkfæri eru uppfærð |
| `pre-refresh-pacman` | Eftir að `omarchy refresh pacman` samstillir pakkastillingarnar aftur, áður en það uppfærir pakka; rásaskipti keyra það í sama endurnýjunarskrefi |
| `theme-set` | Eftir þemabreytingu (nafn þema í `$1`) |
| `font-set` | Eftir leturbreytingu (nafn leturs í `$1`) |
| `battery-low` | Þegar rafhlaðan verður lág (prósenta í `$1`) |

Hver þessara mappa geymir þegar `.sample` skrá sem sýnir lögun krækjunnar. Slepptu `.sample` úr nafninu til að setja hana í vinnu. Til að setja upp skriftu sem þú hefur skrifað annars staðar skaltu nota `omarchy hook install post-boot ~/my-hook`, sem afritar hana inn og gerir hana keyranlega.

Tvær athugasemdir fyrir pakkakrækjur:

- `pre-refresh-pacman` er þar sem sérsniðnar hugbúnaðarsafnir eða `IgnorePkg` línur eiga heima, þar sem það keyrir fyrir pakkafærsluna.
- Krækja sem notar `sudo` mun ekki biðja um lykilorðið þitt aftur: `post-update` keyrir á meðan sudo heimild `omarchy update` er enn fersk, og `pre-refresh-pacman` keyrir rétt eftir að `omarchy refresh pacman` hefur sjálft notað sudo.

### Að hakka í Omarchy sjálft

Sjáðu til, þetta er tölvan þín. Þú getur gert hvað sem þú vilt við hana. En ef þú krefst þess að breyta innri skrám Omarchy skaltu ekki breyta `/usr/share/omarchy`. Skiptu yfir á dev rásina í gegnum _Update > Channel > Dev_ í staðinn. Það tengir Omarchy við git afrit af frumkóðanum í `~/omarchy`, sem þér er frjálst að breyta eins og þér sýnist. Það er enginn hér til að segja þér hvað þú átt að gera!
