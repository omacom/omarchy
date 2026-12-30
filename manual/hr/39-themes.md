# Teme

Tema odjednom postavlja boje i pozadinu cijelog sustava. Omarchy dolazi s trideset prekrasnih tema. Možete birati između njih putem _Appearance > Theme > Choose_ u izborniku Omarchy (`Super + Space`) ili izravno otići na birač tema pomoću `Super + Ctrl + T`.

Svaka tema oblikuje radnu površinu, terminal, Neovim, Activity Monitor (btop), vaš preglednik (Chrome, Chromium, Edge ili Brave) i cijelu Omarchy ljusku: gornju traku, izbornik, obavijesti, skočne prozore za glasnoću i svjetlinu te zaslon za zaključavanje. Za Obsidian morate ručno odabrati temu Omarchy putem _Appearance > Themes_ unutar aplikacije.

Teme imaju skup pozadinskih slika između kojih možete birati pomoću `Super + Ctrl + W`. Pogledajte [pozadine](40-backgrounds.md) za dodavanje vlastitih.

_Vintage Machines_ zasebna je kartica pri samom kraju. Pritisnite `Enter` da je otvorite i odaberete između _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ i _Omac OS X_, koje cijelu radnu površinu pretvaraju u drugo računalo, s vlastitim ikonama, pokazivačima, naslovnim trakama, trakom, čuvarom zaslona i zaslonom za zaključavanje. `Escape` vraća natrag.

Posljednja kartica, _More themes_, otvara teme koje je izradila zajednica na [themes.omarchy.org](https://themes.omarchy.org). Tipkajte za pretraživanje i pritisnite `Enter` da instalirate onu koju ste odabrali i prijeđete na nju. _Appearance > Theme > Update_ dohvaća njihove najnovije verzije. Možete i [izraditi vlastitu temu](43-making-your-own-theme.md).

### Pokazivači miša

Otvorite _Appearance > Cursors > Choose_ da biste pregledali skupove u svojim trenutačnim bojama. **Kite**, zadani, ima preklopljeni pokazivač i prsten koji se vrti. **Arcade** spaja stepenaste rubove i pješčani sat od piksela s ikonama Arcade. **Monolith** je onaj trijezni: klin bez repa, ravni rubovi i oštri kutovi posvuda te prsten od blokova za čekanje. Sva tri prate vaše boje kad mijenjate teme. Odaberite **Adwaita** da se vratite na standardni pokazivač.

Teme pokazivača koje sami instalirate, iz paketa ili u `~/.local/share/icons`, pojavljuju se u istom biraču s vlastitim pregledom. Zadržavaju vlastite boje.

Možete pokrenuti i `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instalirajte skup iz Git repozitorija pod _Appearance > Cursors > Install_ ili pomoću `omarchy cursors install <git-url>`. Da biste jedan uklonili, upotrijebite _Appearance > Cursors > Remove_ ili `omarchy cursors remove <name>`. Uklanjanje aktivnog skupa vraća Kite.

Pokazivač na radnoj površini mijenja se odmah. Ako prozor i dalje prikazuje prethodni pokazivač, zatvorite aplikaciju i ponovno je otvorite iz pokretača. Qt, Electron, XWayland i Flatpak aplikacije mogu zadržati pokazivač koji su učitale pri pokretanju. Terminal koji već imate otvoren može prethodni odabir prenijeti na svoje podprocese.

### Ikone aplikacija

Ikone u pokretaču aplikacija i na docku nacrtane su u bojama vaše teme, pa se mijenjaju zajedno s njom. Dolaze iz skupa ikona, koji birate odvojeno od teme pod _Appearance > Icons > Choose_, iz pregleda svakog skupa, na isti način na koji birate temu:

- _Papercraft_ je zadani: sve što dolazi instalirano, nacrtano u jednom stilu. Aplikacije poznate po svom logotipu, kao što su Chrome, HEY ili YouTube, zadržavaju svoj oblik i poprimaju boje teme.
- _Arcade_ crta iste aplikacije kao 8-bitnu pikselnu grafiku, kao što bi to učinila stara igraća konzola.
- _Original_ prikazuje svaku aplikaciju s ikonom koju joj je dao njezin tvorac.

#### Instaliranje i izrada skupova ikona

Skup ikona koji je izradio netko drugi možete instalirati pomoću _Appearance > Icons > Install_ (ili `omarchy icons install <git url>`), a ponovno ga ukloniti pod _Appearance > Icons > Remove_. _Appearance > Icons > Update_ dohvaća najnoviju verziju skupova koje ste instalirali.

Da biste izradili vlastiti, stavite svoje ikone u `~/.config/omarchy/icons/<name>/`, jednu datoteku po aplikaciji, nazvanu prema retku `Icon=` u datoteci `.desktop` te aplikacije (njezinu unosu u pokretaču):

- Datoteka koja završava s `.svg` prikazuje se kakva jest.
- Datoteka koja završava s `.svg.tpl` crta se u bojama teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ili `{{ icon_orange }}` na mjesto gdje ide boja.
- Dodajte `preview.png` da biste svoj skup prikazali u biraču. Bez njega Omarchy crta pregled iz vaših ikona.

Zadani skup u `/usr/share/omarchy/icons/papercraft/` dobro je mjesto od kojeg možete krenuti. Da biste promijenili jednu ikonu zadanog skupa, stavite svoju verziju u `~/.config/omarchy/icons/papercraft/`.

### Pokretanje i prijava

Zaslon koji traži lozinku vašeg diska kad se računalo pokreće i zaslon za prijavu također prate temu. Svaki put kad promijenite temu, oni preuzimaju njezinu pozadinu, boju teksta, boju naglaska i crvenu boju te njezinu vlastitu sliku umjesto logotipa Omarchy ako je ima, pa ne postoji zaseban dizajn za otključavanje koji treba birati. Tema može imati i sliku za zaslon za isključivanje. Na Apple Silicon Mac računalima zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

![Zaslon za lozinku diska u tri teme, svaki s logotipom Omarchy i poljem za lozinku u bojama te teme](images/themes-login.webp)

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
