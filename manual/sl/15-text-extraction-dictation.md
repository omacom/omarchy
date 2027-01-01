# Izvlečenje besedila in narekovanje

Dva načina, kako do besedila brez tipkanja: izvlečeš ga iz česarkoli na zaslonu ali pa ga izgovoriš.

### Izvlečenje besedila

Pritisni `Super + Ctrl + Print Screen`, da izbereš območje na zaslonu za izvlečenje besedila. Tesseract, odprtokodni pogon OCR (prepoznavanje besedila), bo nato izbor hitro pretvoril v besedilo in ga odložil v odložišče. Nato samo pritisneš `Super + V` za lepljenje. Na voljo je tudi pod _Sproži > Zajem_ v meniju Omarchy, skupaj s preostalimi [orodji za zajemanje](14-screenshots-recording.md).

To je zelo uporabno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove spletnih strani.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Drži `Right Alt` in govori, in narekovano besedilo se prikaže v osredotočenem vnosnem polju. Ali pa pritisni `Alt + Space`, da začneš narekovati, in znova, da končaš.

Podprta sta dva zaledna sistema za narekovanje (programa, ki izvajata prepisovanje), in z obema delujejo iste bližnjice. Enega izbereš prek _Nastavitev > Narekovanje > Pogon_ v meniju Omarchy. Izbira zalednega sistema ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledni sistem | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeti na svežih namestitvah v vseh drugih jezikih, kjer ga prvi pritisk na `Alt + Space` namesti (prenos velikosti 65MB). Uporablja obdelavo v oblaku brez prenosov modelov za delo brez povezave | Lastno okno z nastavitvami, v katerem izbereš obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeti na svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini, in sam prepozna, katerega od njih govoriš. Deluje v celoti na tvojem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 430MB, ter približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi mašila, kot je »hm«, in napačne začetke | Nič ni treba nastaviti. Napiše vse naenkrat, ko končaš, ali sproti, medtem ko govoriš, z _Nastavitev > Narekovanje > V živo_. Imena v oknu, v katerega narekuješ, so zapisana pravilno, saj okno bere, medtem ko govoriš, ne da bi karkoli shranil ali poslal. Druga imena in izraze, ki jih zapiše napačno, navedi pod _Nastavitev > Narekovanje > Besede_, enega v vsako vrstico. Medtem ko posluša, se glasba in videoposnetki ustavijo, v zgornji vrstici se prikaže ikona mikrofona in sijaj sledi tvojemu glasu vzdolž spodnjega roba okna |

Zaženi `omarchy default dictation`, da vidiš, kateri je izbran.

Nekaj stvari, ki jih moraš vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabiš skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabi `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi kadar je takšna razporeditev ena od tistih, med katerimi preklapljaš, ga za trenutek drži samega, da narekuješ. AltGr, pritisnjen skupaj z drugo tipko, še vedno vpiše njen znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjico za držanje in njegov lastni preklop nastavi na `Ctrl + Alt + Space`, tako da ostane ločen od tipk za snemanje v Omarchyju. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. Konfiguracija za Superwhisper v `~/.config/hypr/` ni potrebna.
- Če si narekovanje nastavil, preden je `Alt + Space` postal privzeti, imaš morda še vedno `F9` za govor ob pritisku ali `Super + Ctrl + X` za preklop narekovanja. Plošča z agenti prav tako uporablja `Super + Ctrl + X`. Da te tipke sprostiš za aplikacije in ploščo, odstrani vse podedovane vezave za narekovanje pod _Nastavitev > Tipkovnica > Bližnjice na tipkovnici_.

Za lastne bližnjice in skripte uporabi `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrani zaledni sistem poskrbi za snemanje in prepisovanje.

### Dodajanje drugega zalednega sistema

Dodatni zaledni sistemi se lahko vključijo brez spreminjanja Omarchyja:

- Zagotovi izvršljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejme `start`, `stop` in `toggle`, se takoj vrne ter ob neuspehu vrne status, različen od nič. `stop` mora uspeti, ko je ponudnik nedejaven ali nedosegljiv.
- Zagotovi `omarchy-install-dictation-<backend>` za nastavitev; `omarchy default dictation <backend>` ga zažene. Konfigurira ponudnika in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, ki ustavi prejšnji zaledni sistem in shrani izbiro.
- Imena zalednih sistemov uporabljajo male črke, številke in vezaje.
- Dodaj vnos v meni pod `setup.dictation.engine` prek razširitve menija Omarchy, da pokličeš ta izbirnik.
- Izbirna namizna integracija lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
