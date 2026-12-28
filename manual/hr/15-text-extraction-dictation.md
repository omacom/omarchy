# Izdvajanje teksta i diktiranje

Dva načina da dođete do teksta bez tipkanja: izdvojite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` da biste odabrali područje na zaslonu za izdvajanje teksta. Tesseract, program otvorenog koda za OCR (optičko prepoznavanje znakova), zatim će brzo pretvoriti taj odabir u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, zajedno s ostalim [alatima za snimanje](14-screenshots-recording.md).

To je vrlo korisno za preuzimanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-mjesta.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite pritisnutu tipku `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos kad je pustite. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su četiri pozadinska programa za diktiranje (programi koji obavljaju transkripciju), a isti prečaci rade sa svakim od njih. Odaberite jedan putem _Setup > Defaults > Dictation_ u izborniku Omarchy. Odabirom pozadinskog programa on se po potrebi instalira i postaje zadani za diktiranje.

| Pozadinski program | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama, koristi obradu u oblaku bez izvanmrežnih preuzimanja modela | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažuran ostaje pomoću `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU. Također uklanja „um“ i pogrešne početke | Nema što podešavati. Dok sluša, ikona mikrofona prikazuje se u gornjoj traci, a sjaj prati vaš glas duž dna prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Promijenite model naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Preuzima svoj govorni model tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor iz ikone u sistemskoj traci u gornjoj traci ili pokretanjem `hex` za promjenu modela i ostalih postavki |

Pokrenite `omarchy default dictation` da biste vidjeli koji je odabran.

Nekoliko stvari koje trebate znati o tipkama:

- `Right Alt` također pokreće diktiranje kad se koristi zajedno s drugom modifikacijskom tipkom, pa za prečace kojima treba Alt koristite `Left Alt`.
- Na rasporedima tipkovnice gdje je `Right Alt` AltGr, uključujući i kad je takav raspored onaj na koji se prebacujete, držite je samu na trenutak za diktiranje. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje njezin znak.
- Odabirom Superwhisper onemogućuje se njegov vlastiti prečac držanjem i njegovo se vlastito prebacivanje postavlja na `Ctrl + Alt + Space`, čime ostaje odvojen od Omarchy tipki za snimanje. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za poništavanje ostaje dostupan. Nije potrebna nikakva konfiguracija za Superwhisper u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za prebacivanje diktiranja. Ploča s agentima također koristi `Super + Ctrl + X`. Da biste te tipke oslobodili za aplikacije i ploču, uklonite sve naslijeđene veze diktiranja pod _Setup > Keyboard > Keybindings_.

Za vlastite prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski program upravlja snimanjem i transkripcijom.

### Dodavanje drugog pozadinskog programa

Dodatni pozadinski programi mogu se integrirati bez mijenjanja Omarchy:

- Osigurajte izvršnu datoteku naziva `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i brzo se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kad je pružatelj u mirovanju ili nedostupan.
- Osigurajte `omarchy-install-dictation-<backend>` za postavljanje; pokreće ga `omarchy default dictation <backend>`. Konfigurira pružatelja i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni pozadinski program i sprema odabir.
- Nazivi pozadinskih programa koriste mala slova, znamenke i crtice.
- Dodajte unos u izbornik Defaults putem proširenja izbornika Omarchy za pozivanje tog odabirnika.
- Neobavezna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
