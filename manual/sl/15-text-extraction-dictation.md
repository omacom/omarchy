# Pridobivanje besedila in narekovanje

Dva načina, kako dobiti besedilo brez tipkanja: izvlečeš ga iz česar koli na zaslonu ali ga izgovoriš.

### Pridobivanje besedila

Pritisni `Super + Ctrl + Print Screen`, da izbereš območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni pogon OCR (prepoznavanje besedila), bo nato to izbiro hitro pretvoril v besedilo in ga odložil v odložišče. Nato samo pritisneš `Super + V`, da ga prilepiš. Na voljo je tudi pod _Sprožilec > Zajem_ v meniju Omarchy, skupaj z ostalimi [orodji za zajem](14-screenshots-recording.md).

To je zelo uporabno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove spletnih strani.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbire kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Drži `Right Alt` in govori, in ko spustiš tipko, se narekovano besedilo pojavi v osredotočenem vnosnem območju. Ali pa pritisni `Alt + Space`, da začneš narekovati, in znova, da prenehaš.

Podprta so štiri zaledja za narekovanje (programi, ki opravijo prepisovanje), in iste bližnjice delujejo z vsakim od njih. Enega izbereš prek _Nastavitev > Privzete nastavitve > Narekovanje_ v meniju Omarchy. Izbira zaledja ga po potrebi namesti in nastavi za privzeto za narekovanje.

| Zaledje | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzeto pri svežih namestitvah v vseh drugih jezikih, uporablja obdelavo v oblaku brez prenosov modelov za delo brez povezave | Lastno okno z nastavitvami, v katerem izbereš obdelavo v oblaku ali lokalno obdelavo. Posodablja ga `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Privzeto pri svežih namestitvah v arabščini, kitajščini, nizozemščini, angleščini, francoščini, nemščini, grščini, italijanščini, japonščini, korejščini, poljščini, portugalščini, španščini in vietnamščini, in samo prepozna, katerega od njih govoriš. Deluje v celoti na tvojem računalniku, brez računa ali storitve v ozadju. Prenos velikosti 430MB, plus približno 440MB na Intel Panther Lake, kjer deluje na NPU. Odstrani tudi "um" in lažne začetke | Ničesar ni treba nastavljati. Medtem ko posluša, se glasba in videoposnetki ustavijo, v zgornji vrstici se prikaže ikona mikrofona in sij ob spodnjem robu okna sledi tvojemu glasu |
| [Voxtype](https://voxtype.io/) | Deluje na tvojem računalniku. Naloži osnovni angleški model, ki zavzame 150MB | Model spremeniš z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na tvojem računalniku. Med namestitvijo prenese svoj govorni model in deluje kot uporabniška storitev `hex.service` | Njegovo okno odpreš prek ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženeš `hex`, da spremeniš model in druge nastavitve |

Zaženi `omarchy default dictation`, da vidiš, katero je izbrano.

Nekaj stvari, ki jih moraš vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabiš skupaj z drugim modifikatorjem, zato za bližnjice, ki potrebujejo Alt, uporabi `Left Alt`.
- Pri razporeditvah tipkovnice, pri katerih je `Right Alt` AltGr, tudi kadar je taka razporeditev ena od tistih, med katerimi preklapljaš, ga za trenutek drži samega, da narekuješ. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka svoj znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjico za držanje in njegov lastni preklop nastavi na `Ctrl + Alt + Space`, tako da ostane ločen od tipk za snemanje v Omarchy. Superwhisper zahteva vsaj eno lastno bližnjico za snemanje, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija za Superwhisper.
- Če si narekovanje nastavil, preden je `Alt + Space` postal privzeta bližnjica, imaš morda še vedno `F9` za govorjenje ob pritisku ali `Super + Ctrl + X` za preklop narekovanja. Podokno agentov uporablja tudi `Super + Ctrl + X`. Da te tipke sprostiš za aplikacije in podokno, odstrani vse podedovane vezave tipk za narekovanje pod _Nastavitev > Tipkovnica > Vezave tipk_.

Za svoje bližnjice in skripte uporabi `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrano zaledje poskrbi za snemanje in prepisovanje.

### Dodajanje drugega zaledja

Dodatna zaledja se lahko vključijo brez spreminjanja Omarchy:

- Zagotovi izvedljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejme `start`, `stop` in `toggle` ter se takoj vrne, ob napaki pa vrne status, ki ni nič. `stop` mora uspeti, kadar je ponudnik nedejaven ali ni na voljo.
- Zagotovi `omarchy-install-dictation-<backend>` za namestitev; zažene ga `omarchy default dictation <backend>`. Konfigurira ponudnika in po uspešni namestitvi pokliče `omarchy-dictation-use <backend>`, ki ustavi prejšnje zaledje in shrani izbiro.
- Imena zaledij uporabljajo male črke, števke in vezaje.
- Prek razširitve menija Omarchy dodaj vnos v meni Privzete nastavitve, ki pokliče ta izbirnik.
- Izbirna integracija z namizjem lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
