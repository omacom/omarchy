# Monitori

Gotovo sve što se tiče vaših zaslona podešava se na jednom mjestu: na ploči za zaslon u gornjoj traci, koju otvarate klikom na ikonu zaslona ili pritiskom na `Super + Ctrl + D`. Ona podešava mjerilo, svjetlinu, razlučivost, brzinu osvježavanja, rotaciju i položaj svakog monitora, plus veličinu teksta za cijelu radnu površinu. Ovo poglavlje pokriva tu ploču, prečace koji idu uz nju i konfiguracijsku datoteku za ono malo stvari do kojih ploča ne dopire.

![Ploča za zaslon s klizačem za veličinu teksta, gumbima za mjerilo od 1x do 4x i rasporedom dvaju monitora](images/monitors-display-panel.webp)

### Skaliranje

Mjerilo određuje koliko se veliko sve crta. Omarchy prepušta Hyprlandu da odabere mjerilo za svaki monitor, pa zaslon niže gustoće nije prisiljen na 2x. Ako vam odabir ne odgovara, recimo na 27" ili 32" 4K zaslonu, promijenite ga:

- Odaberite mjerilo na ploči za zaslon (`Super + Ctrl + D`) ili
- Korak po korak prođite kroz glavna mjerila (1x, 1.25x, 1.6x, 2x, 3x, 4x) tipkom `Super + /` za veće i `Super + Alt + /` za manje.

U oba se slučaja promjena odnosi samo na monitor na koji ste trenutačno usredotočeni, pa zaslon prijenosnog računala i vanjski zaslon mogu imati svaki svoje mjerilo.

Vaši se odabiri na ploči spremaju po fizičkom monitoru u `~/.local/state/omarchy/monitors/settings`, pa ostaju i nakon ponovnog pokretanja i prate monitor na koji god ga priključak ili priključnu stanicu sljedeći put spojili.

#### Kad neke aplikacije ispadnu prevelike

GTK i X11 aplikacije iznimka su od skaliranja po monitoru. One dijele jedno mjerilo za sve zaslone, koje postavlja varijabla okruženja pod nazivom `GDK_SCALE`, i u početku se crtaju za 2x zaslon dok ne odaberete mjerilo na ploči za zaslon. Na 1080p ili 1440p zaslonu zato mogu ispasti prevelike.

Rješenje je da na toj ploči za taj monitor odaberete 1x, zatim zatvorite i ponovno otvorite prevelike aplikacije jer promjena dopire samo do aplikacija pokrenutih nakon nje. (Sve prozore možete odjednom zatvoriti tipkama `Ctrl + Alt + Del`!)

Kad odaberete mjerilo, `GDK_SCALE` slijedi monitor s najmanjim mjerilom, pa uz dva različita zaslona te aplikacije na gušćem zaslonu ispadnu malo premale, umjesto da na drugome budu prevelike.

### Povećavanje ili smanjivanje teksta

Skaliranje monitora mijenja veličinu svega. Ako želite samo veći ili manji _tekst_, upotrijebite klizač za veličinu teksta na ploči za zaslon ili naredbu koja stoji iza njega:

```
omarchy display text size 14
```

Ona prima veličinu u pikselima između 9 i 20 i zajedno pomiče Omarchy ljusku, GTK aplikacije i vaš terminal, pa cijela radna površina ostaje u istom omjeru. Pokrenite je bez argumenta da vidite na čemu ste, a `omarchy display text size reset` da se vratite na zadanu vrijednost. Foot je jedini koji zaostaje: nema načina da ponovno učita svoju konfiguraciju, pa terminali koji već rade zadržavaju staru veličinu dok ne otvorite novi.

### Upravljanje svjetlinom

Svjetlinom monitora upravlja se namjenskim funkcijskim tipkama za pojačavanje i smanjivanje svjetline. Držite `Shift` dok ih pritišćete da odete na najveću ili najmanju svjetlinu. Tipke upravljaju zaslonom na koji ste usredotočeni, pa se vanjski monitori podešavaju na isti način kao zaslon prijenosnog računala, bilo putem pozadinskog osvjetljenja u kernelu koje monitor izlaže, bilo putem DDC/CI (standarda za upravljanje monitorom preko njegova kabela).

### Proširivanje i zrcaljenje zaslona prijenosnih računala

Kad na prijenosno računalo spojite vanjski zaslon, prikaz se automatski proširuje. To umjesto toga možete promijeniti u zrcaljenje opcijama _Extend_ | _Mirror_ na ploči za zaslon, _Trigger > Hardware_ u izborniku Omarchy ili tipkama `Super + Ctrl + Alt + Delete`. To je osobito korisno ako je taj vanjski zaslon projektor, a želite nešto pokazati dok radite.

Kad proširujete prikaz, zatvaranje poklopca prijenosnog računala automatski isključuje unutarnji zaslon, a otvaranje poklopca ponovno ga uključuje. Time možete upravljati i ručno putem opcije _Trigger > Hardware_ u izborniku Omarchy ili tipkama `Super + Ctrl + Delete`.

