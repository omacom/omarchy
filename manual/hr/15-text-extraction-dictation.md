# Izdvajanje teksta i diktiranje

Dva načina za dobivanje teksta bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` za odabir područja na zaslonu za izdvajanje teksta. Tesseract, program otvorenog koda za OCR (prepoznavanje teksta), zatim će brzo pretvoriti taj odabir u tekst i staviti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, s ostalim [alatima za snimanje](14-screenshots-recording.md).

To je vrlo korisno za kopiranje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-stranica.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite pritisnut `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom polju za unos. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su četiri pozadinska programa za diktiranje (programi koji obavljaju transkripciju), a iste tipkovničke prečice rade sa svakim od njih. Odaberite jedan putem _Setup > Defaults > Dictation_ u izborniku Omarchy. Odabir pozadinskog programa instalira ga po potrebi i postavlja ga kao zadanog za diktiranje.

| Pozadinski program | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama na svim ostalim jezicima, koristi obradu u oblaku bez preuzimanja izvanmrežnih modela | Vlastiti prozor postavki u kojem birate obradu u oblaku ili lokalnu obradu. Ažurira ga `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani na svježim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, a sam prepoznaje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Također uklanja „hm” i lažne početke | Nema ništa za postavljanje. Tipka dok govorite ili sve odjednom kad zaustavite pomoću `omarchy dictation live off`. Dok sluša, glazba i videozapisi se pauziraju, ikona mikrofona prikazuje se u gornjoj traci, a sjaj prati vaš glas uz dno prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Promijenite model pomoću `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Preuzima svoj govorni model tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor iz ikone u ladici u gornjoj traci ili pokretanjem `hex` za promjenu modela i ostalih postavki |

Pokrenite `omarchy default dictation` da vidite koji je odabran.

Nekoliko stvari koje trebate znati o tipkama:

- `Right Alt` također pokreće diktiranje kad se koristi zajedno s drugim modifikatorom, pa za tipkovničke prečice koje trebaju Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kad je takav raspored jedan od onih na koje se prebacujete, držite ga samostalno na trenutak za diktiranje. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabir Superwhispera onemogućuje njegovu vlastitu prečicu za držanje i postavlja njegovu vlastitu prečicu za uključivanje/isključivanje na `Ctrl + Alt + Space`, držeći je odvojenom od Omarchyjevih tipki za snimanje. Superwhisper zahtijeva barem jednu vlastitu prečicu za snimanje, a njegova prečica za otkazivanje ostaje dostupna. Nikakva konfiguracija Superwhispera nije potrebna u `~/.config/hypr/`.
- Ako ste postavili diktiranje prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za uključivanje/isključivanje diktiranja. Ploča agenata također koristi `Super + Ctrl + X`. Da oslobodite te tipke za aplikacije i ploču, uklonite sve naslijeđene poveznice diktiranja pod _Setup > Keyboard > Keybindings_.

Za vlastite tipkovničke prečice i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski program obrađuje snimanje i transkripciju.

### Dodavanje drugog pozadinskog programa

Dodatni pozadinski programi mogu se integrirati bez mijenjanja Omarchyja:

- Pružite izvršnu datoteku naziva `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i brzo se vraća, sa statusom različitim od nule pri neuspjehu. `stop` mora uspjeti kad je pružatelj neaktivan ili nedostupan.
- Pružite `omarchy-install-dictation-<backend>` za postavljanje; `omarchy default dictation <backend>` ga pokreće. Konfigurira pružatelja i poziva `omarchy-dictation-use <backend>` nakon uspješnog postavljanja, što zaustavlja prethodni pozadinski program i sprema odabir.
- Nazivi pozadinskih programa koriste mala slova, znamenke i crtice.
- Dodajte unos u izbornik Defaults putem proširenja izbornika Omarchy za pozivanje tog selektora.
- Izborna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
