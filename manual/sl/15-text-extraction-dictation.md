# Pridobivanje besedila in narekovanje

Dva načina, kako do besedila brez tipkanja: povlečete ga z vsega, kar je na zaslonu, ali ga izgovorite.

### Pridobivanje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni mehanizem OCR (prepoznavanje besedila), bo ta izbor nato hitro pretvoril v besedilo in ga odložil na odložišče. Nato preprosto pritisnite `Super + V`, da prilepite. Na voljo je tudi pod _Sprožilec > Zajem_ v meniju Omarchy, skupaj s preostalimi [orodji za zajem](14-screenshots-recording.md).

To je zelo priročno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano na odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite in narekovano besedilo se prikaže v osredotočenem vnosnem območju. Ali pritisnite `Alt + Space`, da začnete narekovati, in znova, da prenehate.

Podprti so štirje zaledni programi za narekovanje (programi, ki opravijo prepisovanje) in iste bližnjice delujejo z vsakim od njih. Enega izberite prek _Nastavitev > Narekovanje > Mehanizem_ v meniju Omarchy. Izbira zalednega programa ga po potrebi namesti in ga nastavi kot privzetega za narekovanje.

| Zaledni program | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeti pri svežih namestitvah v vseh drugih jezikih, uporablja obdelavo v oblaku brez prenosov modelov za delo brez povezave | Lastno okno z nastavitvami, kjer izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja prek `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeti pri svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini in sam sliši, kateri od teh jezikov govorite. Deluje v celoti na vašem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 430MB, poleg tega pa še približno 440MB pri Intel Panther Lake, kjer deluje na NPU. Odstrani tudi "hm"-je in napačne začetke | Ničesar ni treba nastaviti. Vtipka vse naenkrat, ko prenehate, ali med govorjenjem z _Nastavitev > Narekovanje > V živo_. Imena in izraze, ki jih razume narobe, navedite pod _Nastavitev > Narekovanje > Besede_, enega v vsaki vrstici. Medtem ko posluša, se glasba in videoposnetki zaustavijo, v zgornji vrstici se prikaže ikona mikrofona in sij sledi vašemu glasu vzdolž spodnjega roba okna |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zasede 150MB | Model zamenjajte z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med nastavitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odprite prek ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženete `hex`, da spremenite model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, kateri je izbran.

Nekaj stvari, ki jih je treba vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko se uporablja skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, vključno s primeri, ko je taka razporeditev ena od tistih, med katerimi preklapljate, ga za trenutek držite samega, da narekujete. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka svoj znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjico za držanje in nastavi njegov lastni preklop na `Ctrl + Alt + Space`, tako da ostane ločen od tipk za snemanje v Omarchy. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzeti, imate morda še vedno `F9` za funkcijo pritisni-in-govori ali `Super + Ctrl + X` za preklop narekovanja. Plošča z agenti prav tako uporablja `Super + Ctrl + X`. Da te tipke sprostite za aplikacije in ploščo, odstranite vse podedovane vezave tipk za narekovanje pod _Nastavitev > Tipkovnica > Vezave tipk_.

Za lastne bližnjice in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrani zaledni program poskrbi za snemanje in prepisovanje.

### Dodajanje drugega zalednega programa

Dodatni zaledni programi se lahko integrirajo brez spreminjanja Omarchy:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejme `start`, `stop` in `toggle`, se nemudoma vrne in ob neuspehu vrne status, različen od nič. `stop` mora uspeti, ko je ponudnik nedejaven ali nedosegljiv.
- Zagotovite `omarchy-install-dictation-<backend>` za nastavitev; `omarchy default dictation <backend>` ga zažene. Konfigurira ponudnika in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, kar ustavi prejšnji zaledni program in shrani izbiro.
- Imena zalednih programov uporabljajo male črke, številke in vezaje.
- Dodajte vnos v meni pod `setup.dictation.engine` prek razširitve menija Omarchy, da pokličete ta izbirnik.
- Neobvezna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
