# Izdvajanje teksta i diktiranje

Dva su načina da dođete do teksta bez tipkanja: izvučete ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` kako biste odabrali područje na zaslonu za izdvajanje teksta. Tesseract, mehanizam otvorenog koda za OCR (prepoznavanje teksta), zatim će taj odabir brzo pretvoriti u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, zajedno s ostalim [alatima za snimanje](14-screenshots-recording.md).

To je vrlo korisno za hvatanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-stranica.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite pritisnut `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su četiri pozadinska sustava za diktiranje (programi koji obavljaju transkripciju), a iste tipkovničke prečice rade sa svakim od njih. Odaberite jedan putem _Setup > Defaults > Dictation_ u izborniku Omarchy. Odabir pozadinskog sustava instalira ga ako je potrebno i postavlja ga kao zadanog za diktiranje.

| Backend | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na novim instalacijama na svim ostalim jezicima, koristi obradu u oblaku bez preuzimanja modela za izvanmrežni rad | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažuriranim ga održava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani na novim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, a sam prepoznaje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Također uklanja "um" i lažne početke | Nema se što postavljati. Tipka pri svakoj stanci dok govorite. Dok sluša, glazba i videozapisi se pauziraju, ikona mikrofona prikazuje se na gornjoj traci, a sjaj prati vaš glas uz dno prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni model za engleski jezik koji zauzima 150MB | Promijenite model naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Preuzima svoj govorni model tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor s ikone u sistemskoj traci na gornjoj traci ili pokretanjem naredbe `hex` kako biste promijenili model i ostale postavke |

Pokrenite `omarchy default dictation` kako biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također pokreće diktiranje kada se koristi zajedno s drugom modifikatorskom tipkom, pa za tipkovničke prečice kojima treba Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kada je takav raspored jedan od onih na koje se prebacujete, držite ga samog na trenutak kako biste diktirali. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabir sustava Superwhisper onemogućuje njegovu vlastitu prečicu za držanje i postavlja njegovo vlastito uključivanje/isključivanje na `Ctrl + Alt + Space`, čime ga drži odvojenim od tipki za snimanje u Omarchyju. Superwhisper zahtijeva barem jednu vlastitu prečicu za snimanje, a njegova prečica za otkazivanje ostaje dostupna. Nije potrebna nikakva konfiguracija za Superwhisper u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za uključivanje/isključivanje diktiranja. Panel agenata također koristi `Super + Ctrl + X`. Kako biste te tipke oslobodili za aplikacije i panel, uklonite sve naslijeđene veze za diktiranje pod _Setup > Keyboard > Keybindings_.

Za vlastite tipkovničke prečice i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski sustav brine se o snimanju i transkripciji.

### Dodavanje drugog pozadinskog sustava

Dodatni pozadinski sustavi mogu se integrirati bez mijenjanja Omarchyja:

- Omogućite izvršnu datoteku pod nazivom `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i brzo završava, sa statusom različitim od nule u slučaju neuspjeha. `stop` mora uspjeti kada je pružatelj neaktivan ili nedostupan.
- Omogućite `omarchy-install-dictation-<backend>` za postavljanje; pokreće ga `omarchy default dictation <backend>`. On konfigurira pružatelja i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni pozadinski sustav i sprema odabir.
- Nazivi pozadinskih sustava koriste mala slova, znamenke i crtice.
- Dodajte unos u izbornik Defaults putem proširenja izbornika Omarchy kako biste pozvali taj alat za odabir.
- Dodatna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
