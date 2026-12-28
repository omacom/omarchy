# Monitori

Gotovo sve o vašim zaslonima postavlja se na jednom mjestu: ploči za zaslone u gornjoj traci, koju otvarate klikom na ikonu zaslona ili pritiskom na `Super + Ctrl + D`. Ona postavlja mjerilo, svjetlinu, razlučivost, brzinu osvježavanja, rotaciju i položaj svakog monitora, plus veličinu teksta za cijelu radnu površinu. Ovo poglavlje obuhvaća ploču, prečace koji idu uz nju i konfiguracijsku datoteku za ono malo stvari do kojih ploča ne dopire.

![Ploča za zaslone s klizačem za veličinu teksta, gumbima za mjerilo od 1x do 4x i rasporedom dvaju monitora](images/monitors-display-panel.webp)

### Skaliranje

Mjerilo određuje koliko se veliko sve crta. Omarchy dopušta da Hyprland odabere mjerilo za svaki monitor, pa zaslon niže gustoće nije prisiljen na 2x. Ako vam odabir ne odgovara, recimo na 27" ili 32" 4K zaslonu, promijenite ga:

- Odaberite mjerilo na ploči za zaslone (`Super + Ctrl + D`) ili
- Prođite kroz glavna mjerila (1x, 1.25x, 1.5x, 2x, 3x, 4x) tipkama `Super + /` za veće i `Super + Alt + /` za manje.

U oba slučaja promjena se primjenjuje samo na monitor na kojem ste fokusirani, pa zaslon prijenosnog računala i vanjski zaslon mogu imati svaki svoje mjerilo.

Vaši se odabiri na ploči spremaju po fizičkom monitoru u `~/.local/state/omarchy/monitors/settings`, pa opstaju i nakon ponovnog pokretanja i prate monitor do kojeg god priključka ili priključne stanice da ga sljedeće priključite.

#### Kad neke aplikacije ispadnu prevelike

Aplikacije GTK i X11 iznimka su od skaliranja po monitoru. One dijele jedno mjerilo za sve zaslone, koje postavlja varijabla okruženja pod nazivom `GDK_SCALE`, i u početku se crtaju za zaslon od 2x dok ne odaberete mjerilo na ploči za zaslone. Zato na zaslonu od 1080p ili 1440p mogu ispasti prevelike.

Rješenje je odabrati 1x za taj monitor na ploči, zatim zatvoriti i ponovno otvoriti prevelike aplikacije jer promjena dopire samo do aplikacija pokrenutih nakon nje. (Sve prozore možete odjednom zatvoriti tipkama `Ctrl + Alt + Del`!)

Kad jednom odaberete mjerilo, `GDK_SCALE` slijedi monitor s najmanjim mjerilom, pa s dvama različitim zaslonima te aplikacije ispadnu malo premale na gušćem, umjesto da budu prevelike na drugom.

### Povećavanje ili smanjivanje teksta

Skaliranje monitora mijenja veličinu svega. Ako želite samo veći ili manji _tekst_, upotrijebite klizač za veličinu teksta na ploči za zaslone ili naredbu koja stoji iza njega:

```
omarchy display text size 14
```

Ona prima veličinu u pikselima između 9 i 20 i zajedno pomiče ljusku sustava Omarchy, aplikacije GTK i vaš terminal, pa cijela radna površina ostaje u pravom omjeru. Pokrenite je bez argumenta da vidite na čemu ste, a `omarchy display text size reset` da se vratite na zadanu vrijednost. Foot je jedini koji zaostaje: nema načina da ponovno učita svoju konfiguraciju, pa pokrenuti terminali zadržavaju staru veličinu dok ne otvorite novi.

### Upravljanje svjetlinom

Svjetlinom monitora upravlja se namjenskim funkcijskim tipkama za povećavanje i smanjivanje svjetline. Držite `Shift` dok ih pritišćete da odete na najveću ili najmanju svjetlinu. Tipke upravljaju zaslonom na kojem ste fokusirani, pa se vanjski monitori podešavaju na isti način kao zaslon prijenosnog računala, bilo putem pozadinskog osvjetljenja jezgre koje monitor izlaže, bilo preko DDC/CI (standarda za upravljanje monitorom preko njegova kabela).

### Proširivanje i zrcaljenje zaslona prijenosnog računala

Kad na prijenosno računalo priključite vanjski zaslon, zaslon se automatski proširi. Umjesto toga možete to promijeniti u zrcaljenje pomoću _Extend_ | _Mirror_ na ploči za zaslone, _Trigger > Hardware_ u izborniku sustava Omarchy ili tipkama `Super + Ctrl + Alt + Delete`. To je posebno korisno ako je taj vanjski zaslon projektor, a želite nešto pokazati dok radite.

Kad proširujete, zatvaranje poklopca prijenosnog računala automatski isključuje unutarnji zaslon, a otvaranje poklopca ponovno ga uključuje. To možete i ručno upravljati pomoću _Trigger > Hardware_ u izborniku sustava Omarchy ili tipkama `Super + Ctrl + Delete`.

