# Monitori

Gotovo sve vezano uz vaše zaslone postavlja se na jednom mjestu: u ploči za zaslon u gornjoj traci, koju otvarate klikom na ikonu zaslona ili pritiskom na `Super + Ctrl + D`. Ondje se za svaki monitor postavljaju razmjer, svjetlina, razlučivost, brzina osvježavanja, rotacija i položaj, plus veličina teksta za cijelu radnu površinu. Ovo poglavlje pokriva tu ploču, tipkovničke prečace koji idu uz nju i datoteku s postavkama za onih nekoliko stvari do kojih ploča ne doseže.

![Ploča za zaslon s klizačem za veličinu teksta, gumbima za razmjer od 1x do 4x i rasporedom dvaju monitora](images/monitors-display-panel.webp)

### Skaliranje

Razmjer određuje koliko će se veliko sve crtati. Omarchy pušta Hyprland da odabere razmjer za svaki monitor, pa zaslon niže gustoće nije prisiljen na 2x. Ako vam odabir ne odgovara, recimo na 27" ili 32" 4K zaslonu, promijenite ga:

- Odaberite razmjer u ploči za zaslon (`Super + Ctrl + D`) ili
- Prolazite kroz glavne vrijednosti (1x, 1.25x, 1.5x, 2x, 3x, 4x) tipkama `Super + /` za veći i `Super + Alt + /` za manji razmjer.

U oba slučaja promjena se primjenjuje samo na monitor na koji ste trenutno fokusirani, pa zaslon prijenosnog računala i vanjski zaslon mogu svaki imati svoj razmjer.

Vaš odabir u ploči sprema se po fizičkom monitoru u `~/.local/state/omarchy/monitors/settings`, pa ostaje sačuvan i nakon ponovnog pokretanja i prati monitor na koji god priključak ili dock da ga sljedeći put spojite.

#### Kada neke aplikacije ispadnu prevelike

GTK i X11 aplikacije dijele jedan razmjer za sve zaslone. Omarchy postavlja `GDK_SCALE` prema najnižem razmjeru povezanog monitora, zaokruženom na cijeli broj, još prije nego što otvorite ploču za zaslon. Na dvama različitim zaslonima te aplikacije na onom gušćem mogu izgledati malo premale.

Ako je automatski razmjer pogrešan za vaš zaslon, odaberite razmjer u ploči i ponovno pokrenite aplikacije koje izgledaju pogrešno. Ako aplikacije otvorene iz pokretača i dalje koriste raniji razmjer, odjavite se i ponovno prijavite. `GDK_SCALE` možete postaviti i retkom poput `hl.env("GDK_SCALE", "1")` u `~/.config/hypr/monitors.lua`. Razmjer spremljen u ploči za povezani monitor ima prednost.

### Povećavanje ili smanjivanje teksta

Skaliranje monitora mijenja veličinu svega. Ako želite samo veći ili manji _tekst_, upotrijebite klizač za veličinu teksta u ploči za zaslon ili naredbu koja stoji iza njega:

```
omarchy display text size 14
```

To prima veličinu u pikselima između 9 i 20 i zajedno pomiče Omarchy ljusku, GTK aplikacije i vaš terminal, pa cijela radna površina ostaje u proporciji. Pokrenite je bez argumenta da vidite gdje ste trenutačno, a `omarchy display text size reset` vraća vas na zadanu vrijednost. Foot je jedini koji zaostaje: nema načina da ponovno učita svoju konfiguraciju, pa terminali koji već rade zadržavaju staru veličinu dok ne otvorite novi.

### Upravljanje svjetlinom

Svjetlinom monitora upravlja se namjenskim funkcijskim tipkama za povećavanje/smanjivanje svjetline. Držite `Shift` dok ih pritišćete da odete na maksimalnu ili minimalnu svjetlinu. Tipke upravljaju zaslonom na koji ste fokusirani, pa se vanjski monitori podešavaju na isti način kao i zaslon prijenosnog računala, bilo putem pozadinskog osvjetljenja jezgre koje monitor izlaže ili putem DDC/CI (standarda za upravljanje monitorom preko njegova kabela).

### Proširivanje i zrcaljenje zaslona prijenosnog računala

Kada na prijenosno računalo spojite vanjski zaslon, prikaz se automatski proširuje. To možete promijeniti u zrcaljenje opcijom _Extend_ | _Mirror_ u ploči za zaslon, _Trigger > Hardware_ u izborniku Omarchy ili tipkama `Super + Ctrl + Alt + Delete`. To je posebno korisno ako je taj vanjski zaslon projektor, a želite nešto pokazati dok radite.

Kada koristite prošireni prikaz, zatvaranje poklopca prijenosnog računala automatski isključuje unutarnji zaslon, a otvaranje poklopca ponovno ga uključuje. Time možete upravljati i ručno putem _Trigger > Hardware_ u izborniku Omarchy ili tipkama `Super + Ctrl + Delete`.

