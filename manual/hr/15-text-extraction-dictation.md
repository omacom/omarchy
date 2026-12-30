# Izvlačenje teksta i diktiranje

Dva su načina da dobijete tekst bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izvlačenje teksta

Pritisnite `Super + Ctrl + Print Screen` da biste odabrali područje na zaslonu za izvlačenje teksta. Tesseract, mehanizam za OCR (prepoznavanje teksta) otvorenog koda, zatim će taj odabir brzo pretvoriti u tekst i smjestiti ga u međuspremnik. Nakon toga samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, zajedno s ostatkom [alata za snimanje](14-screenshots-recording.md).

To je vrlo korisno za preuzimanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove na web-stranicama.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su četiri pozadinska sustava za diktiranje (programi koji obavljaju transkripciju), a isti prečaci rade sa svakim od njih. Odaberite jedan putem _Setup > Defaults > Dictation_ u izborniku Omarchy. Odabirom pozadinskog sustava on se po potrebi instalira i postaje zadani za diktiranje.

| Pozadinski sustav | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama na svim ostalim jezicima, koristi obradu u oblaku bez preuzimanja izvanmrežnih modela | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažurnim ga održava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani na svježim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, a sam prepoznaje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Uklanja i „um” i lažne početke | Nema ničega za postavljanje. Tipka sve odjednom kad stanete ili dok govorite uz `omarchy dictation live on`. Dok sluša, glazba i videozapisi pauziraju se, ikona mikrofona prikazuje se u gornjoj traci, a sjaj prati vaš glas uz dno prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni model za engleski koji zauzima 150MB | Model promijenite naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Svoj govorni model preuzima tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor klikom na ikonu u području obavijesti u gornjoj traci ili pokretanjem naredbe `hex` da biste promijenili model i ostale postavke |

Pokrenite `omarchy default dictation` da biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također pokreće diktiranje kad se koristi zajedno s drugim modifikatorom, pa za prečace kojima treba Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` ujedno AltGr, uključujući i kad je takav raspored onaj na koji se prebacujete, držite ga samog na trenutak da biste diktirali. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabirom sustava Superwhisper onemogućuje se njegov vlastiti prečac za držanje i njegovo se vlastito prebacivanje postavlja na `Ctrl + Alt + Space`, čime ostaje odvojen od Omarchyjevih tipki za snimanje. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. U `~/.config/hypr/` nije potrebna nikakva konfiguracija za Superwhisper.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za uključivanje i isključivanje diktiranja. Ploča s agentima također koristi `Super + Ctrl + X`. Da biste te tipke oslobodili za aplikacije i ploču, uklonite sva naslijeđena povezivanja tipki za diktiranje pod _Setup > Keyboard > Keybindings_.

Za vlastite prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski sustav upravlja snimanjem i transkripcijom.

### Dodavanje drugog pozadinskog sustava

Dodatni pozadinski sustavi mogu se integrirati bez mijenjanja sustava Omarchy:

- Osigurajte izvršnu datoteku pod nazivom `omarchy-dictation-<backend>` u `PATH` koja prihvaća `start`, `stop` i `toggle` i brzo se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kad je pružatelj u mirovanju ili nedostupan.
- Osigurajte `omarchy-install-dictation-<backend>` za postavljanje; pokreće ga `omarchy default dictation <backend>`. On konfigurira pružatelja i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni pozadinski sustav i sprema odabir.
- Nazivi pozadinskih sustava koriste mala slova, znamenke i crtice.
- Dodajte stavku izbornika Defaults putem proširenja izbornika Omarchy kojom se poziva taj odabirnik.
- Neobavezna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