Što će zatvaranje poklopca učiniti ovisi o napajanju i zaslonima:

| Situacija | Zatvaranje poklopca |
| --- | --- |
| Priključeno na napajanje, vanjski zaslon spojen | Prijenosno računalo ostaje budno, čak i ako se vanjski zaslon nakratko odspoji |
| Priključeno na napajanje, bez vanjskog zaslona | Prijenosno računalo se zaključava, ali ne odlazi u stanje mirovanja |
| Na bateriji | Prijenosno računalo se kao i obično suspendira |

### Raspored više zaslona

Ploča za zaslon crta vaše zaslone ondje gdje se nalaze: povucite jedan uz bok drugoga da ga tamo premjestite, a raspored se sprema zajedno s ostalim postavkama svakog monitora.

Za sve što ploča ne pokriva dodajte unose `hl.monitor` u `~/.config/hypr/monitors.lua`. Datoteka dolazi s komentiranim primjerima za držanje monitora isključenim, načine rada koje ploča ne nudi, 10-bitnu boju i promjenjivu brzinu osvježavanja, a [dokumentacija o monitorima za Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) sadrži ostatak. Možete pogledati i [Hyprmon](https://github.com/erans/hyprmon/) ako želite TUI koji će vam pomoći pri postavljanju više zaslona.

Omarchy nikad ne uređuje `monitors.lua`, a odabiri napravljeni na ploči imaju prednost pred bilo kojim pravilom za isti monitor u toj datoteci. Ako radije monitore u cijelosti podešavate u toj datoteci, dodajte joj `omarchy_monitor_panel_settings = false` i promjene s ploče trajat će samo dok Hyprland ponovno ne učita konfiguraciju.

### Kretanje među zaslonima

Tipke sa strelicama rade među monitorima koji u vašem rasporedu dijele brid. Zasloni koji se dodiruju samo u kutu ili među kojima postoji razmak nisu susjedi, pa za prelazak među njima upotrijebite `Ctrl + Alt + Tab`.

| Prečac | Među monitorima |
| --- | --- |
| `Super + Arrow` | Pomiče fokus na monitor s te strane kad u tom smjeru više nema prozora |
| `Super + Shift + Arrow` | Zamjenjuje se s prozorom na monitoru s te strane |
| `Super + Alt + Arrow` | Premješta prozor u skupinu na monitoru s te strane |
| `Super + Shift + Ctrl + Arrow` | Premješta prozor na monitor s te strane, na radni prostor koji on prikazuje |
| `Super + Shift + Alt + Arrow` | Premješta radni prostor na monitor s te strane, zadržavajući njegov broj ako je slobodan |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pomiče fokus na sljedeći ili prethodni monitor, kakav god raspored bio |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostaju na monitoru na kojem ste |

### Radni prostori na svakom monitoru

Svaki monitor ima vlastite radne prostore od 1 do 10, pa `Super + 1` uvijek znači prvi radni prostor monitora na kojem ste.

Ostatak ovoga treba vam samo ako pišete [pravila za radne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland ili pravila za prozore za određeni monitor. Iza kulisa Hyprland i dalje broji radne prostore preko svih monitora: zaslon vašeg prijenosnog računala (ili prvi monitor) dobiva 1–10, sljedeći monitor 11–20 i tako dalje, a svaki monitor zadržava svoj blok svaki put kad ga spojite. Upotrijebite te brojeve u svojim pravilima, pa je radni prostor 12 drugi radni prostor vašeg drugog monitora. `~/.local/state/omarchy/monitors/workspaces` navodi koji blok ima svaki monitor.

### Apple zasloni

Ako upotrebljavate Apple zaslon, uobičajene tipke za svjetlinu na tipkovnici također automatski rade kad ste usredotočeni na njega. To se radi putem pozadinskog osvjetljenja u kernelu kad ga zaslon izlaže, a u suprotnom putem naredbe `asdcontrol`.

Na Intel strojevima na Apple zaslone spojite se običnim Thunderbolt kabelom. Na drugim strojevima bez Thunderbolta obično ćete morati upotrijebiti [DP + USB-A -> USB-C kabel](https://www.amazon.com/dp/B0BNX7MS6N) da to proradi. Taj je kabel i ono zahvaljujući čemu zvučnici i web-kamera zaslona Studio Display pouzdano rade.

Ako upotrebljavate Apple 6K XDR zaslon, u ispisu naredbe `hyprctl monitors` možda ćete vidjeti fantomski zaslon. Možete ga isključiti nečim poput `hl.monitor({ output = "DP-2", disabled = true })` u `~/.config/hypr/monitors.lua`.

### Koji monitor kupiti

Omarchy je najbolji na zaslonu klase retina koji podržava 2x. To vam treba da dobijete one lijepe, oštre programerske fontove i za to su optimizirani gotovo svi novi premium prijenosnici s zaslonima visoke razlučivosti. Na stolnom računalu to znači 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ili 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
