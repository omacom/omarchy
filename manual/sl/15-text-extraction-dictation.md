# Pridobivanje besedila in narekovanje

Dva načina, kako do besedila brez tipkanja: povlečete ga iz česar koli na zaslonu ali ga izgovorite.

### Pridobivanje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni mehanizem OCR (optično prepoznavanje besedila), bo nato izbor hitro pretvoril v besedilo in ga odložil na odložišče. Nato samo pritisnite `Super + V`, da besedilo prilepite. Na voljo je tudi pod _Sproži > Zajem_ v meniju Omarchy, skupaj s preostalimi [orodji za zajem](14-screenshots-recording.md).

To je zelo priročno za prevzemanje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano na odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite, pa se narekovano besedilo prikaže v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in znova, da končate.

Podprta so tri zaledja za narekovanje (programi, ki opravijo prepisovanje), iste bližnjice na tipkah pa delujejo z vsakim od njih. Eno izberete pod _Nastavitve > Narekovanje > Mehanizem_ v meniju Omarchy. Če zaledje izberete, se po potrebi namesti in postane privzeto za narekovanje.

| Zaledje | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeto pri svežih namestitvah v vseh drugih jezikih, kjer ga prvi pritisk na `Alt + Space` namesti (prenos 65MB). Uporablja obdelavo v oblaku brez prenosov modelov za uporabo brez povezave | Lastno okno z nastavitvami, kjer izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeto pri svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini, sam pa sliši, katerega od njih govorite. Deluje v celoti na vašem računalniku, brez računa ali storitve v ozadju. Prenos 430MB, plus približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi »emm«-e in napačne začetke | Ničesar ni treba nastaviti. Natipka vse naenkrat, ko nehate, ali sproti, medtem ko govorite, z _Nastavitve > Narekovanje > V živo_. Imena v oknu, v katerega narekujete, izpadejo pravilno, saj okno bere, medtem ko govorite, ne da bi karkoli shranil ali poslal. Druga imena in izraze, ki jih zamenja, navedite pod _Nastavitve > Narekovanje > Besede_, enega na vrstico. Med poslušanjem se glasba in videoposnetki ustavijo, v zgornji vrstici se prikaže ikona mikrofona, sijaj ob spodnjem robu okna pa sledi vašemu glasu |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med nastavitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Za spremembo modela in drugih nastavitev odprite njegovo okno prek ikone v sistemskem pladnju v zgornji vrstici ali tako, da zaženete `hex` |

Zaženite `omarchy default dictation`, da vidite, katero je izbrano.

Nekaj stvari, ki jih je treba vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabite skupaj z drugim modifikatorjem, zato za bližnjice na tipkah, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi kadar je taka razporeditev ena od tistih, med katerimi preklapljate, ga za narekovanje za trenutek držite samega. AltGr, pritisnjen skupaj z drugo tipko, še vedno natipka svoj znak.
- Če izberete Superwhisper, se onemogoči njegova lastna bližnjica na tipkah za držanje in njegovo stikalo nastavi na `Ctrl + Alt + Space`, tako da ostane ločeno od tipk Omarchy za snemanje. Superwhisper potrebuje vsaj eno lastno bližnjico na tipkah za snemanje, njegova bližnjica na tipkah za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzet, imate morda še vedno `F9` za pritisni-in-govori ali `Super + Ctrl + X` za vklop in izklop narekovanja. Tudi podokno agentov uporablja `Super + Ctrl + X`. Da te tipke sprostite za aplikacije in podokno, odstranite vse podedovane vezave za narekovanje pod _Nastavitve > Tipkovnica > Vezave tipk_.

Za lastne bližnjice na tipkah in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrano zaledje poskrbi za snemanje in prepisovanje.

### Dodajanje drugega zaledja

Dodatna zaledja se lahko vključijo brez spreminjanja Omarchy:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejema `start`, `stop` in `toggle` ter se takoj vrne, ob napaki pa z neničelnim statusom. `stop` mora uspeti, ko je ponudnik nedejaven ali nedosegljiv.
- Za nastavitev zagotovite `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` ga zažene. Ponudnika konfigurira in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, kar ustavi prejšnje zaledje in shrani izbiro.
- Imena zaledij uporabljajo male črke, številke in vezaje.
- Z razširitvijo menija Omarchy dodajte vnos v meni pod `setup.dictation.engine`, da pokliče ta izbirnik.
- Izbirna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
