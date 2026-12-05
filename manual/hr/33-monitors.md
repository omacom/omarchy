# Monitori

Omarchy je u najboljem izdanju na zaslonu klase retina koji podržava 2x. To je ono što ti treba za one lijepe, oštre programerske fontove. Za to su optimizirani gotovo svi novi premium prijenosnici s zaslonima visoke razlučivosti. To je ono što želiš koristiti na 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ili 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy prepušta Hyprlandu da odabere mjerilo za svaki monitor, pa zaslon niže gustoće nije prisiljen na 2x. Ako ti odabir ne odgovara, recimo na 27" ili 32" 4K, odaberi razlomljeno mjerilo na ploči za zaslon u gornjoj traci (`Super + Ctrl + D`) ili postavi zadano za svaki monitor tako da otvoriš `~/.config/hypr/monitors.lua` i prijeđeš na preporuku za tu kombinaciju:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK i X11 aplikacije iznimka su: u početku se crtaju za 2x zaslon dok ne odabereš mjerilo na ploči za zaslon. Ako koristiš 1080p ili 1440p zaslon i ispadnu prevelike, odaberi 1x na ploči ili to postavi sam:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Promjene `GDK_SCALE` primjenjuju se na aplikacije pokrenute nakon promjene (a GTK poštuje samo cijele brojeve, pa je drži na najbližem cijelom broju tvog mjerila monitora). Zato nakon promjene svakako zatvori prozore koje imaš, a koji su preveliki (ili zatvori sve prozore pomoću `Ctrl + Alt + Del`!).

Možeš i brzo prolaziti kroz glavne omjere skaliranja monitora (1x, 1.25x, 1.6x, 2x, 3x, 4x) pomoću `Super + /` za više i `Super + Alt + /` za niže ili odabrati jedan na ploči za zaslon u gornjoj traci. Time se mijenja samo monitor na koji si fokusiran, pa zaslon prijenosnog računala i vanjski zaslon mogu svaki imati svoje mjerilo. Ploča također postavlja svjetlinu, razlučivost, brzinu osvježavanja i rotaciju svakog monitora te ima klizač za veličinu teksta opisan u nastavku. Tvoj odabir sprema se za taj fizički monitor u `~/.local/state/omarchy/monitors/settings`, pa ostaje i nakon ponovnog pokretanja i prati monitor na koji god ga priključak ili dock sljedeći put spojiš. Ima prednost pred bilo kojim pravilom za isti monitor u `~/.config/hypr/monitors.lua`, koju Omarchy nikad ne uređuje. Ako radije monitore u cijelosti postavljaš u toj datoteci, dodaj joj `omarchy_monitor_panel_settings = false` i promjene s ploče trajat će samo dok Hyprland ponovno ne učita konfiguraciju. Budući da je `GDK_SCALE` jedna vrijednost za sve zaslone, odabrano je mjerilo postavlja prema monitoru s najnižim mjerilom, pa X11 aplikacije ispadnu malo premale na gušćem zaslonu, a ne prevelike na drugom.

### Povećavanje ili smanjivanje teksta

Skaliranje monitora mijenja veličinu svega. Ako želiš samo veći ili manji _tekst_, za to postoji jedan jedini gumb:

```
omarchy display text size 14
```

To prima veličinu u pikselima između 9 i 20 i zajedno pomiče Omarchy ljusku, GTK aplikacije i tvoj terminal, pa cijela radna površina ostaje u proporciji. Pokreni je bez argumenta da vidiš gdje si, a `omarchy display text size reset` za povratak na zadanu vrijednost. Foot je jedini koji zaostaje: nema načina za ponovno učitavanje svoje konfiguracije, pa pokrenuti terminali zadržavaju staru veličinu dok ne otvoriš novi.

### Proširivanje i zrcaljenje zaslona prijenosnog računala

Kad na prijenosno računalo spojiš vanjski zaslon, prikaz se automatski proširuje. Ali to možeš promijeniti u zrcaljenje pomoću _Extend_ | _Mirror_ na ploči za zaslon u gornjoj traci, _Trigger > Hardware_ u izborniku Omarchyja ili `Super + Ctrl + Alt + Delete`. To je posebno korisno ako je taj vanjski zaslon projektor, a želiš nešto pokazati dok radiš.

Kad proširuješ, zatvaranje poklopca prijenosnog računala automatski će isključiti unutarnji zaslon. Otvaranje poklopca ponovno će ga uključiti. Time možeš upravljati i ručno pomoću _Trigger > Hardware_ u izborniku Omarchyja ili `Super + Ctrl + Delete`.

