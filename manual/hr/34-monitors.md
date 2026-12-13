# Monitori

Gotovo sve o vašim ekranima postavlja se na jednom mjestu: na ploči za prikaz u gornjoj traci, koju otvarate klikom na ikonu prikaza ili pritiskom na `Super + Ctrl + D`. Ona postavlja mjerilo, svjetlinu, razlučivost, brzinu osvježavanja, rotaciju i položaj svakog monitora, plus veličinu teksta za cijelu radnu površinu. Ovo poglavlje pokriva tu ploču, prečace koji idu uz nju i konfiguracijsku datoteku za ono malo stvari do kojih ploča ne dopire.

![Ploča za prikaz s klizačem za veličinu teksta, gumbima za mjerilo od 1x do 4x i rasporedom od dva monitora](images/monitors-display-panel.webp)

### Skaliranje

Mjerilo je to koliko se veliko sve crta. Omarchy dopušta Hyprlandu da odabere mjerilo za svaki monitor, pa zaslon niže gustoće nije prisiljen na 2x. Ako vam odabir ne odgovara, recimo na 27" ili 32" 4K, promijenite ga:

- Odaberite mjerilo na ploči za prikaz (`Super + Ctrl + D`), ili
- Krećite se kroz glavna mjerila (1x, 1.25x, 1.6x, 2x, 3x, 4x) pomoću `Super + /` za veće i `Super + Alt + /` za manje.

Kako god, promjena se primjenjuje samo na monitor na kojem ste fokusirani, pa ekran prijenosnog računala i vanjski zaslon mogu svaki imati svoje mjerilo.

Vaši izbori na ploči spremaju se po fizičkom monitoru u `~/.local/state/omarchy/monitors/settings`, pa se zadržavaju i nakon ponovnog pokretanja i prate monitor na koji god ga priključak ili dock sljedeće spojite.

#### Kada neke aplikacije ispadnu prevelike

GTK i X11 aplikacije iznimka su od skaliranja po monitoru. One dijele jedno mjerilo za sve ekrane, postavljeno varijablom okruženja pod nazivom `GDK_SCALE`, i u početku se crtaju za 2x zaslon dok ne odaberete mjerilo na ploči za prikaz. Pa na 1080p ili 1440p zaslonu mogu ispasti prevelike.

Rješenje je odabrati 1x za taj monitor na ploči, zatim zatvoriti i ponovno otvoriti prevelike aplikacije, jer promjena dopire samo do aplikacija pokrenutih nakon nje. (Sve prozore možete zatvoriti odjednom pomoću `Ctrl + Alt + Del`!)

Nakon što odaberete mjerilo, `GDK_SCALE` prati monitor s najmanjim mjerilom, pa s dva različita ekrana te aplikacije ispadnu malo premale na onom gušćem, umjesto prevelike na onom drugom.

### Povećavanje ili smanjivanje teksta

Skaliranje monitora mijenja veličinu svega. Ako želite samo veći ili manji _tekst_, upotrijebite klizač za veličinu teksta na ploči za prikaz ili naredbu koja stoji iza njega:

```
omarchy display text size 14
```

Ona prima veličinu u pikselima između 9 i 20 i zajedno pomiče Omarchy ljusku, GTK aplikacije i vaš terminal, pa cijela radna površina ostaje u proporciji. Pokrenite je bez argumenta da vidite na čemu ste, a `omarchy display text size reset` za povratak na zadanu vrijednost. Foot je jedini koji zaostaje: nema načina da ponovno učita svoju konfiguraciju, pa terminali koji već rade zadržavaju staru veličinu dok ne otvorite novi.

### Upravljanje svjetlinom

Svjetlinom monitora upravlja se namjenskim funkcijskim tipkama za pojačavanje i smanjivanje svjetline. Držite `Shift` dok ih pritišćete da odete na najveću ili najmanju svjetlinu. Tipke upravljaju zaslonom na kojem ste fokusirani, pa se vanjski monitori koji govore DDC/CI (standard za upravljanje monitorom preko njegova kabela) podešavaju na isti način kao i ekran prijenosnog računala.

### Proširivanje i zrcaljenje zaslona prijenosnog računala

Kada na prijenosno računalo spojite vanjski ekran, prikaz se automatski proširuje. To možete promijeniti u zrcaljenje pomoću _Extend_ | _Mirror_ na ploči za prikaz, _Trigger > Hardware_ u izborniku Omarchy ili `Super + Ctrl + Alt + Delete`. To je posebno korisno ako je taj vanjski ekran projektor, a želite nešto pokazati dok radite.

Kada proširujete, zatvaranje poklopca prijenosnog računala automatski isključuje unutarnji ekran, a otvaranje poklopca ponovno ga uključuje. Time možete upravljati i ručno pomoću _Trigger > Hardware_ u izborniku Omarchy ili `Super + Ctrl + Delete`.