Što će se dogoditi pri zatvaranju poklopca ovisi o napajanju i zaslonima:

| Situacija | Zatvaranje poklopca |
| --- | --- |
| Priključeno na napajanje, vanjski zaslon spojen | Prijenosno računalo ostaje budno, čak i ako se vanjski zaslon nakratko odspoji |
| Priključeno na napajanje, bez vanjskog zaslona | Prijenosno računalo se zaključava, ali ne spava |
| Na bateriji | Prijenosno računalo odlazi u mirovanje kao i obično |

### Raspoređivanje više zaslona

Ploča za zaslon crta vaše zaslone ondje gdje se nalaze: povucite jedan uz rub drugoga da ga premjestite onamo i raspored se sprema zajedno s ostalim postavkama svakog monitora.

Za sve što ploča ne pokriva dodajte unose `hl.monitor` u `~/.config/hypr/monitors.lua`. Datoteka dolazi s komentiranim primjerima za držanje monitora isključenim, načine rada koje ploča ne nudi, 10-bitnu boju i promjenjivu brzinu osvježavanja, a [dokumentacija Hyprlanda za monitore](https://wiki.hypr.land/Configuring/Basics/Monitors/) sadrži ostatak. Možete pogledati i [Hyprmon](https://github.com/erans/hyprmon/), ako želite TUI koji će vam pomoći pri pozicioniranju više zaslona.

Omarchy nikada ne uređuje `monitors.lua`, a odabiri napravljeni u ploči imaju prednost pred bilo kojim pravilom za isti monitor u toj datoteci. Ako biste radije monitore u potpunosti postavili u toj datoteci, dodajte u nju `omarchy_monitor_panel_settings = false` i promjene iz ploče trajat će samo dok Hyprland ponovno ne učita postavke.

### Prelazak između zaslona

Tipke sa strelicama rade preko monitora koji dijele rub u vašem rasporedu. Zasloni koji se dodiruju samo u kutu ili između kojih postoji razmak nisu susjedi, pa za prelazak između njih koristite `Ctrl + Alt + Tab`.

| Tipkovnički prečac | Preko monitora |
| --- | --- |
| `Super + Arrow` | Pomiče fokus na monitor s te strane kad u tom smjeru više nema nijednog prozora |
| `Super + Shift + Arrow` | Zamjenjuje se s prozorom na monitoru s te strane |
| `Super + Alt + Arrow` | Premješta prozor u grupu na monitoru s te strane |
| `Super + Shift + Ctrl + Arrow` | Premješta prozor na monitor s te strane, na radni prostor koji on prikazuje |
| `Super + Shift + Alt + Arrow` | Premješta radni prostor na monitor s te strane, zadržavajući njegov broj ako je slobodan |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pomiče fokus na sljedeći ili prethodni monitor, bez obzira na raspored |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostaju na monitoru na kojem ste |

### Radni prostori na svakom monitoru

Svaki monitor ima svoje radne prostore od 1 do 10, pa `Super + 1` uvijek znači prvi radni prostor monitora na kojem ste.

Ostatak ovoga trebate samo ako pišete Hyprland [pravila za radne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ili pravila za prozore za određeni monitor. Iza kulisa Hyprland i dalje numerira radne prostore preko svih monitora: vaš zaslon prijenosnog računala (ili prvi monitor) dobiva 1–10, sljedeći monitor 11–20 i tako dalje, a svaki monitor zadržava svoj blok svaki put kad ga spojite. Koristite te brojeve u svojim pravilima, pa je radni prostor 12 drugi radni prostor vašeg drugog monitora. `~/.local/state/omarchy/monitors/workspaces` navodi koji blok ima svaki monitor.

### Apple zasloni

Ako koristite Apple zaslon, uobičajene tipke na tipkovnici za svjetlinu također automatski rade kad ste fokusirani na njega. To se radi putem pozadinskog osvjetljenja jezgre kad ga zaslon izlaže, a u suprotnom putem naredbe `asdcontrol`.

Na Intel strojevima na Apple zaslone spajajte se običnim Thunderbolt kabelom. Na drugim strojevima bez Thunderbolta obično ćete morati koristiti [DP + USB-A -> USB-C kabel](https://www.amazon.com/dp/B0BNX7MS6N) da bi to radilo. Taj kabel također omogućuje pouzdan rad zvučnika i web-kamere Studio Displayja.

Ako koristite Apple 6K XDR zaslon, možda ćete u ispisu `hyprctl monitors` vidjeti fantomski zaslon. To možete isključiti nečim poput `hl.monitor({ output = "DP-2", disabled = true })` u `~/.config/hypr/monitors.lua`.

### Koji monitor kupiti

Omarchy je u svom najboljem izdanju na zaslonu retina klase koji podržava 2x. To je ono što vam treba za one lijepe, oštre programerske fontove i za to su optimizirani gotovo svi novi premium prijenosnici s zaslonima visoke razlučivosti. Na stolnom računalu to znači 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ili 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
