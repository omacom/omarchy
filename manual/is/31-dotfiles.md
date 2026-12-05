# Punktaskrár

Omarchy er aðallega stillt í gegnum svokallaðar punktaskrár sem búa í `~/.config`. Þær teljast þínar skrár fyrir þínar breytingar. Skrárnar sem búa í `/usr/share/omarchy` tilheyra Omarchy sjálfu og þú ættir ekki að vera að fikta í þeim. Ef þú þarft að breyta einhverju í `/usr/share/omarchy` ættir þú að skrifa yfir gildið í `~/.config` í staðinn.

Helstu stillingarnar er hægt að breyta beint úr Omarchy-valmyndinni (`Super + Space`), eins og _Uppsetning > Lyklaborð > Lyklabindingar_, _Uppsetning > Inntak_ og _Uppsetning > Stillingar > [file]_. Þegar þú gerir það á þennan hátt verður allt sem þarf að endurræsa eftir breytingar á stillingum endurræst sjálfkrafa eftir að þú lokar ritlinum (Plain í nýjum uppsetningum, Neovim á vélum sem voru settar upp fyrir 4.6; breyttu því í _Uppsetning > Sjálfgefið > Ritill_).

Hér er listi yfir helstu skrárnar í `~/.config` og hvað þær stjórna:

