# Izdvajanje teksta i diktiranje

Dva načina da dobijete tekst bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` da biste odabrali područje na zaslonu za izdvajanje teksta. Tesseract, motor za OCR (prepoznavanje teksta) otvorenog koda, zatim će brzo pretvoriti taj odabir u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, s ostatkom [alata za snimanje](14-screenshots-recording.md).

Ovo je vrlo korisno za hvatanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web stranica.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite pritisnut `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos kada pustite tipku. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su četiri pozadinska programa za diktiranje (programi koji obavljaju transkripciju), a isti prečaci rade sa svakim od njih. Odaberite jedan putem _Setup > Defaults > Dictation_ u izborniku Omarchy. Odabir pozadinskog programa instalira ga ako je potrebno i postavlja ga kao zadanog za diktiranje.

| Pozadinski program | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama, koristi obradu u oblaku bez preuzimanja izvanmrežnih modela | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažurnim ga održava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 420MB. Također uklanja "um" i pogrešne početke, samo na engleskom | Ništa za postavljanje. Ikona mikrofona prikazuje se u gornjoj traci dok sluša |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Promijenite model naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Preuzima svoj govorni model tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor iz ikone u traci sustava u gornjoj traci ili pokretanjem naredbe `hex` da biste promijenili model i ostale postavke |

Pokrenite `omarchy default dictation` da biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također pokreće diktiranje kada se koristi zajedno s drugim modifikatorom, pa za prečace koji trebaju Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` ujedno AltGr, uključujući i kada je takav raspored onaj na koji se prebacujete, držite ga samog na trenutak da biste diktirali. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabir programa Superwhisper onemogućuje njegov vlastiti prečac za držanje i postavlja njegovo vlastito prebacivanje na `Ctrl + Alt + Space`, držeći ga odvojenim od Omarchyjevih tipki za snimanje. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nije potrebna nikakva konfiguracija programa Superwhisper u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za prebacivanje diktiranja. Ploča s agentima također koristi `Super + Ctrl + X`. Da biste te tipke oslobodili za aplikacije i ploču, uklonite sve naslijeđene poveznice za diktiranje pod _Setup > Keyboard > Keybindings_.

Za vlastite prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski program upravlja snimanjem i transkripcijom.

### Dodavanje drugog pozadinskog programa

Dodatni pozadinski programi mogu se integrirati bez mijenjanja Omarchyja:

- Osigurajte izvršnu datoteku pod nazivom `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i odmah se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kada je pružatelj usluge neaktivan ili nedostupan.
- Osigurajte `omarchy-install-dictation-<backend>` za postavljanje; pokreće ga `omarchy default dictation <backend>`. On konfigurira pružatelja usluge i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni pozadinski program i sprema odabir.
- Nazivi pozadinskih programa koriste mala slova, znamenke i spojnice.
- Dodajte unos u izbornik Defaults putem proširenja izbornika Omarchy da biste pozvali taj birač.
- Izborna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