Što će zatvaranje poklopca učiniti ovisi o napajanju i zaslonima:

| Situacija | Zatvaranje poklopca |
| --- | --- |
| Priključen na napajanje, priključen vanjski zaslon | Prijenosno računalo ostaje budno, čak i ako se vanjski zaslon nakratko odspoji |
| Priključen na napajanje, bez vanjskog zaslona | Prijenosno računalo se zaključava, ali ne spava |
| Na bateriji | Prijenosno računalo se obustavlja kao i obično |

### Uređivanje rasporeda više zaslona

Ploča za zaslone crta vaše zaslone ondje gdje stoje: povucite jedan uz rub drugoga da ga premjestite onamo i raspored se sprema zajedno s ostalim postavkama svakog monitora.

Za sve što ploča ne obuhvaća dodajte unose `hl.monitor` u `~/.config/hypr/monitors.lua`. Datoteka dolazi s komentiranim primjerima za držanje monitora isključenim, načine rada koje ploča ne nudi, boju od 10 bita i promjenjivu brzinu osvježavanja, a [dokumentacija za monitore projekta Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) sadrži ostatak. Možete pogledati i [Hyprmon](https://github.com/erans/hyprmon/) ako želite TUI koji će vam pomoći pri postavljanju više zaslona.

Omarchy nikad ne uređuje `monitors.lua`, a odabiri napravljeni na ploči imaju prednost pred bilo kojim pravilom za isti monitor u njoj. Ako biste radije monitore u cijelosti postavili u toj datoteci, dodajte joj `omarchy_monitor_panel_settings = false` i promjene s ploče trajat će samo do ponovnog učitavanja Hyprlanda.

### Kretanje između zaslona

Tipke sa strelicama rade preko monitora koji dijele rub u vašem rasporedu. Zasloni koji se dodiruju samo u kutu ili između kojih postoji razmak nisu susjedi, pa za prelazak među njima upotrijebite `Ctrl + Alt + Tab`.

| Prečac | Između monitora |
| --- | --- |
| `Super + Arrow` | Premješta fokus na monitor s te strane kad u tom smjeru više nema nijednog prozora |
| `Super + Shift + Arrow` | Zamjenjuje se s prozorom na monitoru s te strane |
| `Super + Alt + Arrow` | Premješta prozor u skupinu na monitoru s te strane |
| `Super + Shift + Ctrl + Arrow` | Premješta prozor na monitor s te strane, na radni prostor koji on prikazuje |
| `Super + Shift + Alt + Arrow` | Premješta radni prostor na monitor s te strane i zadržava njegov broj ako je slobodan |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Premješta fokus na sljedeći ili prethodni monitor, bez obzira na raspored |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostaju na monitoru na kojem ste |

### Radni prostori na svakom monitoru

Svaki monitor ima vlastite radne prostore od 1 do 10, pa `Super + 1` uvijek znači prvi radni prostor monitora na kojem ste.

Ostatak vam treba samo ako pišete [pravila za radne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland ili pravila za prozore za određeni monitor. Iza kulisa Hyprland i dalje numerira radne prostore preko svih monitora: zaslon vašeg prijenosnog računala (ili prvi monitor) dobiva 1–10, sljedeći monitor 11–20 i tako dalje, a svaki monitor zadržava svoj blok svaki put kad ga priključite. Upotrijebite te brojeve u svojim pravilima, pa je radni prostor 12 drugi radni prostor vašeg drugog monitora. `~/.local/state/omarchy/monitors/workspaces` navodi koji blok ima svaki monitor.

### Apple zasloni

Ako upotrebljavate Apple zaslon, uobičajene tipke na tipkovnici za svjetlinu također automatski rade kad ste fokusirani na njega. To se radi putem pozadinskog osvjetljenja jezgre kad ga zaslon izlaže, a u suprotnom putem naredbe `asdcontrol`.

Na računalima s Intelom povežite se s Apple zaslonima običnim kabelom Thunderbolt. Na drugim računalima bez Thunderbolta obično ćete morati upotrijebiti [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) da bi to radilo. Taj je kabel i ono zahvaljujući čemu zvučnici i web-kamera zaslona Studio Display pouzdano rade.

Ako upotrebljavate Apple 6K XDR zaslon, možda ćete u ispisu naredbe `hyprctl monitors` vidjeti fantomski zaslon. To možete isključiti nečim poput `hl.monitor({ output = "DP-2", disabled = true })` u `~/.config/hypr/monitors.lua`.

### Koji monitor kupiti

Omarchy je najbolji na zaslonu klase Retina koji podržava 2x. To vam treba da dobijete one lijepe, oštre programerske fontove i za to su optimizirana gotovo sva nova vrhunska prijenosna računala sa zaslonima visoke razlučivosti. Na stolnom računalu to znači 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ili 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
