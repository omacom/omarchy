# Pridobivanje besedila in narekovanje

Dva načina, kako do besedila brez tipkanja: izvlecite ga iz česar koli na zaslonu ali ga izgovorite.

### Pridobivanje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni pogon OCR (za prepoznavanje besedila), bo nato to izbiro hitro pretvoril v besedilo in ga odložil na odložišče. Nato preprosto pritisnete `Super + V`, da ga prilepite. Na voljo je tudi pod _Trigger > Capture_ v meniju Omarchy, skupaj s preostalimi [orodji za zajemanje](14-screenshots-recording.md).

To je zelo priročno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove na spletnih straneh.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbire kopirano na odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite in narekovano besedilo se prikaže v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in znova, da prenehate.

Podprti so štirje zaledni programi za narekovanje (programi, ki poskrbijo za prepisovanje) in iste bližnjice delujejo z vsakim od njih. Enega izberete prek _Setup > Defaults > Dictation_ v meniju Omarchy. Izbira zalednega programa ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledni program | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeti pri svežih namestitvah v vseh drugih jezikih, uporablja obdelavo v oblaku brez prenosov modelov za delo brez povezave | Lastno okno z nastavitvami, v katerem izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeti pri svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini in sam prepozna, katerega od njih govorite. Deluje v celoti na vaši napravi, brez računa ali storitve v ozadju. Prenos v velikosti 430MB in še približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi »em«-e in lažne začetke | Ničesar ni treba nastavljati. Vnaša, medtem ko govorite, ali vse naenkrat, ko prenehate z `omarchy dictation live off`. Med poslušanjem se glasba in videoposnetki ustavijo, v zgornji vrstici se prikaže ikona mikrofona in sij sledi vašemu glasu vzdolž dna okna |
| [Voxtype](https://voxtype.io/) | Deluje na vaši napravi. Naloži osnovni angleški model, ki zasede 150MB | Model spremenite z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vaši napravi. Med nastavitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odprete prek ikone v sistemski vrstici v zgornji vrstici ali z zagonom `hex`, da spremenite model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, kateri je izbran.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabite skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabite `Left Alt`.
- Na razporeditvah tipkovnice, pri katerih je `Right Alt` AltGr, tudi kadar je takšna razporeditev ena od tistih, med katerimi preklapljate, ga za trenutek držite samega, da narekujete. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka njen znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjico za držanje in nastavi njegovo lastno preklopno bližnjico na `Ctrl + Alt + Space`, tako da ostane ločena od tipk za snemanje v Omarchy. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzeta bližnjica, imate morda še vedno `F9` za govorjenje ob držanju tipke ali `Super + Ctrl + X` za preklop narekovanja. Tudi plošča agentov uporablja `Super + Ctrl + X`. Da te tipke sprostite za aplikacije in ploščo, odstranite vse podedovane vezave za narekovanje pod _Setup > Keyboard > Keybindings_.

Za lastne bližnjice in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrani zaledni program poskrbi za snemanje in prepis.

### Dodajanje drugega zalednega programa

Dodatni zaledni programi se lahko vključijo brez spreminjanja Omarchy:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejema `start`, `stop` in `toggle`, se hitro vrne ter ob neuspehu vrne status, različen od nič. `stop` mora uspeti, kadar je ponudnik nedejaven ali ni na voljo.
- Za namestitev zagotovite `omarchy-install-dictation-<backend>`; zažene ga `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, kar ustavi prejšnji zaledni program in shrani izbiro.
- Imena zalednih programov uporabljajo male črke, števke in vezaje.
- Prek razširitve menija Omarchy dodajte vnos v meni Defaults, ki pokliče ta izbirnik.
- Izbirna namizna integracija lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
