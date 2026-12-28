# Ekstrakcija besedila in narekovanje

Dva načina, kako priti do besedila brez tipkanja: povlečete ga iz česarkoli na zaslonu ali ga poveste.

### Ekstrakcija besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za ekstrakcijo besedila. Tesseract, odprtokodni pogon OCR (za prepoznavanje besedila), bo ta izbor nato hitro pretvoril v besedilo in ga odložil v odložišče. Nato samo pritisnite `Super + V` za lepljenje. Najdete ga tudi pod _Trigger > Capture_ v meniju Omarchy, skupaj s preostalimi [orodji za zajemanje](14-screenshots-recording.md).

To je zelo priročno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Pridržite `Right Alt` in govorite, in ko spustite, se narekovano besedilo prikaže v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in znova, da prenehate.

Podprta so štiri zaledja za narekovanje (programi, ki opravijo prepisovanje), in z vsemi delujejo iste bližnjice. Enega izberete prek _Setup > Defaults > Dictation_ v meniju Omarchy. Izbira zaledja ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledje | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeto pri svežih namestitvah, uporablja obdelavo v oblaku brez prenosov modelov za uporabo brez povezave | Njegovo lastno okno z nastavitvami, kjer izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | V celoti deluje na vašem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 420MB. Odstrani tudi »um«-e in lažne začetke, samo v angleščini | Ničesar ni treba nastavljati. Med poslušanjem se v zgornji vrstici prikaže ikona mikrofona, sijaj ob spodnjem robu okna pa sledi vašemu glasu |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zasede 150MB | Model zamenjate z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med namestitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odprete prek ikone v pladnju v zgornji vrstici ali tako, da zaženete `hex`, ter tam zamenjate model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, kateri je izbran.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabite skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi kadar je takšna razporeditev ena od tistih, med katerimi preklapljate, ga za narekovanje za trenutek pridržite samega. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka svoj znak.
- Izbira Superwhisperja onemogoči njegovo lastno bližnjico za držanje in njegov preklop nastavi na `Ctrl + Alt + Space`, s čimer ostane ločen od tipk za snemanje v Omarchy. Superwhisper potrebuje vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzeta bližnjica, imate morda še vedno `F9` za push-to-talk ali `Super + Ctrl + X` za preklop narekovanja. Plošča agentov uporablja tudi `Super + Ctrl + X`. Če želite ti tipki sprostiti za aplikacije in ploščo, odstranite vse podedovane vezave za narekovanje pod _Setup > Keyboard > Keybindings_.

Za svoje bližnjice in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrano zaledje poskrbi za snemanje in prepisovanje.

### Dodajanje drugega zaledja

Dodatna zaledja se lahko vključijo brez spreminjanja Omarchy:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` v `PATH`, ki sprejema `start`, `stop` in `toggle`, se hitro vrne ter ob neuspehu vrne status, različen od nič. `stop` mora uspeti, kadar je ponudnik nedejaven ali ni na voljo.
- Za namestitev zagotovite `omarchy-install-dictation-<backend>`; zažene ga `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni namestitvi pokliče `omarchy-dictation-use <backend>`, kar ustavi prejšnje zaledje in shrani izbiro.
- Imena zaledij uporabljajo male črke, števke in vezaje.
- Dodajte vnos v meni Defaults prek razširitve menija Omarchy, ki bo poklical ta izbirnik.
- Izbirna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
