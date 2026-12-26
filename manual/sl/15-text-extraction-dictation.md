# Pridobivanje besedila in narekovanje

Dva načina, kako dobiti besedilo brez tipkanja: izluščite ga iz česar koli na zaslonu ali ga izgovorite.

### Pridobivanje besedila

Pritisnite `Super + Ctrl + Print Screen`, da izberete območje na zaslonu za pridobivanje besedila. Tesseract, odprtokodni pogon OCR (za prepoznavanje besedila), bo ta izbor nato hitro pretvoril v besedilo in ga odložil v odložišče. Nato samo pritisnite `Super + V`, da ga prilepite. Na voljo je tudi pod _Sprožilec > Zajem_ v meniju Omarchy, skupaj z ostalimi [orodji za zajem](14-screenshots-recording.md).

To je zelo uporabno za pobiranje naslovov iz nog slik ali telefonskih številk, vdelanih v naslove spletnih strani.

![Obvestilo, ki potrjuje, da je bilo besedilo iz izbora kopirano v odložišče](images/text-extraction.webp)

### Narekovanje

Držite `Right Alt` in govorite, in ko spustite, se narekovano besedilo prikaže v osredotočenem vnosnem polju. Ali pa pritisnite `Alt + Space`, da začnete narekovati, in znova, da prenehate.

Podprti so trije zaledni programi za narekovanje (programi, ki opravijo prepisovanje) in iste bližnjice delujejo z vsakim od njih. Enega izberete prek _Nastavitev > Privzete nastavitve > Narekovanje_ v meniju Omarchy. Izbira zalednega programa ga po potrebi namesti in nastavi kot privzetega za narekovanje.

| Zaledni program | Kako deluje | Nastavitve |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Privzet pri novih namestitvah, uporablja obdelavo v oblaku brez prenosov modelov za uporabo brez povezave | Lastno okno z nastavitvami, v katerem izberete obdelavo v oblaku ali lokalno obdelavo. Posodobljen ostaja z `omarchy update` |
| [Voxtype](https://voxtype.io/) | Deluje na vašem računalniku. Naloži osnovni angleški model, ki zasede 150MB | Model spremenite z `voxtype setup model`, druge nastavitve pa v `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Deluje na vašem računalniku. Svoj govorni model prenese med nastavitvijo in deluje kot uporabniška storitev `hex.service` | Njegovo okno odprete z ikone v sistemski vrstici v zgornji vrstici ali tako, da zaženete `hex`, in v njem spremenite model in druge nastavitve |

Zaženite `omarchy default dictation`, da vidite, kateri je izbran.

Nekaj stvari, ki jih morate vedeti o tipkah:

- `Right Alt` zažene narekovanje tudi, ko ga uporabite skupaj z drugo modifikacijsko tipko, zato za bližnjice, ki potrebujejo Alt, uporabite `Left Alt`.
- Pri razporeditvah tipkovnice, kjer je `Right Alt` AltGr, tudi kadar je takšna razporeditev ena od tistih, med katerimi preklapljate, ga za trenutek držite samega, da narekujete. AltGr, pritisnjen skupaj z drugo tipko, še vedno vtipka svoj znak.
- Izbira Superwhisper onemogoči njegovo lastno bližnjico za držanje in njegov lastni preklop nastavi na `Ctrl + Alt + Space`, tako da ostane ločen od snemalnih tipk Omarchy. Superwhisper zahteva vsaj eno lastno snemalno bližnjico, njegova bližnjica za preklic pa ostane na voljo. V `~/.config/hypr/` ni potrebna nobena konfiguracija Superwhisper.
- Če ste narekovanje nastavili, preden je `Alt + Space` postal privzet, imate morda še vedno `F9` za pritisni-in-govori ali `Super + Ctrl + X` za preklop narekovanja. Plošča agentov uporablja tudi `Super + Ctrl + X`. Če želite ti tipki sprostiti za aplikacije in ploščo, odstranite vse podedovane vezave za narekovanje pod _Nastavitev > Tipkovnica > Bližnjice na tipkovnici_.

Za lastne bližnjice in skripte uporabite `omarchy dictation start`, `omarchy dictation stop` in `omarchy dictation toggle`. Izbrani zaledni program poskrbi za snemanje in prepis.

### Dodajanje drugega zalednega programa

Dodatni zaledni programi se lahko vključijo brez spreminjanja Omarchy:

- Zagotovite izvedljivo datoteko z imenom `omarchy-dictation-<backend>` na `PATH`, ki sprejme `start`, `stop` in `toggle` ter se takoj vrne, ob neuspehu pa z neničelnim statusom. `stop` mora uspeti, kadar je ponudnik nedejaven ali ni na voljo.
- Zagotovite `omarchy-install-dictation-<backend>` za nastavitev; zažene ga `omarchy default dictation <backend>`. Ponudnika konfigurira in po uspešni nastavitvi pokliče `omarchy-dictation-use <backend>`, kar ustavi prejšnji zaledni program in shrani izbiro.
- Imena zalednih programov uporabljajo male črke, številke in vezaje.
- Prek razširitve menija Omarchy dodajte vnos v meni Privzete nastavitve, ki pokliče ta izbirnik.
- Neobvezna namizna integracija lahko živi v `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
