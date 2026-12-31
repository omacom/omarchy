# Izvlačenje teksta i diktiranje

Dva načina da dobijete tekst bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izvlačenje teksta

Pritisnite `Super + Ctrl + Print Screen` za odabir područja na zaslonu za izvlačenje teksta. Tesseract, mehanizam otvorenog koda za OCR (prepoznavanje teksta), brzo će zatim pretvoriti taj odabir u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, s ostatkom [alata za snimanje](14-screenshots-recording.md).

To je vrlo korisno za preuzimanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-stranica.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite pritisnut `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su tri pozadinska sustava za diktiranje (programi koji obavljaju transkripciju), a isti prečaci rade sa svakim od njih. Odaberite jedan putem _Setup > Dictation > Engine_ u izborniku Omarchy. Odabir pozadinskog sustava instalira ga po potrebi i postavlja ga kao zadani za diktiranje.

| Pozadinski sustav | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama na svim ostalim jezicima, gdje ga prvim pritiskom na `Alt + Space` instalirate (preuzimanje od 65MB). Koristi obradu u oblaku bez preuzimanja izvanmrežnih modela | Vlastiti prozor postavki, u kojem birate obradu u oblaku ili lokalnu obradu. Ažurira ga `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani na svježim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, i sam prepoznaje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Uklanja i „hm“-ove i lažne početke | Nema ničega za postavljanje. Tipka sve odjednom kad stanete, ili dok govorite uz _Setup > Dictation > Live_. Imena u prozoru u koji diktirate ispadaju točno, jer čita prozor dok govorite, bez pohranjivanja ili slanja bilo čega. Druga imena i pojmove koje pogrešno prepoznaje navedite pod _Setup > Dictation > Words_, po jedan u svaki redak. Dok sluša, glazba i videozapisi se pauziraju, ikona mikrofona prikazuje se u gornjoj traci, a sjaj prati vaš glas duž dna prozora |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Tijekom postavljanja preuzima svoj model govora i radi kao korisnička usluga `hex.service` | Otvorite njegov prozor s ikone u ladici u gornjoj traci ili pokretanjem `hex` za promjenu modela i drugih postavki |

Pokrenite `omarchy default dictation` da biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također pokreće diktiranje kad se koristi zajedno s drugom modifikacijskom tipkom, pa za prečace kojima treba Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kad je takav raspored onaj na koji se prebacujete, držite ga samostalno na trenutak za diktiranje. AltGr pritisnut zajedno s drugom tipkom i dalje tipka njezin znak.
- Odabir Superwhispera onemogućuje njegov vlastiti prečac za držanje i postavlja njegovo vlastito prebacivanje na `Ctrl + Alt + Space`, držeći ga odvojeno od tipki za snimanje Omarchyja. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nije potrebna nikakva konfiguracija Superwhispera u `~/.config/hypr/`.
- Ako ste postavili diktiranje prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za pritisni-za-govor ili `Super + Ctrl + X` za uključivanje i isključivanje diktiranja. Ploča agenata također koristi `Super + Ctrl + X`. Da biste oslobodili te tipke za aplikacije i ploču, uklonite sve stare poveznice za diktiranje pod _Setup > Keyboard > Keybindings_.

Za vlastite prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski sustav upravlja snimanjem i transkripcijom.

### Dodavanje drugog pozadinskog sustava

Dodatni pozadinski sustavi mogu se integrirati bez mijenjanja Omarchyja:

- Osigurajte izvršnu datoteku naziva `omarchy-dictation-<backend>` na `PATH`-u koja prihvaća `start`, `stop` i `toggle` i brzo se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kad je pružatelj u mirovanju ili nedostupan.
- Osigurajte `omarchy-install-dictation-<backend>` za postavljanje; `omarchy default dictation <backend>` ga pokreće. On konfigurira pružatelja i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, što zaustavlja prethodni pozadinski sustav i sprema odabir.
- Nazivi pozadinskih sustava koriste mala slova, znamenke i crtice.
- Dodajte stavku izbornika pod `setup.dictation.engine` putem proširenja izbornika Omarchy za pozivanje tog birača.
- Neobavezna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
