# Neovim

[Neovim](https://neovim.io/) je uređivač teksta koji se pokreće tipkovnicom i radi u terminalu. Nije zadani uređivač na novim instalacijama (to je [Plain](20-guis.md#plain)), ali dolazi instaliran s cjelovitom postavkom, paketom `omarchy-nvim`, koji je s ljubavlju ugođen kako bi prikazao najbolje od onoga što je moguće odmah iz kutije. A da ne morate napisati ni jedan jedini redak konfiguracije! Izgrađen je na [LazyVim](https://www.lazyvim.org/), distribuciji Neovim dodataka i konfiguracija. Sjajan je.

Neovim je moderna implementacija [uređivača vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) koji je Bill Joy stvorio još davne 1976. godine. To je modalni uređivač u kojem su način umetanja i naredbeni način odvojeni i svojevrsna je supermoć kada naučite čak i samo podskup nevjerojatno dubokog skupa naredbi na tipkama. Ali krivulja učenja je također prilična!

## Pokretanje Neovima

Obično je najlakše upravljati Neovimom iz terminala tako da odete u direktorij u kojem želite raditi i upišete `n`. `n` je alias za `nvim`, koji će prema zadanim postavkama otvoriti trenutni direktorij. Jednu datoteku možete otvoriti naredbom `n myfile.txt`.

`Super + Shift + N` pokreće vaš zadani uređivač, što je Plain na novim instalacijama. Odaberite Neovim pod _Setup > Defaults > Editor_ ako želite da se umjesto toga pokreće Neovim.

## Učenje vima

Ako ste potpuno novi u uređivanju u stilu vima, preporučujem da pogledate [ThePrimeagenovu seriju Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) na YouTubeu. To će vas naučiti osnovama. Samo znajte da će vam, za razliku od poznatijih uobičajenih uređivača, trebati više vremena da steknete osnovnu vještinu s vimom. Ali kada to postignete, isplativost je također veća.

Ako želite usvojiti osnovni jezik vima, pisao sam o [trodijelnoj sintaksi](https://world.hey.com/dhh/wonderful-vi-a1d034d3) i o tome kako izvoditi one bolesne kombinirane poteze!

Neovim je u osnovi beskonačno konfigurabilan. Ako stvarno želite poludjeti, možete stvoriti vlastitu konfiguraciju Neovima od nule. Postoji sjajan tečaj [Typecrafta o postavljanju Neovima od nule](https://www.youtube.com/watch?v=zHTeCSVAFNY). A [ThePrimeagen također ima jedan](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Osnove LazyVima

U ovom kratkom uvodu neću vas učiti vim, ali mogu vam pokazati nekoliko osnova LazyVima i kako se snalaziti.

Prvo, Neovim ima ideju vodeće tipke. To je u osnovi prolaz do svih naredbi. LazyVim je to postavio na `Space`. Zato samo pritisnite tu tipku, pričekajte sekundu i vidjet ćete hrpu opcija objašnjenih u retku.

Evo nekoliko osnovnih naredbi koje stalno koristim:

- `Space Space` - Nejasko pronađite bilo koju datoteku u trenutnom direktoriju.
- `Space S G` - Pretražite sve datoteke pomoću grepa uz pregled.
- `Space E` - Uključite/isključite stablo datoteka.
- `Ctrl + W W` - Skačite sa stabla datoteka u uređivač i natrag.
- `Shift + H` - Pomaknite se ulijevo između otvorenih kartica (vim ih zove međuspremnici).
- `Shift + L` - Pomaknite se udesno između otvorenih kartica.
- `Space B D` - Zatvorite karticu.
- `Space B O` - Zatvorite sve ostale kartice osim trenutne.
- `Space G G` - Pokrenite LazyGit u plutajućem oknu iz trenutnog direktorija.
- `Space U W` - Uključite/isključite meko prelamanje.

Dok ste u stablu datoteka (`Space E` za prikaz, `Ctrl + W W` za skok tamo), novu datoteku možete dodati tipkom `a`, a novi direktorij tipkom `A`. Pritisnite `?` dok ste u stablu da vidite sve naredbe.

Sve moguće naredbe možete vidjeti na [stranici LazyVim Keymaps](https://www.lazyvim.org/keymaps), a one gore navedene nalaze se i u referenci za [prečace](10-hotkeys.md#neovim-w-lazyvim).

## Korištenje Neovima za sudo uređivanja

Ako trebate uređivati datoteke koje možete mijenjati samo kao administrator (root), pokrenite `sudoedit /etc/sudoers.d/00-sudo-only-file`. To otvara vaš zadani uređivač, pa postavite Neovim pod _Setup > Defaults > Editor_ ako ga želite tamo sa svim svojim dodacima.
