# Teme

Tema odjednom postavlja boje i pozadinu cijelog sustava. Omarchy dolazi s dvadeset i tri prekrasne teme. Među njima možete birati putem _Izgled > Tema_ u izborniku Omarchy (`Super + Space`) ili izravno skočiti na birač tema pomoću `Super + Ctrl + T`.

Svaka tema oblikuje radnu površinu, terminal, Neovim, Activity Monitor (btop), vaš preglednik (Chrome, Chromium, Edge ili Brave) i cijelu ljusku Omarchyja: gornju traku, izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaslon za zaključavanje. Za Obsidian morate ručno odabrati temu Omarchy putem _Izgled > Teme_ unutar aplikacije.

Teme imaju skup pozadinskih slika između kojih možete birati pomoću `Super + Ctrl + W`. Pogledajte [pozadine](40-backgrounds.md) za dodavanje vlastitih.

Još više tema možete pronaći na [stranici s dodatnim temama](https://omarchy.org/themes/) ili čak [izraditi vlastitu temu](43-making-your-own-theme.md).

### Pokazivači miša

Otvorite _Izgled > Pokazivači_ da biste pregledali skupove u svojim trenutnim bojama. **Kite** ima preklopljeni pokazivač i prsten koji se okreće. **Arcade** spaja stepenaste rubove i pješčani sat od piksela s ikonama Arcade. Oba prate vaše boje kada mijenjate teme. Odaberite **Adwaita** za povratak na standardni pokazivač.

Teme pokazivača koje sami instalirate, iz paketa ili u `~/.local/share/icons`, pojavljuju se u istom biraču s vlastitim pregledom. Zadržavaju svoje boje.

Možete pokrenuti i `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instalirajte skup iz Git repozitorija pod _Instaliraj > Stil > Pokazivači_ ili pomoću `omarchy cursors install <git-url>`. Da biste ga uklonili, upotrijebite _Ukloni > Pokazivači_ ili `omarchy cursors remove <name>`. Uklanjanje aktivnog skupa vraća Adwaitu.

Pokazivač na radnoj površini mijenja se odmah. Ako prozor i dalje prikazuje prethodni pokazivač, zatvorite aplikaciju i ponovno je otvorite iz pokretača. Aplikacije Qt, Electron, XWayland i Flatpak mogu zadržati pokazivač koji su učitale pri pokretanju. Terminal koji ste već imali otvoren može prethodni izbor proslijediti svojim podređenim procesima.

### Ikone aplikacija

Ikone u pokretaču aplikacija i na docku nacrtane su u bojama vaše teme, pa se mijenjaju zajedno s njom. Dolaze iz skupa ikona, koji birate odvojeno od teme pod _Izgled > Ikone_, iz pregleda svakog skupa, na isti način na koji birate temu:

- _Papercraft_ je zadani: sve što dolazi instalirano, nacrtano u jednom stilu. Aplikacije poznate po svom logotipu, poput Chrome, HEY ili YouTube, zadržavaju svoj oblik i preuzimaju boje teme.
- _Arcade_ crta iste aplikacije kao 8-bitnu pikselnu grafiku, kao što bi to činila stara igraća konzola.
- _Original_ prikazuje svaku aplikaciju s ikonom koju joj je dao njezin tvorac.

#### Instaliranje i izrada skupova ikona

Skup ikona koji je izradio netko drugi možete instalirati pomoću _Instaliraj > Stil > Ikone_ (ili `omarchy icons install <git url>`), a ponovno ga ukloniti pod _Ukloni > Ikone_. _Ažuriraj > Dodatne ikone_ dohvaća najnoviju verziju skupova koje ste instalirali.

Da biste izradili vlastiti, stavite svoje ikone u `~/.config/omarchy/icons/<name>/`, jednu datoteku po aplikaciji, nazvanu prema retku `Icon=` u `.desktop` datoteci aplikacije (njezinu unosu u pokretaču):

- Datoteka koja završava s `.svg` prikazuje se kakva jest.
- Datoteka koja završava s `.svg.tpl` crta se u bojama teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ili `{{ icon_orange }}` gdje ide boja.
- Dodajte `preview.png` da biste svoj skup prikazali u biraču. Bez njega Omarchy crta pregled iz vaših ikona.

Zadani skup u `/usr/share/omarchy/icons/papercraft/` dobro je mjesto za početak. Da biste promijenili jednu ikonu zadanog skupa, stavite svoju verziju u `~/.config/omarchy/icons/papercraft/`.

### Pokretanje i prijava

Zaslon koji traži lozinku vašeg diska kada se računalo pokrene i zaslon za prijavu također prate temu. Svaki put kada promijenite temu, oni preuzimaju njezinu pozadinu, tekst, naglasnu i crvenu boju, pa ne postoji zaseban dizajn otključavanja koji treba birati. Na Macovima s Apple Siliconom zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

![Zaslon za lozinku diska u tri teme, svaka s logotipom Omarchyja i poljem za lozinku u bojama te teme](images/themes-login.webp)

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