| Skrá | Tilgangur |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Aðalstilling Hyprland. Hleður inn sjálfgefnum Omarchy-stillingum ásamt yfirskrifunarskrám þínum hér að neðan. [Frekari upplýsingar um Hyprland-stillingar](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Þínar eigin lyklabindingar og yfirskrifanir á sjálfgefnu stillingunum. |
| `~/.config/hypr/monitors.lua` | Skjástillingar sem skjástjórnborðið nær ekki yfir, eins og snúningur, auka hamir eða að halda skjá slökktum. |
| `~/.config/hypr/input.lua` | Stjórnar lyklaborðsuppsetningu þinni, mús og snertifleti. |
| `~/.config/hypr/looknfeel.lua` | Stjórnar bilum, römmum, hreyfimyndum og öllu öðru útliti. |
| `~/.config/hypr/autostart.lua` | Stjórnar aukaforritum sem ræst eru með setunni. |
| `~/.config/omarchy/shell.json` | Stjórnar Omarchy-skelinni: stöðu stiku, uppsetningu og græjum, auk skjáhlífar, læsingar og tímastillinga fyrir aðgerðaleysi. |
| `~/.config/foot/foot.ini` | Stjórnar útstöðinni þinni (foot er sjálfgefin). |
| `~/.XCompose` | Skilgreinir snöggan aðgang þinn að tjáknum og sjálfvirka útfyllingu á nafni/netfangi. Vertu viss um að keyra `omarchy-restart-xcompose` eftir að þú gerir breytingar. |

Ef þú gerir á endanum margar breytingar til að fínstilla þína eigin uppsetningu er góð hugmynd að taka afrit af öllum þessum punktaskrám. [Stow er frábær leið til að gera það](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Að ræsa þín eigin forrit með setunni

Ef þú vilt að eitthvað keyri í hvert sinn sem þú skráir þig inn — samstillingarþjónn, spjallforrit, þín eigin forskrift — settu það í `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Það ræsir skipunina sem hluta af setunni, þannig að henni er hreinsað almennilega til þegar þú skráir þig út aftur.

### Að keyra forskriftir við kerfisatburði

Omarchy kveikir á krókum á nokkrum augnablikum og þú getur hengt þínar eigin forskriftir á þá. Þeir búa í `~/.config/omarchy/hooks/<event>.d/`, ein mappa fyrir hvern atburð, og hver skrá þar inni sem endar ekki á `.sample` keyrir með bash þegar atburðurinn gerist:

| Atburður | Hvenær hann keyrir |
| ----- | ------------ |
| `post-boot` | Strax eftir að skjáborðið hefur ræst |
| `post-update` | Nálægt lokum `omarchy update`, eftir pakka, tilfærslur og endurræsingar þjónusta, áður en mise-tól eru uppfærð |
| `pre-refresh-pacman` | Eftir að `omarchy refresh pacman` hefur endursamstillt pakkastillingarnar, áður en það uppfærir pakka; rásaskipti keyra hann á sama endurhleðsluþrepi |
| `theme-set` | Eftir þemaskipti (nafn þema í `$1`) |
| `font-set` | Eftir leturskipti (nafn leturs í `$1`) |
| `battery-low` | Þegar rafhlaðan verður lág (prósenta í `$1`) |

Krókurinn `pre-refresh-pacman` er þar sem sérsniðin pakkasöfn eða `IgnorePkg`-línur eiga heima, þar sem hann keyrir fyrir pakkafærsluna. Báðir keyra sem notandinn þinn. `post-update` keyrir á meðan sudo-heimild `omarchy update` er enn fersk, svo krókur sem notar `sudo` mun ekki biðja þig um lykilorðið þitt aftur; `pre-refresh-pacman` keyrir strax eftir að `omarchy refresh pacman` hefur sjálft notað sudo.

Hver þessara mappa geymir þegar `.sample`-skrá sem sýnir lögun króks — fjarlægðu `.sample` úr nafninu til að taka hana í notkun. Til að setja upp forskrift sem þú hefur skrifað annars staðar skaltu nota `omarchy hook install post-boot ~/my-hook`, sem afritar hana inn og gerir hana keyranlega.

### Að bæta við þínum eigin valmyndarfærslum

Hægt er að útvíkka Omarchy-valmyndina (`Super + Space`) með þínum eigin röðum með því að breyta `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Færslur eru lyklaðar með punktakenndru auðkenni og auðkennið er það sem staðsetur þær í trénu, þannig að `personal` birtist í rótarvalmyndinni og `personal.notes` birtist inni í henni:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ef þú endurnýtir fyrirliggjandi auðkenni yfirskrifar þú þá röð í stað þess að bæta við nýrri. Skráin fylgir með öllum tiltækum reitum skjalfestum sem athugasemdir.

### Að bæta við þínum eigin útflutningi, föllum og samheitum í skelina

Omarchy fylgir fullt af þægilegum samheitum og hjálparföllum, en það er mjög algengt að vilja bæta við sínum eigin. Þú ættir að bæta bæði samheitum, föllum og útflutningi við í `~/.bashrc`. Þessi skrá verður ekki yfirskrifuð við uppfærslur. Ef þú vilt breyta einhverjum sjálfgefnum Omarchy-stillingum getur þú líka bætt þeim hér við á öruggan hátt.

### Að stilla umhverfisbreytur fyrir skjáborðið

Útflutningur fyrir skjáborðssetuna á heima í `~/.config/uwsm/env.d/`. Þessar skrár keyra áður en skjáborðið þitt ræsir, þannig að skeljarmistök geta sent þig aftur á innskráningarskjáinn. Haltu virkri útstöð opinni á meðan þú breytir þeim. Til að slökkva á yfirskrifun skaltu færa hana út úr `env.d`. Sjá [endurheimt innskráningar](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) ef breyting kemur í veg fyrir innskráningu.

### Að breyta innri Omarchy-skrám

Hlustaðu, þetta er þín tölva. Þú getur gert hvað sem þú vilt við hana, en ég myndi ráðleggja þér að breyta ekki skrám í `/usr/share/omarchy` beint. Þær tilheyra Omarchy pacman-pakkanum, þannig að breytingar þínar verða einfaldlega yfirskrifaðar við næstu uppfærslu. Þér er miklu betra að yfirskrifa bara öll sjálfgefin gildi sem þér líkar ekki í `~/.config/*`-möppunni í staðinn.

Þú getur breytt nánast öllu á þann hátt, eins og sjálfgefnum lyklabindingum. Breyttu bara `~/.config/hypr/bindings.lua` til að, segjum, skipta út [Obsidian](https://obsidian.md/) fyrir [Joplin](https://joplinapp.org/) (settu upp með `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` fjarlægir fyrirliggjandi bindingu áður en það bætir við staðgengli sínum. Það tekur sömu rök og `o.bind`, þar á meðal ræsihjálpartól og bindingarvalkosti. Notaðu `o.bind` til að bæta við bindingu, eða `hl.unbind` til að fjarlægja eina án þess að skipta henni út.

Ef þú krefst þess að hakka í innri Omarchy-skrárnar skaltu skipta yfir á þróunarrásina í _Uppfærsla > Rás > Dev_. Það tengir Omarchy við git-útgáfu af frumkóðanum í `~/omarchy`, sem þú mátt breyta eins og þér sýnist. Hér er enginn til að segja þér hvað þú átt að gera!

### Að endurstilla allar breytingar

Ef þú gerir á endanum allt stillingarnar að rugli getur þú alltaf fært þær aftur í sjálfgefnar stillingar í _Uppfærsla > Stillingar_ í Omarchy-valmyndinni. Eða með því að keyra `omarchy reinstall configs` til að endurstilla allt.