Što će zatvaranje poklopca učiniti ovisi o napajanju i ekranima:

| Situacija | Zatvaranje poklopca |
| --- | --- |
| Priključeno na struju, vanjski ekran spojen | Prijenosno računalo ostaje budno, čak i ako se vanjski ekran nakratko odspoji |
| Priključeno na struju, bez vanjskog ekrana | Prijenosno računalo se zaključava, ali ne odlazi u mirovanje |
| Na bateriji | Prijenosno računalo se obustavlja kao i obično |

### Raspoređivanje više ekrana

Ploča za prikaz crta vaše ekrane ondje gdje se nalaze: povucite jedan uz bok drugoga da ga premjestite onamo, a raspored se sprema zajedno s ostalim postavkama svakog monitora.

Za sve što ploča ne pokriva, dodajte zapise `hl.monitor` u `~/.config/hypr/monitors.lua`. Datoteka dolazi s komentiranim primjerima za držanje monitora isključenim, načine rada koje ploča ne nudi, 10-bitnu boju i promjenjivu brzinu osvježavanja, a [dokumentacija Hyprlanda o monitorima](https://wiki.hypr.land/Configuring/Basics/Monitors/) ima ostalo. Možete pogledati i [Hyprmon](https://github.com/erans/hyprmon/), ako želite TUI koji će vam pomoći pri pozicioniranju više ekrana.

Omarchy nikada ne uređuje `monitors.lua`, a izbori napravljeni na ploči imaju prednost pred bilo kojim pravilom za isti monitor u njoj. Ako radije monitore postavljate u cijelosti u toj datoteci, dodajte joj `omarchy_monitor_panel_settings = false`, a promjene s ploče trajat će samo dok se Hyprland ponovno ne učita.

### Kretanje između ekrana

Tipke sa strelicama rade preko monitora koji dijele rub u vašem rasporedu. Ekrani koji se dodiruju samo u kutu ili između kojih postoji razmak nisu susjedi, pa za prijelaz među njima upotrijebite `Ctrl + Alt + Tab`.

| Prečac | Preko monitora |
| --- | --- |
| `Super + Arrow` | Premješta fokus na monitor s te strane nakon što u tom smjeru više nema prozora |
| `Super + Shift + Arrow` | Zamjenjuje s prozorom na monitoru s te strane |
| `Super + Alt + Arrow` | Premješta prozor u skupinu na monitoru s te strane |
| `Super + Shift + Ctrl + Arrow` | Premješta prozor na monitor s te strane, na radni prostor koji on prikazuje |
| `Super + Shift + Alt + Arrow` | Premješta radni prostor na monitor s te strane, zadržavajući njegov broj ako je slobodan |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Premješta fokus na sljedeći ili prethodni monitor, bez obzira na raspored |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostaju na monitoru na kojem ste |

### Radni prostori na svakom monitoru

Svaki monitor ima vlastite radne prostore od 1 do 10, pa `Super + 1` uvijek znači prvi radni prostor monitora na kojem ste.

Ostatak ovoga treba vam samo ako pišete Hyprland [pravila za radne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ili pravila za prozore za određeni monitor. Iza kulisa, Hyprland i dalje numerira radne prostore preko svih monitora: ekran vašeg prijenosnog računala (ili prvi monitor) dobiva 1–10, sljedeći monitor 11–20 i tako dalje, a svaki monitor zadržava svoj blok svaki put kad ga priključite. Upotrijebite te brojeve u svojim pravilima, pa je radni prostor 12 drugi radni prostor vašeg drugog monitora. `~/.local/state/omarchy/monitors/workspaces` navodi koji blok ima svaki monitor.

### Apple zasloni

Ako koristite Apple zaslon, redovne tipkovničke tipke za svjetlinu također rade automatski kada ste fokusirani na njega. To se radi putem naredbe `asdcontrol`.

Na Intel računalima, na Apple zaslone spajajte se običnim Thunderbolt kabelom. Na drugim računalima bez Thunderbolta, obično ćete morati upotrijebiti [DP + USB-A -> USB-C kabel](https://www.amazon.com/dp/B0BNX7MS6N) da bi to radilo. Taj kabel također omogućuje pouzdan rad zvučnika i web-kamere Studio Displaya.

Ako koristite Apple 6K XDR zaslon, možda ćete vidjeti fantomski ekran u svom ispisu `hyprctl monitors`. To možete isključiti nečime poput `hl.monitor({ output = "DP-2", disabled = true })` u `~/.config/hypr/monitors.lua`.

### Koji monitor kupiti

Omarchy je najbolji na zaslonu retina klase s mogućnošću 2x. To vam treba da dobijete one lijepe, oštre programerske fontove, i to je ono za što su optimizirana gotovo sva nova premium prijenosna računala s ekranima visoke razlučivosti. Na stolnom računalu to znači 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ili 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
