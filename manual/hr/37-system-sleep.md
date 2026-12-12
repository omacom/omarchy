# Energija, spavanje i hibernacija

Ovo poglavlje pokriva kako vaše računalo štedi energiju: profil energije u kojem radi, mirovanje (spavanje, pri čemu vaša sesija ostaje u memoriji) i hibernaciju (vaša je sesija spremljena na disk, a računalo isključeno). Mirovanje je uključeno prema zadanim postavkama. Za postavljanje hibernacije potrebna je jedna naredba. Ako se bilo što od toga na vašem hardveru ponaša loše, možete to isključiti.

### Profili energije

Profil energije kompromis je između performansi i trajanja baterije. Na prijenosnom računalu Omarchy pamti vaš profil odvojeno za priključeno napajanje i za rad na bateriji te se prebacuje između ta dva stanja kako priključujete i isključujete napajanje. Odmah po instalaciji to znači profil performansi na AC i uravnoteženi na bateriji.

Najbrži način da ga promijenite je ploča za energiju u gornjoj traci (`Super + Ctrl + P`), koja navodi profile koje vaše računalo nudi. Na podržanim prijenosnim računalima također postavlja ograničenje punjenja, uz dopunjavanje do 100% za kada putujete.

![Ploča za energiju koja prikazuje napunjenost baterije, zdravlje, dan povijesti baterije i tri profila energije](images/power-panel.webp)

S terminala:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Prikazuje profile koje vaše računalo nudi |
| `omarchy powerprofiles set autodetect power-saver` | Postavlja profil za stanje u kojem se trenutačno nalazite |
| `omarchy powerprofiles set battery power-saver` | Postavlja profil za stanje prema nazivu, bez isključivanja ičega |

Što god odaberete, to ćete dobiti sljedeći put kada budete u tom stanju.

Na računalu s vrlo malo memorije, ili onome koje bi sve što ima trebalo dati jednom poslu, Omarchy možete pokrenuti uopće bez gornje trake, ploča i animacija. Pogledajte [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Uključivanje i isključivanje mirovanja

Mirovanje se nalazi u izborniku sustava, pod _System_ u izborniku Omarchy ili na `Super + Esc`. Zatvaranje poklopca prijenosnog računala na bateriji također pokreće mirovanje (pogledajte [monitori](34-monitors.md#extending-and-mirroring-laptop-displays) za što poklopac radi kada ste priključeni).

Ako mirovanje ne radi dosljedno na vašem računalu, pokrenite `omarchy toggle suspend` u terminalu kako biste tu opciju sakrili iz izbornika sustava. Ista naredba je vraća.

### Uključivanje i isključivanje hibernacije

Hibernacija nije postavljena dok to ne zatražite:

1. Provjerite imate li prostora na disku. Hibernacija stvara `/swap` volumen na vašem pogonu za pokretanje veličine vašeg RAM-a, pa ćete na računalu s 32GB za to uvijek trebati 32GB+ slobodnog prostora.
2. Pokrenite `omarchy hibernation setup` u terminalu.
3. Potražite opciju hibernacije u izborniku sustava (_System_ ili `Super + Esc`) i provjerite radi li dosljedno na vašem sustavu.

Ako ne radi, ponovno je uklonite naredbom `omarchy hibernation remove`.

Hibernacija radi s oba bootloadera (systemd-boot ili Limine), ali ne dok je [Secure Boot](49-security.md#secure-boot) uključen, i nije dostupna na Apple Silicon Mac računalima.

### NVIDIA DGX Spark i ostala GB10 računala

Na NVIDIA GB10 računalima, kao što su DGX Spark i ASUS Ascent GX10, mirovanje i hibernacija isključeni su, kao i u NVIDIA-inom DGX OS-u, jer se još nije pokazalo da spavanje radi na tom hardveru. Prekidač za mirovanje i postavljanje hibernacije tamo se ne primjenjuju.

Da biste ipak ponovno uključili spavanje, uklonite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` pomoću `sudo rm`. Mirovanje se tada vraća u izbornik, a hibernacija se može postaviti kao na ostalim računalima. Pokretanjem `sudo omarchy apply hardware --install-user "$USER"` datoteka se vraća.