Dok je prijenosno računalo priključeno na napajanje, zatvaranje poklopca nikad ga ne uspavljuje, pa prijenosno računalo na docku ostaje budno čak i ako se vanjski zaslon nakratko odspoji. Bez spojenog vanjskog zaslona, zatvaranje poklopca na napajanju samo ga zaključava. Na bateriji se zatvaranjem poklopca suspendira kao i obično.

### Raspored više zaslona

Hyprland odlično radi s više zaslona. Ploča za zaslon u gornjoj traci crta ih tamo gdje se nalaze: povuci jedan uz bok drugoga da ga premjestiš tamo i raspored se sprema s ostalim postavkama svakog monitora. Za sve što ploča ne pokriva, više o njihovu rasporedu pročitaj u [dokumentaciji Hyprlanda za monitore](https://wiki.hypr.land/Configuring/Basics/Monitors/). U Omarchyju to ide u `~/.config/hypr/monitors.lua` kao unosi `hl.monitor` — datoteka dolazi s komentiranim primjerima za isključivanje monitora, načine rada koje ploča ne nudi, 10-bitnu boju i promjenjivu brzinu osvježavanja.

Svaki monitor ima vlastitih radnih prostora 1 do 10, pa `Super + 1` uvijek znači prvi radni prostor monitora na kojem se nalaziš. Iza kulisa Hyprland i dalje numerira radne prostore preko svih monitora: zaslon tvog prijenosnog računala (ili prvi monitor) dobiva 1–10, sljedeći monitor 11–20 i tako dalje, a svaki monitor zadržava svoj blok svaki put kad ga spojiš. Te brojeve koristi ako pišeš [pravila za radne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ili pravila za prozore za određeni monitor, pa je radni prostor 12 drugi radni prostor tvog drugog monitora. `~/.local/state/omarchy/monitors/workspaces` navodi koji blok ima svaki monitor.

Tipke sa strelicama rade preko monitora koji u tvom rasporedu dijele rub. Zasloni koji se dodiruju samo u kutu ili između kojih postoji razmak nisu susjedi, pa za prelazak među njima koristi `Ctrl + Alt + Tab`.

| Tipkovnički prečac | Preko monitora |
| --- | --- |
| `Super + Arrow` | Pomiče fokus na monitor s te strane kad u tom smjeru više ne ostane nijedan prozor |
| `Super + Shift + Arrow` | Zamjenjuje se s prozorom na monitoru s te strane |
| `Super + Alt + Arrow` | Pomiče prozor u grupu na monitoru s te strane |
| `Super + Shift + Ctrl + Arrow` | Pomiče prozor na monitor s te strane, na radni prostor koji prikazuje |
| `Super + Shift + Alt + Arrow` | Pomiče radni prostor na monitor s te strane, zadržavajući njegov broj ako je slobodan |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pomiče fokus na sljedeći ili prethodni monitor, bez obzira na raspored |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostaju na monitoru na kojem se nalaziš |

Pogledaj i [Hyprmon](https://github.com/erans/hyprmon/), ako želiš TUI koji će ti pomoći pri pozicioniranju više zaslona.

### Upravljanje svjetlinom

Svjetlinom monitora upravlja se namjenskim funkcijskim tipkama za povećavanje/smanjivanje svjetline. Ako držiš shift dok ih pritišćeš, prijeći ćeš na maksimalnu ili minimalnu svjetlinu. Tipke upravljaju zaslonom na koji si fokusiran, pa se vanjski monitori koji govore DDC/CI podešavaju na isti način kao zaslon prijenosnog računala.

### Apple zasloni

Ako koristiš Apple zaslon, uobičajene tipke za svjetlinu na tipkovnici također će automatski raditi, ako si fokusiran na Apple zaslon. To se radi putem naredbe `asdcontrol`.

Imaj na umu da, ako koristiš Apple 6K XDR zaslon, na popisu `hyprctl monitors` možeš vidjeti fantomski zaslon. To možeš isključiti nečim poput `hl.monitor({ output = "DP-2", disabled = true })` u `~/.config/hypr/monitors.lua`.

Na Intel strojevima Apple zaslone trebaš spajati običnim Thunderbolt kabelom. Na drugim strojevima bez Thunderbolta obično ćeš morati koristiti [DP + USB-A -> USB-C kabel](https://www.amazon.com/dp/B0BNX7MS6N) da bi to radilo.
