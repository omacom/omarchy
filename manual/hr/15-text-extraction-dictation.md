# Izdvajanje teksta i diktiranje

Dva su načina da dođete do teksta bez tipkanja: izvucite ga iz bilo čega na zaslonu ili ga izgovorite.

### Izdvajanje teksta

Pritisnite `Super + Ctrl + Print Screen` da biste odabrali područje na zaslonu za izdvajanje teksta. Tesseract, OCR (prepoznavanje teksta) pogon otvorenog koda, potom će taj odabir brzo pretvoriti u tekst i smjestiti ga u međuspremnik. Zatim samo pritisnite `Super + V` za lijepljenje. Nalazi se i pod _Trigger > Capture_ u izborniku Omarchy, s ostatkom [alata za snimanje](14-screenshots-recording.md).

Ovo je vrlo korisno za hvatanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove na web-stranicama.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Držite `Right Alt` i govorite, a izdiktirani će se tekst pojaviti u fokusiranom području za unos. Ili pritisnite `Alt + Space` da biste počeli diktirati i ponovno da biste prestali.

Podržana su četiri pozadinska programa za diktiranje (programi koji obavljaju transkripciju), a isti prečaci rade sa svakim od njih. Jedan odaberite pod _Setup > Dictation > Engine_ u izborniku Omarchy. Odabirom se pozadinski program instalira ako je potrebno i postaje zadani za diktiranje.

| Pozadinski program | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na novim instalacijama na svim ostalim jezicima, koristi obradu u oblaku bez preuzimanja izvanmrežnih modela | Vlastiti prozor s postavkama, u kojem birate obradu u oblaku ili lokalnu obradu. Ažurnim ga održava `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Zadani na novim instalacijama na arapskom, kineskom, nizozemskom, engleskom, francuskom, njemačkom, grčkom, talijanskom, japanskom, korejskom, poljskom, portugalskom, španjolskom i vijetnamskom, a sam čuje koji od njih govorite. Radi u potpunosti na vašem računalu, bez računa i bez pozadinske usluge. Preuzimanje od 430MB, plus oko 440MB na Intel Panther Lake, gdje radi na NPU-u. Uklanja i „um” i krive početke | Ništa ne treba postavljati. Tipka sve odjednom kad stanete, ili dok govorite uz _Setup > Dictation > Live_. Imena i pojmove koje pogrešno prepoznaje navedite pod _Setup > Dictation > Words_, jedan po retku. Dok sluša, glazba i videozapisi pauziraju, ikona mikrofona prikazuje se u gornjoj traci, a sjaj prati vaš glas uz dno prozora |
| [Voxtype](https://voxtype.io/) | Radi na vašem računalu. Učitava osnovni engleski model koji zauzima 150MB | Model promijenite pomoću `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na vašem računalu. Svoj model govora preuzima tijekom postavljanja i radi kao korisnička usluga `hex.service` | Njegov prozor otvorite iz ikone u sistemskoj paleti u gornjoj traci ili pokretanjem `hex` da biste promijenili model i ostale postavke |

Pokrenite `omarchy default dictation` da biste vidjeli koji je odabran.

Nekoliko stvari koje treba znati o tipkama:

- `Right Alt` pokreće diktiranje i kad se koristi zajedno s drugom modifikatorskom tipkom, pa za prečace koji trebaju Alt koristite `Left Alt`.
- Kod rasporeda tipkovnice kod kojih je `Right Alt` AltGr, uključujući i kad je takav raspored onaj na koji prebacujete, držite ga samog na trenutak da biste diktirali. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje njezin znak.
- Odabirom Superwhispera onemogućuje se njegov vlastiti prečac za držanje i njegovo se vlastito prebacivanje postavlja na `Ctrl + Alt + Space`, čime ostaje odvojen od tipki za snimanje u Omarchyju. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nije potrebna nikakva konfiguracija Superwhispera u `~/.config/hypr/`.
- Ako ste diktiranje postavili prije nego što je `Alt + Space` postao zadani, možda još uvijek imate `F9` za push-to-talk ili `Super + Ctrl + X` za uključivanje i isključivanje diktiranja. Ploča agenata također koristi `Super + Ctrl + X`. Da biste te tipke oslobodili za aplikacije i ploču, uklonite sve zastarjele poveznice za diktiranje pod _Setup > Keyboard > Keybindings_.

Za vlastite prečace i skripte koristite `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Odabrani pozadinski program brine se za snimanje i transkripciju.

### Dodavanje drugog pozadinskog programa

Dodatni pozadinski programi mogu se integrirati bez mijenjanja Omarchyja:

- Osigurajte izvršnu datoteku naziva `omarchy-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i brzo se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kad je pružatelj u mirovanju ili nedostupan.
- Osigurajte `omarchy-install-dictation-<backend>` za postavljanje; `omarchy default dictation <backend>` ga pokreće. On konfigurira pružatelja i nakon uspješnog postavljanja poziva `omarchy-dictation-use <backend>`, čime zaustavlja prethodni pozadinski program i sprema odabir.
- Nazivi pozadinskih programa koriste mala slova, znamenke i crtice.
- Dodajte stavku izbornika pod `setup.dictation.engine` putem proširenja izbornika Omarchy za pozivanje tog odabirnika.
- Izborna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
