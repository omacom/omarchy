# Zajem besedila in narekovanje

Dva načina, kako do besedila brez tipkanja: izvlečete ga iz česar koli na zaslonu ali ga izgovorite.

### Zajem besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za zajem besedila. Tesseract, odprtokodni pogon OCR (optično prepoznavanje znakov), bo nato ta izbor hitro pretvoril v besedilo in ga odložil v odložišče. Nato samo pritisnite `Super + V`, da ga prilepite. Najdete ga tudi pod _Sprožilec > Zajem_ v meniju Omarchy, skupaj s preostalimi [orodji za zajemanje](14-screenshots-recording.md).

To je zelo priročno za zajemanje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite, in narekovano besedilo se pojavi v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in znova, da končate.

Podprti so štirje zaledni programi za narekovanje (programi, ki opravijo prepisovanje), in pri vseh delujejo iste bližnjične tipke. Enega izberete prek _Nastavitev > Narekovanje > Pogon_ v meniju Omarchy. Izbira zalednega programa ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledni program | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeti pri svežih namestitvah v vsakem drugem jeziku, uporablja obdelavo v oblaku brez prenosov modelov za uporabo brez povezave | Njegovo lastno okno z nastavitvami, v katerem izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeti pri svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini, in sam zazna, v katerem od teh jezikov govorite. Deluje v celoti na vašem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 430MB, plus približno 440MB pri Intel Panther Lake, kjer deluje na NPU. Odstrani tudi »um« in napačne začetke | Ničesar ni treba nastavljati. Vtipka vse naenkrat, ko končate, ali sproti, medtem ko govorite, z _Nastavitev > Narekovanje > V živo_. Imena v oknu, v katero narekujete, izpiše pravilno, saj med govorjenjem bere okno, ne da bi kar koli shranil ali poslal. Druga imena in izraze, ki jih zapiše narobe, navedite pod _Nastavitev > Narekovanje > Besede_, enega na vrstico. Medtem ko posluša, se glasba in videoposnetki zaustavijo, v zgornji vrstici se prikaže ikona mikrofona in sij sledi vašemu glasu vzdolž spodnjega roba okna |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zavzame 150MB | Model spremenite z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med namestitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odprete z ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženete `hex`, da spremenite model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, kateri je izbran.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabite skupaj z drugim modifikatorjem, zato za bližnjične tipke, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, pri katerih je `Right Alt` AltGr, tudi kadar je takšna razporeditev tista, na katero preklopite, ga za trenutek držite samega, da narekujete. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka njen znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjično tipko za držanje in njegov lasten preklop nastavi na `Ctrl + Alt + Space`, tako da ostane ločen od snemalnih tipk Omarchy. Superwhisper zahteva vsaj eno lastno snemalno bližnjično tipko, njegova bližnjična tipka za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzet, imate morda še vedno `F9` za pritisni-in-govori ali `Super + Ctrl + X` za preklop narekovanja. Plošča agentov uporablja tudi `Super + Ctrl + X`. Da te tipke sprostite za aplikacije in ploščo, odstranite vse stare vezave za narekovanje pod _Nastavitev > Tipkovnica > Vezave tipk_.

Za lastne bližnjične tipke in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrani zaledni program poskrbi za snemanje in prepis.

### Dodajanje drugega zalednega programa

Dodatni zaledni programi se lahko vključijo brez spreminjanja Omarchy:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` v `PATH`, ki sprejme `start`, `stop` in `toggle` in se hitro vrne, ob napaki pa vrne status, različen od nič. `stop` mora uspeti, kadar je ponudnik nedejaven ali nedosegljiv.
- Zagotovite `omarchy-install-dictation-<backend>` za namestitev; zažene ga `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni namestitvi pokliče `omarchy-dictation-use <backend>`, kar zaustavi prejšnji zaledni program in shrani izbiro.
- Imena zalednih programov uporabljajo male črke, številke in vezaje.
- Dodajte vnos v meni pod `setup.dictation.engine` prek razširitve menija Omarchy, da pokliče ta izbirnik.
- Izbirna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
