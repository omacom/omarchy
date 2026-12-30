# Pridobivanje besedila in narekovanje

Dva načina, kako priti do besedila brez tipkanja: izvlečeš ga iz česarkoli na zaslonu ali ga izgovoriš.

### Pridobivanje besedila

Pritisni `Super + Ctrl + Print Screen`, da izbereš območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni pogon OCR (prepoznavanje besedila), bo nato to izbiro hitro pretvoril v besedilo in ga odložil v odložišče. Potem samo pritisneš `Super + V` za lepljenje. Najdeš ga tudi pod _Trigger > Capture_ v meniju Omarchy, skupaj s preostalimi [orodji za zajemanje](14-screenshots-recording.md).

To je zelo priročno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbire kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Pridrži `Right Alt` in govori, in narekovano besedilo se prikaže v fokusiranem vnosnem območju. Ali pritisni `Alt + Space`, da začneš narekovati, in znova, da nehaš.

Podprta so štiri zaledja za narekovanje (programi, ki opravijo prepis), in z vsakim delujejo iste bližnjice. Enega izbereš prek _Setup > Defaults > Dictation_ v meniju Omarchy. Izbira zaledja ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledje | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeta izbira pri svežih namestitvah v vseh drugih jezikih, uporablja obdelavo v oblaku brez prenosov modelov za delo brez povezave | Njegovo lastno okno z nastavitvami, kjer izbereš obdelavo v oblaku ali lokalno. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeta izbira pri svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini, in sam prepozna, katerega od njih govoriš. Deluje v celoti na tvojem računalniku, brez računa ali storitve v ozadju. Prenos, velik 430MB, plus približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi »um« in lažne začetke | Nič ni treba nastavljati. Vpiše vse naenkrat, ko nehaš, ali sproti med govorjenjem z `omarchy dictation live on`. Med poslušanjem se glasba in videi zaustavijo, v zgornji vrstici se prikaže ikona mikrofona in sij sledi tvojemu glasu vzdolž dna okna |
| [Voxtype](https://voxtype.io/) | Deluje na tvojem računalniku. Naloži osnovni angleški model, ki zasede 150MB | Model spremeniš z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na tvojem računalniku. Med nastavitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odpreš z ikone v sistemski vrstici v zgornji vrstici ali z zagonom `hex`, da spremeniš model in druge nastavitve |

Zaženi `omarchy default dictation`, da vidiš, katero je izbrano.

Nekaj stvari, ki jih moraš vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabiš skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabi `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi kadar je taka razporeditev ena od tistih, na katere preklopiš, ga za trenutek pridrži samega, da narekuješ. AltGr, pritisnjen skupaj z drugo tipko, še vedno vpiše njen znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjico za pridržanje in nastavi njegov lastni preklop na `Ctrl + Alt + Space`, tako da ostane ločen od tipk Omarchy za snemanje. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če si narekovanje nastavil, preden je `Alt + Space` postal privzeta izbira, imaš morda še vedno `F9` za pritisni-in-govori ali `Super + Ctrl + X` za preklop narekovanja. Plošča agentov prav tako uporablja `Super + Ctrl + X`. Da te tipke sprostiš za aplikacije in ploščo, odstrani vse podedovane vezave za narekovanje pod _Setup > Keyboard > Keybindings_.

Za lastne bližnjice in skripte uporabi `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrano zaledje poskrbi za snemanje in prepis.

### Dodajanje drugega zaledja

Dodatna zaledja se lahko vključijo brez spreminjanja Omarchy:

- Zagotovi izvršljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejema `start`, `stop` in `toggle` ter se takoj vrne, ob neuspehu pa vrne status, različen od nič. `stop` mora uspeti, kadar je ponudnik nedejaven ali nedosegljiv.
- Zagotovi `omarchy-install-dictation-<backend>` za nastavitev; zažene ga `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, ki ustavi prejšnje zaledje in shrani izbiro.
- Imena zaledij uporabljajo male črke, številke in vezaje.
- Dodaj vnos v meni Defaults prek razširitve menija Omarchy, da pokliče ta izbirnik.
- Izbirna namizna integracija lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
