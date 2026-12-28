# Izdvajanje teksta i diktiranje

Dva su načina da dođete do teksta bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` za odabir područja na zaslonu za izdvajanje teksta. Tesseract, mehanizam za OCR (prepoznavanje teksta) otvorenog koda, potom će taj odabir brzo pretvoriti u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, s ostalim [alatima za snimanje](14-screenshots-recording.md).

To je vrlo korisno za preuzimanje adresa iz podnožja slika ili brojeva telefona ugrađenih u naslove na web-stranicama.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite pritisnut `Right Alt` i govorite, a izdiktirani će se tekst pojaviti u fokusiranom području za unos kad pustite tipku. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su četiri pozadinska sustava za diktiranje (programi koji obavljaju prijepis), a isti tipkovnički prečaci rade sa svakim od njih. Jedan odaberite putem _Setup > Defaults > Dictation_ u izborniku Omarchy. Odabirom pozadinskog sustava on se instalira ako je potrebno i postaje zadani za diktiranje.

| Pozadinski sustav | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama, koristi obradu u oblaku bez preuzimanja modela za izvanmrežni rad | Njegov vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažurnim ga održava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Radi u potpunosti na vašem računalu, bez računa i bez pozadinske usluge. Preuzimanje od 420MB. Također uklanja „umove” i krive početke, samo na engleskom | Nema ničega za postavljanje. Dok sluša, u gornjoj se traci prikazuje ikona mikrofona, a sjaj prati vaš glas uz dno prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Model promijenite naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Svoj govorni model preuzima tijekom postavljanja i radi kao korisnička usluga `hex.service` | Njegov prozor otvorite putem ikone programske trake u gornjoj traci ili pokretanjem `hex` kako biste promijenili model i ostale postavke |

Pokrenite `omarchy default dictation` da vidite koji je odabran.

Nekoliko stvari koje trebate znati o tipkama:

- `Right Alt` također pokreće diktiranje kad se koristi zajedno s drugim modifikatorom, pa za tipkovničke prečace koji trebaju Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kad je takav raspored onaj na koji se prebacujete, držite ga samog na trenutak za diktiranje. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabirom Superwhisper onemogućuje se njegov vlastiti prečac za držanje i njegovo se vlastito prebacivanje postavlja na `Ctrl + Alt + Space`, čime ostaje odvojen od Omarchy tipki za snimanje. Superwhisper zahtijeva barem jedan vlastiti tipkovnički prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nikakva konfiguracija za Superwhisper nije potrebna u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za uključivanje i isključivanje diktiranja. Panel agenata također koristi `Super + Ctrl + X`. Kako biste te tipke oslobodili za aplikacije i panel, uklonite sve zastarjele poveznice za diktiranje pod _Setup > Keyboard > Keybindings_.

Za vlastite tipkovničke prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski sustav brine se za snimanje i prijepis.

### Dodavanje još jednog pozadinskog sustava

Dodatni pozadinski sustavi mogu se integrirati bez mijenjanja Omarchy:

- Osigurajte izvršnu datoteku pod nazivom `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i brzo se vraća, sa statusom različitim od nule u slučaju neuspjeha. `stop` mora uspjeti kad je davatelj usluge neaktivan ili nedostupan.
- Osigurajte `omarchy-install-dictation-<backend>` za postavljanje; pokreće ga `omarchy default dictation <backend>`. On konfigurira davatelja usluge i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni pozadinski sustav i sprema odabir.
- Nazivi pozadinskih sustava koriste mala slova, znamenke i spojnice.
- Dodajte stavku u izborniku Defaults putem proširenja izbornika Omarchy koja poziva taj izbornik za odabir.
- Neobvezna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
