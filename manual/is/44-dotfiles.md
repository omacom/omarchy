# Stillingaskrár (Dotfiles)

Næstum allt í Omarchy er stillt í venjulegum textaskrám, og að breyta uppsetningunni þinni þýðir að breyta einni þeirra. Á Linux eru þær kallaðar dotfiles, því þær búa í földum möppum þar sem nöfnin byrja á punkti. Það eru tveir staðir sem þarf að þekkja:

- `~/.config` geymir skrárnar þínar, fyrir þínar breytingar. Uppfærslur láta þær í friði, nema í þeim sjaldgæfu tilvikum þegar uppfærsla þarf að endurstilla stillingu í upprunalegt horf, og þá er útgáfan þín geymd við hliðina á henni sem `.bak.<timestamp>` skrá.
- `/usr/share/omarchy` geymir sjálfgefin gildi Omarchy sjálfs. Ekki breyta þessum: þær tilheyra Omarchy pakkanum, svo breytingarnar þínar verða einfaldlega skrifaðar yfir við næstu uppfærslu. Til að breyta sjálfgefnu gildi skaltu í staðinn hnekkja gildi þess í `~/.config`.

Auðveldasta leiðin inn er Omarchy valmyndin (`Super + Space`): _Uppsetning > Lyklaborð > Flýtilyklar_, _Uppsetning > Inntak_ og _Uppsetning > Stillingar > [skrá]_ opna lykilstillingarnar í ritlinum þínum (Plain á nýjum uppsetningum, Neovim á vélum sem voru settar upp fyrir 4.6; breyttu því undir _Uppsetning > Sjálfgefið > Ritill_). Þegar þú breytir skrá á þennan hátt er allt sem þarf að endurræsa endurræst fyrir þig þegar þú lokar ritlinum.

### Lykilskrárnar

