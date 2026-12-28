# Teme

Tema odjednom postavlja boje i pozadinu cijelog sustava. Omarchy dolazi s dvadeset i tri prekrasne teme. Između njih možete birati putem _Izgled > Tema > Odaberi_ u izborniku Omarchy (`Super + Space`) ili izravno skočiti na odabir teme pomoću `Super + Ctrl + T`.

Svaka tema oblikuje radnu površinu, terminal, Neovim, Activity Monitor (btop), vaš preglednik (Chrome, Chromium, Edge ili Brave) i cijelu ljusku Omarchy: gornju traku, izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Za Obsidian morate ručno odabrati temu Omarchy putem _Izgled > Teme_ unutar aplikacije.

Teme imaju skup pozadinskih slika između kojih možete birati pomoću `Super + Ctrl + W`. Pogledajte [pozadine](40-backgrounds.md) za dodavanje vlastitih.

Posljednja kartica, _Više tema_, otvara teme koje je izradila zajednica na [themes.omarchy.org](https://themes.omarchy.org). Upišite za pretraživanje i pritisnite `Enter` da biste instalirali onu koju ste odabrali i prebacili se na nju. _Izgled > Tema > Ažuriraj_ dohvaća njihove najnovije verzije. Možete i [izraditi vlastitu temu](43-making-your-own-theme.md).

### Pokazivači miša

Otvorite _Izgled > Pokazivači > Odaberi_ da biste pregledali skupove u svojim trenutačnim bojama. **Kite**, zadani, ima presavijeni pokazivač i prsten koji se okreće. **Arcade** spaja stepenaste rubove i pješčani sat od piksela s ikonama Arcade. **Monolith** je onaj trezveni: klin bez repa, ravni rubovi i oštri kutovi posvuda te prsten od blokova za čekanje. Sva tri slijede vaše boje kada mijenjate teme. Odaberite **Adwaita** za povratak na standardni pokazivač.

Teme pokazivača koje sami instalirate, iz paketa ili u `~/.local/share/icons`, pojavljuju se u istom odabiru sa svojim pregledom. Zadržavaju vlastite boje.

Možete pokrenuti i `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instalirajte skup iz Git repozitorija pod _Izgled > Pokazivači > Instaliraj_ ili pomoću `omarchy cursors install <git-url>`. Da biste jedan uklonili, upotrijebite _Izgled > Pokazivači > Ukloni_ ili `omarchy cursors remove <name>`. Uklanjanje aktivnog skupa vraća Kite.

Pokazivač na radnoj površini mijenja se odmah. Ako prozor i dalje prikazuje prethodni pokazivač, zatvorite i ponovno otvorite aplikaciju iz pokretača. Qt, Electron, XWayland i Flatpak aplikacije mogu zadržati pokazivač koji su učitale pri pokretanju. Terminal koji ste već imali otvoren može prethodni izbor prenijeti na svoje podprocese.

### Ikone aplikacija

Ikone u pokretaču aplikacija i na docku nacrtane su u bojama vaše teme, pa se mijenjaju zajedno s njom. Dolaze iz skupa ikona, koji birate odvojeno od teme pod _Izgled > Ikone > Odaberi_, iz pregleda svakog skupa, na isti način na koji birate temu:

- _Papercraft_ je zadani: sve što dolazi instalirano, nacrtano u jednom stilu. Aplikacije poznate po svojem logotipu, kao što su Chrome, HEY ili YouTube, zadržavaju njegov oblik i preuzimaju boje teme.
- _Arcade_ crta iste aplikacije kao 8-bitnu pikselnu grafiku, kako bi to učinila stara igraća konzola.
- _Original_ prikazuje svaku aplikaciju s ikonom koju joj je dao njezin autor.

#### Instaliranje i izrada skupova ikona

Skup ikona koji je izradio netko drugi možete instalirati pomoću _Izgled > Ikone > Instaliraj_ (ili `omarchy icons install <git url>`), a ponovno ga ukloniti pod _Izgled > Ikone > Ukloni_. _Izgled > Ikone > Ažuriraj_ dohvaća najnoviju verziju skupova koje ste instalirali.

Da biste izradili vlastiti, stavite svoje ikone u `~/.config/omarchy/icons/<name>/`, jednu datoteku po aplikaciji, nazvanu prema retku `Icon=` u `.desktop` datoteci aplikacije (njezinom unosu u pokretaču):

- Datoteka koja završava s `.svg` prikazuje se kakva jest.
- Datoteka koja završava s `.svg.tpl` crta se u bojama teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ili `{{ icon_orange }}` gdje ide boja.
- Dodajte `preview.png` da biste svoj skup prikazali u odabiru. Bez nje Omarchy crta pregled iz vaših ikona.

Zadani skup u `/usr/share/omarchy/icons/papercraft/` dobro je mjesto za početak. Da biste promijenili jednu ikonu zadanog skupa, stavite svoju verziju u `~/.config/omarchy/icons/papercraft/`.

### Pokretanje i prijava

Zaslon koji traži lozinku vašeg diska kada se računalo pokreće i zaslon za prijavu također slijede temu. Svaki put kada promijenite temu, oni preuzimaju njezinu pozadinu, tekst, naglasnu i crvenu boju te njezinu vlastitu sliku umjesto logotipa Omarchy ako je ima, pa nema zasebnog dizajna otključavanja koji treba birati. Tema može imati i sliku za zaslon isključivanja. Na Apple Silicon Macovima zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

![Zaslon za lozinku diska u tri teme, svaka s logotipom Omarchy i poljem za lozinku u bojama te teme](images/themes-login.webp)

### Teme

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
