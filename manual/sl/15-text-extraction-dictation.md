# Pridobivanje besedila in narekovanje

Dva načina, kako dobiti besedilo, ne da bi ga tipkali: izvlecite ga iz česar koli na zaslonu ali ga izgovorite.

### Pridobivanje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni pogon OCR (za prepoznavanje besedila), bo ta izbor nato hitro pretvoril v besedilo in ga odložil v odložišče. Nato samo pritisnete `Super + V`, da prilepite. Na voljo je tudi pod _Sprožilec > Zajem_ v meniju Omarchy, skupaj z ostalimi [orodji za zajemanje](14-screenshots-recording.md).

To je zelo uporabno za pobiranje naslovov iz podnožij slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite, in narekovano besedilo se prikaže v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in znova, da prenehate.

Podprta so štiri zaledja za narekovanje (programi, ki opravijo prepis), iste bližnjice pa delujejo z vsakim od njih. Enega izberete prek _Nastavitev > Narekovanje > Pogon_ v meniju Omarchy. Izbira zaledja ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledje | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeto pri svežih namestitvah v vseh drugih jezikih, kjer ga prvi pritisk na `Alt + Space` namesti (prenos velikosti 65MB). Uporablja obdelavo v oblaku brez prenosov modelov za uporabo brez povezave | Lastno okno z nastavitvami, kjer izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeto pri svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini, in sam sliši, v katerem od njih govorite. Deluje v celoti na vašem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 430MB, poleg tega pa še približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi »um« in lažne začetke | Ničesar ni treba nastavljati. Vtipka vse naenkrat, ko prenehate, ali sproti, medtem ko govorite, z _Nastavitev > Narekovanje > V živo_. Imena v oknu, v katerega narekujete, izpadejo pravilno, saj okno bere, medtem ko govorite, ne da bi karkoli shranil ali poslal. Druga imena in izraze, ki jih zamenja, navedite pod _Nastavitev > Narekovanje > Besede_, enega v vrstico. Medtem ko posluša, se glasba in videoposnetki ustavijo, v zgornji vrstici se prikaže ikona mikrofona, sij pa sledi vašemu glasu vzdolž dna okna |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zasede 150MB | Model zamenjajte z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Med nastavitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odprete z ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženete `hex`, in tam zamenjate model ter druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, kateri je izbran.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, kadar ga uporabite skupaj z drugo modifikacijsko tipko, zato za bližnjice, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi kadar je takšna razporeditev ena od tistih, med katerimi preklapljate, ga za narekovanje za trenutek držite samega. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka njen znak.
- Izbira Superwhisperja onemogoči njegovo lastno bližnjico za držanje in nastavi njegov lastni preklop na `Ctrl + Alt + Space`, tako da ostane ločen od Omarchyjevih tipk za snemanje. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzeta bližnjica, imate morda še vedno `F9` za pritisni-in-govori ali `Super + Ctrl + X` za preklop narekovanja. Tudi plošča z agenti uporablja `Super + Ctrl + X`. Če želite ti tipki sprostiti za aplikacije in ploščo, odstranite vse podedovane vezave tipk za narekovanje pod _Nastavitev > Tipkovnica > Vezave tipk_.

Za lastne bližnjice in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrano zaledje poskrbi za snemanje in prepis.

### Dodajanje drugega zaledja

Dodatna zaledja se lahko vključijo brez spreminjanja Omarchyja:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejme `start`, `stop` in `toggle` ter se takoj vrne, ob neuspehu pa vrne status, različen od nič. `stop` mora uspeti, kadar je ponudnik nedejaven ali nedosegljiv.
- Za nastavitev zagotovite `omarchy-install-dictation-<backend>`; zažene jo `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, kar ustavi prejšnje zaledje in shrani izbiro.
- Imena zaledij uporabljajo male črke, števke in vezaje.
- Dodajte vnos v meni pod `setup.dictation.engine` prek razširitve menija Omarchy, da pokliče ta izbirnik.
- Izbirna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