| Skrá                  | Tilgangur              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Aðalstillingaskrá Hyprland. Hleður inn sjálfgefnum gildum Omarchy ásamt yfirskrifunarskrám þínum hér að neðan. [Frekari upplýsingar um stillingar Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Flýtilyklarnir þínir og yfirskrifanir þínar á sjálfgefnu gildunum. |
| `~/.config/hypr/monitors.lua` | Skjáastillingar sem skjáaborðið nær ekki yfir, eins og snúningur, fleiri hamir eða að halda skjá slökktum. |
| `~/.config/hypr/input.lua` | Stjórnar lyklaborðsuppsetningunni þinni, músinni og snertiborðsstillingunum. |
| `~/.config/hypr/looknfeel.lua` | Stjórnar bilum, römmum, hreyfimyndum og öllu öðru útliti. |
| `~/.config/hypr/autostart.lua` | Stjórnar viðbótarferlum sem eru ræst með lotunni. |
| `~/.config/omarchy/shell.json` | Stjórnar Omarchy skelinni: staðsetningu stiku, uppsetningu og græjum, auk skjásælu, læsingar og tímastillinga fyrir aðgerðaleysi. |
| `~/.config/foot/foot.ini` | Stjórnar skjáherminum þínum (foot er sjálfgefinn). |
| `~/.XCompose` | Skilgreinir emoji með flýtiaðgangi og sjálfvirka útfyllingu fyrir nafn/tölvupóst. Gakktu úr skugga um að keyra `omarchy restart xcompose` eftir að þú gerir breytingar. |

Ef þú endar á að gera margar breytingar til að fínstilla þína eigin uppsetningu er góð hugmynd að taka öryggisafrit af öllum þessum dotfiles. [Stow er frábær leið til að gera það](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Endurstilling í sjálfgefin gildi

Ef þú klúðrar stillingunum þínum eru þrjú stig afturköllunar, frá vægu til róttæks:

| Hvað | Hvernig | Hvað það gerir |
| --- | --- | --- |
| Ein stilling | _Uppfærsla > Stillingar_ í Omarchy valmyndinni | Endurstillir stillinguna sem þú velur í sjálfgefið gildi Omarchy |
| Allar stillingar | `omarchy reinstall configs` | Endurstillir hverja stillingu í sjálfgefið gildi |
| Stillingar og pakkar | `omarchy reinstall` | Endursetur alla sjálfgefna Omarchy pakka, setur þig á stable rásina (edge á Apple Silicon), niðurfærir alla pakka sem eru of nýir og endurstillir allar stillingaskrárnar |

Allar þrjár skrifa yfir þínar eigin breytingar á stillingunum sem þær endurstilla, svo afritaðu allt sem þú vilt halda fyrst.

Ef vandamálið kom frá uppfærslu frekar en þínum eigin breytingum skaltu í staðinn [fara til baka í skyndimynd](48-system-snapshots.md).

### Að breyta flýtilykli

Þú getur breytt næstum hverju sjálfgefnu gildi sem er úr `~/.config`, eins og sjálfgefnu flýtilyklunum. Breyttu `~/.config/hypr/bindings.lua` til að, segjum, skipta [Obsidian](https://obsidian.md/) út fyrir [Joplin](https://joplinapp.org/) (settu upp með `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjarlægir fyrirliggjandi bindingu áður en það bætir við staðgengli hennar. Það tekur sömu rök og `o.bind`, þar á meðal ræsingarhjálpartól og valkosti fyrir bindingar. Notaðu `o.bind` til að bæta við bindingu, eða `hl.unbind` til að fjarlægja eina án þess að setja aðra í staðinn.

### Að ræsa þín eigin forrit með lotunni

Ef þú vilt að eitthvað keyri í hvert sinn sem þú skráir þig inn, eins og samstillingarþjónn, spjallforrit eða þín eigin skrifta, skaltu setja það í `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Það ræsir skipunina sem hluta af lotunni, svo það er hreinsað almennilega upp þegar þú skráir þig út aftur.

### Að bæta við eigin útflutningsbreytum, föllum og samheitum í skelina

Omarchy fylgir fullt af þægilegum samheitum og hjálplegum föllum, en það er mjög algengt að vilja bæta við sínum eigin. Bættu samheitum, föllum og útflutningsbreytum við í `~/.bashrc`. Þessi skrá verður ekki skrifuð yfir við uppfærslur. Ef þú vilt breyta einhverjum af sjálfgefnum gildum Omarchy geturðu líka örugglega gert það hér.

### Að stilla umhverfisbreytur fyrir skjáborðið

Breytur sem allt skjáborðið á að sjá, ekki bara skjáhermirinn þinn, eiga heima í skrám undir `~/.config/uwsm/env.d/` (UWSM er lotustjórinn sem ræsir skjáborðið). Þessar skrár keyra áður en skjáborðið þitt ræsist, svo villa í skel í einni þeirra getur sent þig aftur á innskráningarskjáinn. Haltu virkum skjáhermi opnum á meðan þú breytir þeim. Til að gera yfirskrifun óvirka skaltu færa hana út úr `env.d`. Sjá [endurheimt innskráningar](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ef breyting kemur í veg fyrir innskráningu.

### Að bæta við eigin færslum í valmyndina

Hægt er að útvíkka Omarchy valmyndina (`Super + Space`) með þínum eigin röðum með því að breyta `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Færslur eru lyklaðar með punktakenndum auðkennum, og það er auðkennið sem staðsetur þær í trénu, svo `personal` birtist á rótarvalmyndinni og `personal.notes` birtist inni í henni:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Endurnotaðu fyrirliggjandi auðkenni og þú hnekkir þeirri röð í stað þess að bæta við nýrri. Skráin fylgir með öll tiltæk svæði skjöluð sem athugasemdir.

### Að keyra skriftur við kerfisatburði

Omarchy kveikir á krækjum við örfáar stundir, og þú getur hengt þínar eigin skriftur á þær. Þær búa í `~/.config/omarchy/hooks/<event>.d/`, ein mappa fyrir hvern atburð, og hver skrá þar inni sem endar ekki á `.sample` keyrir með bash, sem notandinn þinn, þegar atburðurinn gerist:

| Atburður | Hvenær hann keyrir |
| ----- | ------------ |
| `post-boot` | Rétt eftir að skjáborðið hefur ræst |
| `post-update` | Undir lok `omarchy update`, eftir pakka, færslur og endurræsingar þjónusta, áður en mise verkfæri eru uppfærð |
| `pre-refresh-pacman` | Eftir að `omarchy refresh pacman` endursamstillir pakkastillingarnar, áður en það uppfærir pakka; rásaskipti keyra hann í sama endurnýjunarskrefi |
| `theme-set` | Eftir þemabreytingu (nafn þema í `$1`) |
| `font-set` | Eftir leturbreytingu (nafn leturs í `$1`) |
| `battery-low` | Þegar rafhlaðan verður lág (prósenta í `$1`) |

Hver þessara mappa geymir þegar `.sample` skrá sem sýnir lögun krækjunnar. Slepptu `.sample` úr nafninu til að setja hana í vinnu. Til að setja upp skriftu sem þú hefur skrifað annars staðar skaltu nota `omarchy hook install post-boot ~/my-hook`, sem afritar hana inn og gerir hana keyranlega.

Tvær athugasemdir fyrir pakkakrækjur:

- `pre-refresh-pacman` er þar sem sérsniðnar pakkageymslur eða `IgnorePkg` línur eiga heima, þar sem hann keyrir fyrir pakkafærsluna.
- Krækja sem notar `sudo` mun ekki biðja um lykilorðið þitt aftur: `post-update` keyrir á meðan sudo heimild `omarchy update` er enn fersk, og `pre-refresh-pacman` keyrir rétt eftir að `omarchy refresh pacman` hefur sjálft notað sudo.

### Að hakka í Omarchy sjálft

Sjáðu til, þetta er tölvan þín. Þú getur gert hvað sem þú vilt við hana. En ef þú krefst þess að breyta innri skrám Omarchy skaltu ekki breyta `/usr/share/omarchy`. Skiptu í staðinn yfir á dev rásina í gegnum _Uppfærsla > Rás > Dev_. Það tengir Omarchy við git afrit af frumkóðanum í `~/omarchy`, sem þér er frjálst að breyta eins og þér sýnist. Enginn hér er að fara að segja þér hvað þú eigir að gera!
