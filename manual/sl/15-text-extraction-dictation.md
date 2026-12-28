# Izvlečenje besedila in narekovanje

Dva načina, kako priti do besedila, ne da bi ga tipkali: izvlecite ga iz česarkoli na zaslonu ali ga izgovorite.

### Izvlečenje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za izvlečenje besedila. Tesseract, odprtokodni mehanizem OCR (prepoznavanja besedila), bo nato to izbiro hitro pretvoril v besedilo in ga odložil v odložišče. Nato preprosto pritisnete `Super + V`, da ga prilepite. Na voljo je tudi pod _Trigger > Capture_ v meniju Omarchy, skupaj s preostalimi [orodji za zajem](14-screenshots-recording.md).

To je zelo priročno za zajem naslovov iz nog slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbire kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite, in ko spustite, se narekovano besedilo prikaže v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in ponovno, da prenehate.

Podprta so štiri zaledja za narekovanje (programi, ki opravijo prepis), in z vsakim delujejo iste bližnjice. Enega izberete prek _Setup > Defaults > Dictation_ v meniju Omarchy. Izbira zaledja ga po potrebi namesti in ga nastavi kot privzetega za narekovanje.

| Zaledje | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeto pri svežih namestitvah, uporablja obdelavo v oblaku brez prenosa modelov za uporabo brez povezave | Njegovo lastno okno z nastavitvami, kjer izberete obdelavo v oblaku ali lokalno obdelavo. Posodablja ga `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Deluje v celoti na vašem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 430MB, poleg tega pa še približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi »um«-e in napačne začetke | Ničesar ni treba nastavljati. Medtem ko posluša, se v zgornji vrstici prikaže ikona mikrofona, sij pa sledi vašemu glasu vzdolž dna okna |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zavzame 150MB | Model spremenite z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med nastavitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odprete z ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženete `hex`, da spremenite model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, katero je izbrano.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabite skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi ko je taka razporeditev ena od tistih, na katere preklopite, ga za trenutek držite samega, da narekujete. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka svoj znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjico za držanje in njegov lastni preklop nastavi na `Ctrl + Alt + Space`, s čimer ostane ločen od tipk za snemanje v Omarchy. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzet, imate morda še vedno `F9` za push-to-talk ali `Super + Ctrl + X` za preklop narekovanja. Plošča z agenti prav tako uporablja `Super + Ctrl + X`. Da te tipke sprostite za aplikacije in ploščo, odstranite vse podedovane vezave za narekovanje pod _Setup > Keyboard > Keybindings_.

Za svoje bližnjice in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrano zaledje poskrbi za snemanje in prepis.

### Dodajanje drugega zaledja

Dodatna zaledja se lahko integrirajo brez spreminjanja Omarchy:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` v `PATH`, ki sprejme `start`, `stop` in `toggle` ter se nemudoma vrne, ob napaki pa z ne-ničelnim statusom. `stop` mora uspeti, ko je ponudnik nedejaven ali ni na voljo.
- Zagotovite `omarchy-install-dictation-<backend>` za nastavitev; zažene ga `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, kar ustavi prejšnje zaledje in shrani izbiro.
- Imena zaledij uporabljajo male črke, števke in vezaje.
- Dodajte vnos v meni Defaults prek razširitve menija Omarchy, da pokličete ta izbirnik.
- Izbirna integracija namizja lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
