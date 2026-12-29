# Izvlečenje besedila in narekovanje

Dva načina, kako do besedila brez tipkanja: izvlecite ga iz česar koli na zaslonu ali pa ga izgovorite.

### Izvlečenje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za izvlečenje besedila. Tesseract, odprtokodni pogon OCR (prepoznavanje besedila), bo nato izbor hitro pretvoril v besedilo in ga odložil v odložišče. Nato samo pritisnite `Super + V`, da ga prilepite. Na voljo je tudi pod _Trigger > Capture_ v meniju Omarchy, skupaj s preostalimi [orodji za zajemanje](14-screenshots-recording.md).

To zelo prav pride, ko želite pobrati naslove iz nog slik ali telefonske številke, vdelane v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite, pa se bo narekovano besedilo prikazalo v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in ponovno, da prenehate.

Podprta so štiri zaledja za narekovanje (programi, ki opravijo prepisovanje) in iste bližnjice na tipkovnici delujejo z vsakim od njih. Eno izberite prek _Setup > Defaults > Dictation_ v meniju Omarchy. Izbira zaledja ga po potrebi namesti in nastavi kot privzeto za narekovanje.

| Zaledje | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeto na svežih namestitvah v vseh drugih jezikih, uporablja obdelavo v oblaku brez prenosov modelov za uporabo brez povezave | Lastno okno z nastavitvami, v katerem izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeto na svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini in sam prepozna, katerega od njih govorite. Deluje v celoti na vašem računalniku, brez računa ali storitve v ozadju. Prenos obsega 430MB, na Intel Panther Lake pa še približno 440MB, kjer deluje na NPU. Odstrani tudi »hm«-je in napačne začetke | Ničesar ni treba nastavljati. Tipka ob vsakem premoru, medtem ko govorite. Medtem ko posluša, se glasba in videoposnetki zaustavijo, v zgornji vrstici se prikaže ikona mikrofona in sij sledi vašemu glasu vzdolž dna okna |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zavzame 150MB | Model spremenite z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med nastavitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Odprite njegovo okno z ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženete `hex`, če želite spremeniti model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, katero je izbrano.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` sproži narekovanje tudi, ko ga uporabite skupaj z drugim modifikatorjem, zato za bližnjice na tipkovnici, ki potrebujejo Alt, uporabite `Left Alt`.
- Na razporeditvah tipkovnice, kjer je `Right Alt` AltGr, vključno s primeri, ko je taka razporeditev ena od tistih, med katerimi preklapljate, ga za trenutek držite samega, da narekujete. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka svoj znak.
- Izbira Superwhisperja onemogoči njegovo lastno bližnjico za držanje in nastavi njegov lastni preklop na `Ctrl + Alt + Space`, tako da ostane ločen od snemalnih tipk Omarchyja. Superwhisper zahteva vsaj eno lastno snemalno bližnjico, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija Superwhisperja.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzeta bližnjica, imate morda še vedno `F9` za pritisni-in-govori ali `Super + Ctrl + X` za preklop narekovanja. Plošča agentov prav tako uporablja `Super + Ctrl + X`. Da te tipke sprostite za aplikacije in ploščo, odstranite vse stare vezave tipk za narekovanje pod _Setup > Keyboard > Keybindings_.

Za lastne bližnjice na tipkovnici in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrano zaledje poskrbi za snemanje in prepis.

### Dodajanje drugega zaledja

Dodatna zaledja se lahko vključijo brez spreminjanja Omarchyja:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` v `PATH`, ki sprejema `start`, `stop` in `toggle`, se hitro zaključi in ob napaki vrne status, različen od nič. `stop` mora uspeti, ko je ponudnik nedejaven ali ni na voljo.
- Zagotovite `omarchy-install-dictation-<backend>` za nastavitev; zažene ga `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, ki ustavi prejšnje zaledje in shrani izbiro.
- Imena zaledij uporabljajo male črke, številke in vezaje.
- Dodajte vnos v meni Defaults prek razširitve menija Omarchy, da pokličete ta izbirnik.
- Izbirna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
