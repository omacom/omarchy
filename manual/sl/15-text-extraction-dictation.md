# Pridobivanje besedila in narekovanje

Dva načina, kako dobiti besedilo brez tipkanja: izvlečete ga iz česar koli na zaslonu ali ga izgovorite.

### Pridobivanje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni pogon OCR (prepoznavanja besedila), bo nato izbor hitro pretvoril v besedilo in ga odložil v odložišče. Potem samo pritisnete `Super + V`, da ga prilepite. Najdete ga tudi pod _Sprožilec > Zajemanje_ v meniju Omarchy, skupaj s preostalimi [orodji za zajemanje](14-screenshots-recording.md).

To je zelo uporabno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove spletnih strani.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbire kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite, in ko spustite, se narekovano besedilo prikaže v osredotočenem vnosnem območju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in znova, da končate.

Podprti so štirje zaledni programi za narekovanje (programi, ki opravijo prepisovanje) in z vsakim delujejo iste bližnjice. Enega izberete prek _Nastavitev > Privzeto > Narekovanje_ v meniju Omarchy. Izbira zalednega programa ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledni program | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzet pri svežih namestitvah, uporablja obdelavo v oblaku brez prenosov modelov za uporabo brez povezave | Lastno okno z nastavitvami, v katerem izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostane z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Deluje v celoti na vašem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 430MB, plus približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi »um«-e in lažne začetke | Ničesar ni treba nastavljati. Med poslušanjem se glasba in videoposnetki zaustavijo, v zgornji vrstici se prikaže ikona mikrofona, sij pa sledi vašemu glasu vzdolž spodnjega roba okna |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zasede 150MB | Model spremenite z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med namestitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Okno odprete z ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženete `hex`, kjer spremenite model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, kateri je izbran.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabite skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi kadar je taka razporeditev ena od tistih, med katerimi preklapljate, ga za narekovanje za trenutek držite samega. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka svoj znak.
- Izbira Superwhisperja onemogoči njegovo lastno bližnjico za držanje in nastavi njegov lastni preklop na `Ctrl + Alt + Space`, tako da ostane ločen od Omarchyjevih tipk za snemanje. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija Superwhisperja.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzeta bližnjica, imate morda še vedno `F9` za govor ob pritisku ali `Super + Ctrl + X` za preklop narekovanja. Tudi plošča agentov uporablja `Super + Ctrl + X`. Če želite ti tipki sprostiti za aplikacije in ploščo, odstranite vse podedovane vezave narekovanja pod _Nastavitev > Tipkovnica > Vezave tipk_.

Za lastne bližnjice in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrani zaledni program poskrbi za snemanje in prepisovanje.

### Dodajanje drugega zalednega programa

Dodatni zaledni programi se lahko vključijo brez spreminjanja Omarchyja:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` v `PATH`, ki sprejme `start`, `stop` in `toggle` ter se takoj vrne, ob neuspehu pa z neničelnim statusom. `stop` mora uspeti, ko je ponudnik nedejaven ali nedosegljiv.
- Zagotovite `omarchy-install-dictation-<backend>` za namestitev; zažene ga `omarchy default dictation <backend>`. Ponudnika konfigurira in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, ki zaustavi prejšnji zaledni program in shrani izbiro.
- Imena zalednih programov uporabljajo male črke, številke in vezaje.
- Prek razširitve menija Omarchy dodajte vnos v meni Privzeto, ki pokliče ta izbirnik.
- Izbirna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
