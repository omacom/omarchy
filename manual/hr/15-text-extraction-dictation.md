# Izdvajanje teksta i diktiranje

Dva načina da dođete do teksta bez tipkanja: izvučete ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` da biste odabrali područje na zaslonu za izdvajanje teksta. Tesseract, program otvorenog koda za OCR (prepoznavanje teksta), zatim će brzo pretvoriti taj odabir u tekst i staviti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Okidač > Snimanje_ u izborniku Omarchy, s ostatkom [alata za snimanje](14-screenshots-recording.md).

To je vrlo korisno za hvatanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-stranica.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos. Ili pritisnite `Alt + Space` da biste počeli diktirati i ponovno da biste prestali.

Podržana su četiri pozadinska programa za diktiranje (programi koji obavljaju transkripciju), a isti prečaci rade sa svakim od njih. Odaberite jedan putem _Postavke > Diktiranje > Mehanizam_ u izborniku Omarchy. Odabirom pozadinskog programa instalira ga se ako je potrebno i postavlja kao zadanog za diktiranje.

| Pozadinski program | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama na svim ostalim jezicima, gdje ga prvo pritiskanje `Alt + Space` instalira (preuzimanje od 65MB). Koristi obradu u oblaku bez izvanmrežnog preuzimanja modela | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažurira ga `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani na svježim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, a sam prepoznaje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Također uklanja „um” i lažne početke | Nema ničega za postavljanje. Tekst upisuje odjednom kada prestanete, ili dok govorite uz _Postavke > Diktiranje > Uživo_. Imena u prozoru u koji diktirate ispadaju točno, jer čita prozor dok govorite, a da ništa ne pohranjuje niti šalje. Ostala imena i pojmove koje pogrešno prepozna navedite pod _Postavke > Diktiranje > Riječi_, po jedno u svaki redak. Dok sluša, glazba i videozapisi se pauziraju, u gornjoj se traci prikazuje ikona mikrofona, a sjaj prati vaš glas uz dno prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Model promijenite s `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Tijekom postavljanja preuzima svoj govorni model i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor s ikone u području obavijesti u gornjoj traci ili pokretanjem `hex` da biste promijenili model i ostale postavke |

Pokrenite `omarchy default dictation` da biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također pokreće diktiranje kada se koristi zajedno s drugim modifikatorom, pa za prečace kojima treba Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kada je takav raspored onaj na koji se prebacujete, držite ga samog na trenutak da biste diktirali. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabir Superwhispera onemogućuje njegov vlastiti prečac za držanje i postavlja njegovo vlastito prebacivanje na `Ctrl + Alt + Space`, držeći ga odvojeno od Omarchyjevih tipki za snimanje. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nije potrebna nikakva konfiguracija Superwhispera u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za pritisni-za-govor ili `Super + Ctrl + X` za uključivanje i isključivanje diktiranja. Ploča s agentima također koristi `Super + Ctrl + X`. Da biste te tipke oslobodili za aplikacije i ploču, uklonite sva naslijeđena povezivanja tipki za diktiranje pod _Postavke > Tipkovnica > Povezivanja tipki_.

Za vlastite prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski program upravlja snimanjem i transkripcijom.

### Dodavanje još jednog pozadinskog programa

Dodatni pozadinski programi mogu se integrirati bez mijenjanja Omarchyja:

- Omogućite izvršnu datoteku pod nazivom `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i odmah se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kada je pružatelj u mirovanju ili nedostupan.
- Omogućite `omarchy-install-dictation-<backend>` za postavljanje; pokreće ga `omarchy default dictation <backend>`. Konfigurira pružatelja i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni pozadinski program i sprema odabir.
- Nazivi pozadinskih programa koriste mala slova, znamenke i crtice.
- Dodajte stavku izbornika pod `setup.dictation.engine` putem proširenja izbornika Omarchy da biste pozvali taj birač.
- Neobavezna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
