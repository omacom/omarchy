# Izdvajanje teksta i diktiranje

Dva načina da dođete do teksta bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` da biste odabrali područje na zaslonu za izdvajanje teksta. Tesseract, program otvorenog koda za OCR (prepoznavanje teksta), zatim će brzo pretvoriti taj odabir u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Okidač > Snimanje_ u izborniku Omarchy, zajedno s ostatkom [alata za snimanje](14-screenshots-recording.md).

Ovo je vrlo korisno za hvatanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-stranica.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite `Right Alt` i govorite, a diktirani tekst pojavit će se u fokusiranom području za unos. Ili pritisnite `Alt + Space` da biste započeli diktiranje i ponovno da biste ga zaustavili.

Podržana su četiri sustava za diktiranje (programi koji obavljaju prepisivanje), a isti prečaci rade sa svakim od njih. Odaberite jedan putem _Postavljanje > Diktiranje > Sustav_ u izborniku Omarchy. Odabir sustava instalira ga ako je potrebno i postavlja ga kao zadani za diktiranje.

| Sustav | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani odabir pri novim instalacijama na svim ostalim jezicima, koristi obradu u oblaku bez preuzimanja izvanmrežnih modela | Vlastiti prozor postavki, u kojem birate obradu u oblaku ili lokalnu obradu. Ažuran ga održava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani odabir pri novim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, a sam čuje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Uklanja i „hm“ i lažne početke | Nema što postavljati. Tipka sve odjednom kad stanete, ili dok govorite uz _Postavljanje > Diktiranje > Uživo_. Imena u prozoru u koji diktirate ispadaju točno, jer čita prozor dok govorite, a da ništa ne pohranjuje ni ne šalje. Navedite druga imena i pojmove koje pogrešno prepoznaje pod _Postavljanje > Diktiranje > Riječi_, po jedno u svaki redak. Dok sluša, glazba i videozapisi pauziraju se, ikona mikrofona prikazuje se na gornjoj traci, a sjaj prati vaš glas uz dno prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Promijenite model naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Preuzima svoj govorni model tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor iz ikone u ladici na gornjoj traci ili pokretanjem `hex` da biste promijenili model i ostale postavke |

Pokrenite `omarchy default dictation` da biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također započinje diktiranje kad se koristi zajedno s drugim modifikatorom, pa za prečace koji trebaju Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kad je takav raspored onaj na koji se prebacujete, držite ga samog trenutak da biste diktirali. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabir Superwhispera onemogućuje njegov vlastiti prečac za držanje i postavlja njegovo vlastito uključivanje/isključivanje na `Ctrl + Alt + Space`, čime ga drži odvojenim od Omarchyjevih tipki za snimanje. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nije potrebna nikakva konfiguracija Superwhispera u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda i dalje imate `F9` za govor uz držanje tipke ili `Super + Ctrl + X` za uključivanje/isključivanje diktiranja. Ploča agenata također koristi `Super + Ctrl + X`. Da biste te tipke oslobodili za aplikacije i ploču, uklonite sve naslijeđene veze tipki za diktiranje pod _Postavljanje > Tipkovnica > Veze tipki_.

Za vlastite prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani sustav obavlja snimanje i prepisivanje.

### Dodavanje još jednog sustava

Dodatni sustavi mogu se integrirati bez mijenjanja Omarchyja:

- Omogućite izvršnu datoteku naziva `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i odmah se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kad je pružatelj u mirovanju ili nedostupan.
- Omogućite `omarchy-install-dictation-<backend>` za postavljanje; pokreće ga `omarchy default dictation <backend>`. On konfigurira pružatelja i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni sustav i sprema odabir.
- Nazivi sustava koriste mala slova, znamenke i crtice.
- Dodajte stavku izbornika pod `setup.dictation.engine` putem proširenja izbornika Omarchy da biste pozvali taj odabirnik.
- Opcijska integracija radne površine može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
