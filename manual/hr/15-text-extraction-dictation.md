# Izdvajanje teksta i diktiranje

Dva načina da dođete do teksta bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` za odabir područja na zaslonu za izdvajanje teksta. Tesseract, OCR (program za prepoznavanje teksta) otvorenog koda, zatim će brzo pretvoriti taj odabir u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, zajedno s ostalim [alatima za snimanje](14-screenshots-recording.md).

To je vrlo korisno za kopiranje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-stranica.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite pritisnut `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos kada pustite tipku. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su četiri backenda za diktiranje (programi koji obavljaju transkripciju), a isti tipkovnički prečaci rade sa svakim od njih. Odaberite jedan putem _Setup > Defaults > Dictation_ u izborniku Omarchy. Odabir backenda instalira ga ako je potrebno i čini ga zadanim za diktiranje.

| Backend | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama, koristi obradu u oblaku bez preuzimanja offline modela | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažurira ga `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Također izbacuje „um” i lažne početke | Ništa nije potrebno postaviti. Dok sluša, glazba i videozapisi se pauziraju, ikona mikrofona prikazuje se u gornjoj traci, a sjaj prati vaš glas duž dna prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Promijenite model naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Preuzima svoj govorni model tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor iz ikone palete u gornjoj traci ili pokretanjem naredbe `hex` za promjenu modela i ostalih postavki |

Pokrenite `omarchy default dictation` da vidite koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također pokreće diktiranje kada se koristi zajedno s drugom modifikatorskom tipkom, pa za tipkovničke prečace koji trebaju Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kada je takav raspored onaj na koji se prebacujete, držite ga samog na trenutak za diktiranje. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabir Superwhispera onemogućuje njegov vlastiti prečac za držanje i postavlja njegovo vlastito prebacivanje na `Ctrl + Alt + Space`, čime ga drži odvojenim od tipki za snimanje u Omarchyju. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nije potrebna nikakva konfiguracija Superwhispera u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za prebacivanje diktiranja. Ploča agenata također koristi `Super + Ctrl + X`. Da biste te tipke oslobodili za aplikacije i ploču, uklonite sve naslijeđene poveznice za diktiranje pod _Setup > Keyboard > Keybindings_.

Za vlastite tipkovničke prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani backend obavlja snimanje i transkripciju.

### Dodavanje drugog backenda

Dodatni backendi mogu se integrirati bez mijenjanja Omarchyja:

- Navedite izvršnu datoteku pod nazivom `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i odmah se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kada je pružatelj neaktivan ili nedostupan.
- Navedite `omarchy-install-dictation-<backend>` za postavljanje; `omarchy default dictation <backend>` ga pokreće. On konfigurira pružatelja i poziva `omarchy-dictation-use <backend>` nakon uspješnog postavljanja, što zaustavlja prethodni backend i sprema odabir.
- Nazivi backenda koriste mala slova, znamenke i crtice.
- Dodajte stavku izbornika Defaults putem proširenja izbornika Omarchy za pozivanje tog birača.
- Opcijska integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
