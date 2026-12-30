# Teme

Tema odjednom postavlja boje i pozadinu cijelog sustava. Omarchy dolazi s dvadeset devet prekrasnih tema. Možete birati među njima putem _Appearance > Theme > Choose_ u izborniku Omarchyja (`Super + Space`) ili izravno otvoriti birač tema pomoću `Super + Ctrl + T`.

Svaka tema oblikuje radnu površinu, terminal, Neovim, Activity Monitor (btop), vaš preglednik (Chrome, Chromium, Edge ili Brave) i cijelu ljusku Omarchyja: gornju traku, izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaključani zaslon. Za Obsidian morate ručno odabrati temu Omarchy putem _Appearance > Themes_ unutar aplikacije.

Teme imaju skup pozadinskih slika među kojima možete birati pomoću `Super + Ctrl + W`. Pogledajte [pozadine](40-backgrounds.md) za dodavanje vlastitih.

_Vintage Machines_ zasebna je kartica pri kraju. Pritisnite `Enter` da je otvorite i odaberete između _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ i _Omac OS X_, koje cijelu radnu površinu pretvaraju u drugo računalo, s vlastitim ikonama, pokazivačima, naslovnim trakama, trakom, čuvarom zaslona i zaključanim zaslonom. `Escape` vraća natrag.

Posljednja kartica, _More themes_, otvara teme koje je izradila zajednica na [themes.omarchy.org](https://themes.omarchy.org). Upišite pojam za pretraživanje i pritisnite `Enter` da instalirate odabranu temu i prebacite se na nju. _Appearance > Theme > Update_ dohvaća njihove najnovije verzije. Možete i [izraditi vlastitu temu](43-making-your-own-theme.md).

### Pokazivači miša

Otvorite _Appearance > Cursors > Choose_ da pregledate skupove u svojim trenutačnim bojama. **Kite**, zadani, ima presavijeni pokazivač i prsten koji se vrti. **Arcade** uparuje stepenaste rubove i pješčani sat od piksela s ikonama Arcade. **Monolith** je trezveni: klin bez repa, ravni rubovi i oštri kutovi posvuda te prsten od blokova za čekanje. Sva tri slijede vaše boje kad mijenjate teme. Odaberite **Adwaita** za povratak na standardni pokazivač.

Teme pokazivača koje sami instalirate, iz paketa ili u `~/.local/share/icons`, pojavljuju se u istom biraču s vlastitim pregledom. Zadržavaju vlastite boje.

Možete pokrenuti i `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instalirajte skup iz Git repozitorija pod _Appearance > Cursors > Install_ ili pomoću `omarchy cursors install <git-url>`. Za uklanjanje jednog upotrijebite _Appearance > Cursors > Remove_ ili `omarchy cursors remove <name>`. Uklanjanje aktivnog skupa vraća Kite.

Pokazivač na radnoj površini mijenja se odmah. Ako prozor i dalje prikazuje prethodni pokazivač, zatvorite i ponovno otvorite aplikaciju iz pokretača. Qt, Electron, XWayland i Flatpak aplikacije mogu zadržati pokazivač koji su učitale pri pokretanju. Terminal koji ste već imali otvoren može prethodni odabir prenijeti na svoje podređene procese.

### Ikone aplikacija

Ikone u pokretaču aplikacija i na docku nacrtane su u bojama vaše teme, pa se mijenjaju zajedno s njom. Dolaze iz skupa ikona, koji birate odvojeno od teme pod _Appearance > Icons > Choose_, iz pregleda svakog skupa, na isti način na koji birate temu:

- _Papercraft_ je zadani: sve što dolazi instalirano, nacrtano u jednom stilu. Aplikacije poznate po svom logotipu, poput Chromea, HEY-a ili YouTubea, zadržavaju njegov oblik i preuzimaju boje teme.
- _Arcade_ iste aplikacije crta kao 8-bitnu pikselnu grafiku, kako bi to činila stara igraća konzola.
- _Original_ svaku aplikaciju prikazuje s ikonom koju joj je dao njezin autor.

#### Instaliranje i izrada skupova ikona

Skup ikona koji je izradio netko drugi možete instalirati pomoću _Appearance > Icons > Install_ (ili `omarchy icons install <git url>`), a ponovno ga ukloniti pod _Appearance > Icons > Remove_. _Appearance > Icons > Update_ dohvaća najnoviju verziju skupova koje ste instalirali.

Da izradite vlastiti, stavite svoje ikone u `~/.config/omarchy/icons/<name>/`, jednu datoteku po aplikaciji, nazvanu prema retku `Icon=` u `.desktop` datoteci aplikacije (njenom unosu u pokretaču):

- Datoteka koja završava s `.svg` prikazuje se kakva jest.
- Datoteka koja završava s `.svg.tpl` crta se u bojama teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ili `{{ icon_orange }}` tamo gdje ide boja.
- Dodajte `preview.png` da svoj skup prikažete u biraču. Bez njega Omarchy crta pregled iz vaših ikona.

Zadani skup u `/usr/share/omarchy/icons/papercraft/` dobro je mjesto za početak. Da promijenite jednu ikonu zadanog skupa, stavite svoju verziju u `~/.config/omarchy/icons/papercraft/`.

### Pokretanje i prijava

Zaslon koji traži lozinku vašeg diska kad se računalo pokrene i zaslon za prijavu također slijede temu. Svaki put kad promijenite temu, preuzimaju njezinu pozadinu, boje teksta, naglaska i crvenu boju te njezinu vlastitu sliku umjesto logotipa Omarchyja ako je ima, pa nema zasebnog dizajna za otključavanje koji treba birati. Tema može imati i sliku za zaslon gašenja. Na Macovima s Apple Siliconom zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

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
