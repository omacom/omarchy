# Teme

Tema odjednom postavlja boje i pozadinu cijelog sustava. Omarchy dolazi s trideset prelijepih tema. Možete birati među njima putem _Izgled > Tema > Odaberi_ u izborniku Omarchyja (`Super + Space`) ili izravno skočiti na birač tema pomoću `Super + Ctrl + T`.

Svaka tema oblikuje radnu površinu, terminal, Neovim, Activity Monitor (btop), vaš preglednik (Chrome, Chromium, Edge ili Brave) i cijelu ljusku Omarchyja: gornju traku, izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaslon za zaključavanje. Za Obsidian morate ručno odabrati temu Omarchy putem _Izgled > Teme_ unutar aplikacije.

Teme imaju skup pozadinskih slika između kojih možete birati pomoću `Super + Ctrl + W`. Pogledajte [pozadine](40-backgrounds.md) za dodavanje vlastitih.

_Vintage Machines_ je zasebna kartica pri kraju. Pritisnite `Enter` da je otvorite i odaberete između _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ i _Omac OS X_, koji cijelu radnu površinu pretvaraju u drugo računalo, s vlastitim ikonama, pokazivačima, naslovnim trakama, trakom, čuvarom zaslona i zaslonom za zaključavanje. `Escape` vraća natrag.

Posljednja kartica, _Još tema_, otvara teme koje je izradila zajednica na [themes.omarchy.org](https://themes.omarchy.org). Tipkajte za pretraživanje i pritisnite `Enter` da instalirate onu koju ste odabrali i prijeđete na nju. _Izgled > Tema > Ažuriraj_ dohvaća njihove najnovije verzije. Možete i [izraditi vlastitu temu](43-making-your-own-theme.md).

### Pokazivači miša

Otvorite _Izgled > Pokazivači > Odaberi_ da pregledate skupove u vašim trenutnim bojama. **Kite**, zadani, ima presavijeni pokazivač i prsten koji se vrti. **Arcade** uparuje stepenaste rubove i pješčani sat od piksela s ikonama Arcade. **Monolith** je onaj trijezni: klin bez repa, ravni rubovi i oštri kutovi posvuda te prsten od blokova za čekanje. Sva tri slijede vaše boje kad mijenjate teme. Odaberite **Adwaita** da se vratite na standardni pokazivač.

Teme pokazivača koje sami instalirate, iz paketa ili u `~/.local/share/icons`, pojavljuju se u istom biraču s vlastitim pregledom. Zadržavaju vlastite boje.

Možete pokrenuti i `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instalirajte skup iz Git repozitorija pod _Izgled > Pokazivači > Instaliraj_ ili pomoću `omarchy cursors install <git-url>`. Da uklonite jedan, upotrijebite _Izgled > Pokazivači > Ukloni_ ili `omarchy cursors remove <name>`. Uklanjanje aktivnog skupa vraća Kite.

Pokazivač radne površine mijenja se odmah. Ako prozor i dalje prikazuje prethodni pokazivač, zatvorite i ponovno otvorite aplikaciju iz pokretača. Qt, Electron, XWayland i Flatpak aplikacije mogu zadržati pokazivač koji su učitale pri pokretanju. Terminal koji ste već otvorili može prethodni odabir proslijediti svojim podređenim procesima.

### Ikone aplikacija

Ikone u pokretaču aplikacija i na docku nacrtane su u bojama vaše teme, pa se mijenjaju zajedno s njom. Dolaze iz skupa ikona, koji birate odvojeno od teme pod _Izgled > Ikone > Odaberi_, iz pregleda svakog skupa, na isti način na koji birate temu:

- _Papercraft_ je zadani: sve što dolazi instalirano, nacrtano u jednom stilu. Aplikacije poznate po svom logotipu, poput Chrome, HEY ili YouTube, zadržavaju njegov oblik i preuzimaju boje teme.
- _Arcade_ crta iste aplikacije kao 8-bitnu umjetnost piksela, kao što bi to činila stara igraća konzola.
- _Cutout_ ih crta kao upečatljive ručno izrezane otiske s rubom od papira. To je skup s kojim dolazi _Bound_.
- _Original_ prikazuje svaku aplikaciju s ikonom koju joj je dao njezin autor.

#### Instaliranje i izrada skupova ikona

Skup ikona koji je izradio netko drugi možete instalirati pomoću _Izgled > Ikone > Instaliraj_ (ili `omarchy icons install <git url>`), a ponovno ga ukloniti pod _Izgled > Ikone > Ukloni_. _Izgled > Ikone > Ažuriraj_ dohvaća najnoviju verziju skupova koje ste instalirali.

Da izradite vlastiti, stavite svoje ikone u `~/.config/omarchy/icons/<name>/`, jednu datoteku po aplikaciji, nazvanu prema retku `Icon=` u `.desktop` datoteci aplikacije (njenom unosu u pokretaču):

- Datoteka koja završava na `.svg` prikazuje se kakva jest.
- Datoteka koja završava na `.svg.tpl` crta se u bojama teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ili `{{ icon_orange }}` tamo gdje ide boja.
- Dodajte `preview.png` da svoj skup prikažete u biraču. Bez njega Omarchy crta pregled iz vaših ikona.

Zadani skup u `/usr/share/omarchy/icons/papercraft/` dobro je mjesto za početak. Da promijenite jednu ikonu zadanog skupa, stavite svoju verziju u `~/.config/omarchy/icons/papercraft/`.

### Pokretanje i prijava

Zaslon koji traži lozinku vašeg diska kad se računalo pokreće i zaslon za prijavu također slijede temu. Svaki put kad promijenite temu, oni preuzimaju njenu pozadinu, boje teksta, naglaska i crvenu boju te njenu vlastitu sliku umjesto logotipa Omarchyja ako je ima, pa nema zasebnog dizajna otključavanja koji treba birati. Tema može imati i sliku za zaslon gašenja. Na računalima Apple Silicon Mac zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
