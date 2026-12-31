# Ekstrakcija teksta i diktiranje

Dva načina da dođete do teksta bez tipkanja: izvučete ga iz bilo čega na zaslonu ili ga izgovorite.

### Ekstrakcija teksta

Pritisnite `Super + Ctrl + Print Screen` kako biste odabrali područje na zaslonu za ekstrakciju teksta. Tesseract, OCR (mehanizam za prepoznavanje teksta) otvorenog koda, zatim će brzo pretvoriti taj odabir u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Okidač > Snimanje_ u izborniku Omarchy, zajedno s ostalim [alatima za snimanje](14-screenshots-recording.md).

To je vrlo korisno za preuzimanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove na web-mjestima.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite `Right Alt` i govorite, a izdiktirani tekst pojavit će se u fokusiranom području za unos. Ili pritisnite `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su dva pozadinska programa za diktiranje (programi koji obavljaju transkripciju), a iste tipkovničke prečice rade s oba. Jedan odaberite putem _Postavljanje > Diktiranje > Pogonski program_ u izborniku Omarchy. Odabirom pozadinskog programa instalira ga se ako je potrebno i postavlja kao zadanog za diktiranje.

| Pozadinski program | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama na svakom drugom jeziku, gdje ga pritisak na `Alt + Space` prvi put instalira (preuzimanje od 65MB). Koristi obradu u oblaku bez izvanmrežnog preuzimanja modela | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažuriranim ga održava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani na svježim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, a sam čuje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa ili pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU. Također uklanja "um" i lažne početke | Nema ništa za postavljanje. Tipka sve odjednom kad stanete ili dok govorite uz _Postavljanje > Diktiranje > Uživo_. Imena u prozoru u koji diktirate ispadaju ispravno jer čita prozor dok govorite, bez pohranjivanja ili slanja ičega. Druga imena i pojmove koje pogrešno prepoznaje navedite pod _Postavljanje > Diktiranje > Riječi_, po jedan u svaki redak. Dok sluša, glazba i videozapisi pauziraju se, ikona mikrofona prikazuje se u gornjoj traci, a sjaj prati vaš glas uz dno prozora |

Pokrenite `omarchy default dictation` kako biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` također pokreće diktiranje kad se koristi zajedno s drugim modifikatorom, pa za tipkovničke prečice koje trebaju Alt koristite `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući kad je takav raspored jedan na koji se prebacujete, držite ga samostalno na trenutak za diktiranje. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje svoj znak.
- Odabirom Superwhisper onemogućuje se njegova vlastita tipkovnička prečica za držanje i njegovo vlastito prebacivanje postavlja na `Ctrl + Alt + Space`, čime ostaje odvojen od tipki za snimanje u Omarchy. Superwhisper zahtijeva barem jednu vlastitu tipkovničku prečicu za snimanje, a njegova tipkovnička prečica za otkazivanje ostaje dostupna. Nije potrebna nikakva konfiguracija za Superwhisper u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za pritisni-za-govor ili `Super + Ctrl + X` za prebacivanje diktiranja. Ploča s agentima također koristi `Super + Ctrl + X`. Kako biste te tipke oslobodili za aplikacije i ploču, uklonite sva naslijeđena povezivanja za diktiranje pod _Postavljanje > Tipkovnica > Povezivanja tipki_.

Za vlastite tipkovničke prečice i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski program upravlja snimanjem i transkripcijom.

### Dodavanje drugog pozadinskog programa

Dodatni pozadinski programi mogu se integrirati bez mijenjanja Omarchy:

- Osigurajte izvršnu datoteku imena `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i odmah se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kad je pružatelj u mirovanju ili nedostupan.
- Osigurajte `omarchy-install-dictation-<backend>` za postavljanje; `omarchy default dictation <backend>` ga pokreće. Konfigurira pružatelja i poziva `omarchy-dictation-use <backend>` nakon uspješnog postavljanja, čime zaustavlja prethodni pozadinski program i sprema odabir.
- Imena pozadinskih programa koriste mala slova, znamenke i crtice.
- Dodajte stavku izbornika pod `setup.dictation.engine` putem proširenja izbornika Omarchy za pozivanje tog odabirnika.
- Neobavezna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
