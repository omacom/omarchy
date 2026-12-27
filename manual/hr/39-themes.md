# Teme

Tema odjednom određuje boje i pozadinu cijelog sustava. Omarchy dolazi s dvadeset i tri prekrasne teme. Među njima možete birati putem _Izgled > Tema > Odaberi_ u izborniku Omarchy (`Super + Space`) ili izravno prijeći na birač tema pomoću `Super + Ctrl + T`.

Svaka tema oblikuje radnu površinu, terminal, Neovim, Activity Monitor (btop), vaš preglednik (Chrome, Chromium, Edge ili Brave) i cijelu ljusku Omarchyja: gornju traku, izbornik, obavijesti, skoč-ne prozore za glasnoću i svjetlinu te zaslon za zaključavanje. Za Obsidian morate ručno odabrati temu Omarchy putem _Izgled > Teme_ unutar aplikacije.

Teme imaju skup pozadinskih slika među kojima možete birati pomoću `Super + Ctrl + W`. Pogledajte [pozadine](40-backgrounds.md) za dodavanje vlastitih.

Još više tema možete pronaći na [stranici s dodatnim temama](https://omarchy.org/themes/) ili čak [izraditi vlastitu temu](43-making-your-own-theme.md).

### Pokazivači miša

Otvorite _Izgled > Pokazivači > Odaberi_ za pregled skupova u svojim trenutnim bojama. **Kite**, zadani, ima presavijeni pokazivač i prsten koji se vrti. **Arcade** spaja stepenaste rubove i pikselasti pješčani sat s ikonama Arcade. **Monolith** je onaj suzdržani: klin bez repa, ravni rubovi i oštri kutovi posvuda te prsten od blokova za čekanje. Sva tri slijede vaše boje kad promijenite temu. Odaberite **Adwaita** za povratak na standardni pokazivač.

Teme pokazivača koje sami instalirate, iz paketa ili u `~/.local/share/icons`, pojavljuju se u istom biraču s vlastitim pregledom. Zadržavaju vlastite boje.

Možete pokrenuti i `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Instalirajte skup iz Git repozitorija pod _Izgled > Pokazivači > Instaliraj_ ili naredbom `omarchy cursors install <git-url>`. Za uklanjanje jednoga upotrijebite _Izgled > Pokazivači > Ukloni_ ili `omarchy cursors remove <name>`. Uklanjanjem aktivnog skupa vraća se Kite.

Pokazivač na radnoj površini mijenja se odmah. Ako prozor i dalje prikazuje prethodni pokazivač, zatvorite aplikaciju i ponovno je otvorite iz pokretača. Aplikacije Qt, Electron, XWayland i Flatpak mogu zadržati pokazivač koji su učitale pri pokretanju. Terminal koji ste već imali otvoren može prenijeti prethodni odabir na svoje podređene procese.

### Ikone aplikacija

Ikone u pokretaču aplikacija i na docku iscrtane su u bojama vaše teme, pa se mijenjaju zajedno s njom. Dolaze iz skupa ikona, koji birate odvojeno od teme pod _Izgled > Ikone > Odaberi_, iz pregleda svakog skupa, na isti način na koji birate temu:

- _Papercraft_ je zadani: sve što dolazi instalirano, iscrtano u jednom stilu. Aplikacije poznate po svojem logotipu, poput Chromea, HEY-a ili YouTubea, zadržavaju njegov oblik i preuzimaju boje teme.
- _Arcade_ iscrtava iste aplikacije kao 8-bitnu piksel grafiku, kao što bi to učinila stara igraća konzola.
- _Original_ prikazuje svaku aplikaciju s ikonom koju joj je dao njezin tvorac.

#### Instaliranje i izrada skupova ikona

Skup ikona koji je izradio netko drugi možete instalirati putem _Izgled > Ikone > Instaliraj_ (ili `omarchy icons install <git url>`), a ponovno ga ukloniti pod _Izgled > Ikone > Ukloni_. _Izgled > Ikone > Ažuriraj_ dohvaća najnoviju verziju skupova koje ste instalirali.

Za izradu vlastitog skupa stavite svoje ikone u `~/.config/omarchy/icons/<name>/`, po jednu datoteku za svaku aplikaciju, nazvanu prema retku `Icon=` iz `.desktop` datoteke aplikacije (njezinog unosa u pokretaču):

- Datoteka koja završava na `.svg` prikazuje se kakva jest.
- Datoteka koja završava na `.svg.tpl` iscrtava se u bojama teme: napišite `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ili `{{ icon_orange }}` ondje gdje ide boja.
- Dodajte `preview.png` kako bi se vaš skup prikazao u biraču. Bez njega Omarchy iscrtava pregled iz vaših ikona.

Zadani skup u `/usr/share/omarchy/icons/papercraft/` dobro je mjesto za početak. Za promjenu jedne ikone zadanog skupa stavite svoju verziju u `~/.config/omarchy/icons/papercraft/`.

### Pokretanje i prijava

Zaslon koji traži lozinku vašeg diska kad se računalo pokrene i zaslon za prijavu također prate temu. Svaki put kad promijenite temu, preuzimaju njezinu pozadinu, tekst, naglasnu i crvenu boju, pa nema zasebnog dizajna za otključavanje koji biste trebali birati. Na Macovima s Apple Siliconom zaslon za lozinku diska zadržava zadani izgled Omarchyja bez obzira na temu.

![Zaslon za lozinku diska u trima temama, svaki s logotipom Omarchyja i poljem za lozinku u bojama te teme](images/themes-login.webp)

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
