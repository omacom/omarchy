# Uobičajene prilagodbe

Ovo su male promjene koje ljudi najčešće rade na Omarchyju. Gdje se konfiguracijske datoteke nalaze i kako funkcioniraju, pogledajte [konfiguracijske datoteke](44-dotfiles.md).

Povremeno ažuriranje sustava mora vratiti neku konfiguraciju u izvorno stanje. Ako se to dogodi, vaše promjene nisu izgubljene, nego su smještene u datoteku `.bak.<timestamp>` pokraj izvorne.

Ako nešto zeznete, pojedinačnu konfiguraciju možete vratiti putem _Ažuriranje > Konfiguracija_ u izborniku Omarchy (`Super + Space`). Ako _stvarno_ zeznete sve, pogledajte [vraćanje na zadane postavke](44-dotfiles.md#resetting-to-the-defaults).

### Uvijek prikažite sve ikone palete sustava

Prema zadanim postavkama ikone palete sustava, poput Dropboxa, 1Passworda ili Steama, skrivene su iza strelice za proširenje palete u gornjoj traci, koja ih otkriva kad prijeđete pokazivačem preko nje. Ako želite da stalno budu izložene, desnom tipkom miša kliknite strelicu za proširenje da biste otvorili upravitelj ikona palete, zatim prikvačite ikone koje želite zadržati vidljivima. Možete sakriti i one koje nikad ne želite vidjeti.

### Zaobljeni kutovi prozora

Omarchyjev zadani dizajn ima četvrtaste kutove, ali ako to želite malo ublažiti, odaberite _Izgled > Prozori > Kutovi > Zaobljeni_ u izborniku Omarchy ili pokrenite `omarchy hyprland corners rounded`. _Tema_ vraća na ono što tema koristi.

Da biste odabrali vlastiti radijus, ostanite na _Tema_ (`omarchy hyprland corners theme`), jer se Zaobljeni i Oštri učitavaju nakon vaše konfiguracije i nadjačavaju je. Zatim odkomentirajte zaobljivanje u `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Uklonite razmake između prozora

Na zaslonima prijenosnih računala neki ljudi radije ne troše nijedan piksel na razmake između prozora (pa čak ni na gornju traku, koju možete isključiti kombinacijom `Super + Shift + Space`). Isključite sve razmake i obrube putem _Izgled > Prozori > Razmaci isključeni_ u izborniku Omarchy ili kombinacijom `Super + Shift + Backspace`. Ostaju isključeni dok ih ponovno ne uključite.

### Kako da stvari budu lakše vidljive

Omarchy ima nekoliko postavki za slučajeve kad je zaslon teško čitljiv ili pretrpan:

- **Zumirajte cijeli zaslon.** `Super + Ctrl + Z` zumira mjesto na kojem je pokazivač, a pogled prati pokazivač dok ga pomičete. Pritisnite je ponovno za još više, a `Super + Ctrl + Alt + Z` da biste se vratili skroz natrag.
- **Veći tekst posvuda.** Ploča zaslona u gornjoj traci ima postavku veličine teksta koja skalira tekst u Omarchyjevim vlastitim izbornicima i pločama, u aplikacijama i u terminalima, a da sve ostalo ne čini većim. `omarchy display text size 16` radi to iz terminala, a `omarchy display text size reset` vraća na staro.
- **Uvećajte sve.** `Super + /` povećava skaliranje zaslona za jedan korak, a `Super + Alt + /` ga smanjuje za jedan korak. Pogledajte [monitori](34-monitors.md).
- **Bez pokreta.** _Izgled > Animacije isključene_ u izborniku Omarchy isključuje animacije, zamućenje i sjene.
- **Neprozirni prozori.** _Izgled > Prozori > Neprozirnost > Neprozirno_ sprječava da se išta providi iza onoga što čitate.
- **Diktiranje umjesto tipkanja.** Držite `Right Alt` i govorite. Pogledajte [diktiranje](15-text-extraction-dictation.md).

Omarchy ne dolazi s čitačem zaslona, zaslonskom tipkovnicom ni ljepljivim tipkama.

### Jezik i regija

Omarchy govori 50 jezika, isti skup kao omarchy.org, a engleski je zadani. Da biste se prebacili, otvorite izbornik Omarchy i idite na _Postavljanje > Regija > Jezik_ ili pokrenite `omarchy language <code>` u terminalu (`omarchy language list` prikazuje kodove). Izbornik, radna površina i Omarchyjeve vlastite obavijesti odmah mijenjaju jezik, a svaka aplikacija koju poslije otvorite također ga slijedi. Aplikacije koje su već bile otvorene prebacuju se čim ih ponovno pokrenete.

![Izbornik Omarchy koji se prebacuje između engleskog, katalonskog, grčkog, poljskog i singaleškog](images/language-menu.webp)

Da biste zadržali jezik, ali datume, vremena, brojeve, novac, mjerne jedinice i veličine papira pisali onako kako to čini druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberite regiju pod _Postavljanje > Regija > Formati_, gdje svaki izbor prikazuje uzorak, ili pokrenite `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Isto kao jezik_ vraća na formate samog jezika. Kao i promjena jezika, dopire do aplikacija koje poslije otvorite.

Omarchy dolazi u dva izdanja. Kinesko izdanje ima Omarchyjeva kineska zrcala (poslužitelje s kojih se preuzimaju ažuriranja) i aplikacije koje rade u kontinentalnoj Kini umjesto onih blokiranih, zajedno s njihovim tipkovničkim prečacima. Globalno izdanje je sve ostalo. Instalacijski program bira kinesko izdanje na temelju vremenske zone kontinentalne Kine.

Da biste se prebacili, odaberite _Kina_ ili _Globalno_ pod _Postavljanje > Regija > Izdanje_ ili pokrenite `omarchy region set cn` ili `omarchy region set global`. Odmah dodaje aplikacije i tipkovničke prečace tog izdanja i ažurira sustav s njegovih zrcala; razvojni alati kao što su npm, pip i Go slijede nakon vašeg sljedećeg ponovnog pokretanja.
