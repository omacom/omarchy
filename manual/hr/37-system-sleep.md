# Napajanje, spavanje i hibernacija

Ovo poglavlje objašnjava kako vaše računalo štedi energiju: profil napajanja u kojem radi, mirovanje (spavanje, pri čemu vaša sesija ostaje u memoriji) i hibernaciju (vaša se sesija sprema na disk, a računalo se isključuje). Mirovanje je uključeno prema zadanim postavkama. Za postavljanje hibernacije potrebna je jedna naredba. Ako se bilo što od toga na vašem hardveru ponaša loše, možete to isključiti.

### Profili napajanja

Profil napajanja vaga između performansi i trajanja baterije. Na prijenosnom računalu Omarchy vaš profil pamti odvojeno za rad dok je priključeno na napajanje i za rad na bateriji te se prebacuje između ta dva stanja kako računalo priključujete i isključujete. To odmah nakon instalacije znači performanse na AC i uravnoteženi način na bateriji.

Najbrži način da ga promijenite je ploča za napajanje u gornjoj traci (`Super + Ctrl + P`), koja navodi profile koje vaše računalo nudi. Ako vaše prijenosno računalo ima tipku za performanse, ona kruži kroz njih. Na podržanim prijenosnim računalima postavlja i ograničenje punjenja, uz dopunjavanje do 100% za putovanja.

![Ploča za napajanje koja prikazuje napunjenost baterije, zdravlje, povijest baterije za jedan dan i tri profila napajanja](images/power-panel.webp)

Iz terminala:

| Naredba | Što radi |
| --- | --- |
| `omarchy powerprofiles list` | Prikazuje profile koje vaše računalo nudi |
| `omarchy powerprofiles set autodetect power-saver` | Postavlja profil za stanje u kojem se trenutačno nalazite |
| `omarchy powerprofiles set battery power-saver` | Postavlja profil za stanje prema nazivu, bez isključivanja bilo čega iz napajanja |

Što god odaberete, to ćete dobiti natrag sljedeći put kad budete u tom stanju.

Na računalu s vrlo malo memorije ili onom koje sve što ima treba dati jednom poslu, Omarchy možete pokretati uopće bez gornje trake, ploča i animacija. Pogledajte [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Uključivanje i isključivanje mirovanja

Mirovanje se nalazi u izborniku sustava, pod _System_ u izborniku Omarchy ili na `Super + Esc`. Zatvaranje poklopca prijenosnog računala na bateriji također ga stavlja u mirovanje (pogledajte [monitore](34-monitors.md#extending-and-mirroring-laptop-displays) za ono što poklopac radi kad ste priključeni na napajanje).

Ako mirovanje na vašem računalu ne radi dosljedno, pokrenite `omarchy toggle suspend` u terminalu da sakrijete tu mogućnost iz izbornika sustava. Ista naredba vraća je natrag.

### Uključivanje i isključivanje hibernacije

Hibernacija nije postavljena dok to ne zatražite:

1. Provjerite imate li dovoljno prostora na disku. Hibernacija stvara volumen `/swap` na vašem pogonu za pokretanje veličine vaše RAM memorije, pa ćete na računalu s 32GB za to uvijek trebati 32GB+ slobodnog prostora.
2. Pokrenite `omarchy hibernation setup` u terminalu.
3. Potražite mogućnost hibernacije u izborniku sustava (_System_ ili `Super + Esc`) i provjerite radi li dosljedno na vašem sustavu.

Ako ne radi, uklonite je ponovno naredbom `omarchy hibernation remove`.

Hibernacija radi s oba bootloadera (systemd-boot ili Limine), ali ne dok je uključen [Secure Boot](49-security.md#secure-boot), i nije dostupna na Apple Silicon Mac računalima.

### NVIDIA DGX Spark i ostala GB10 računala

Na NVIDIA GB10 računalima, kao što su DGX Spark i ASUS Ascent GX10, mirovanje i hibernacija isključeni su, kao i u NVIDIA-inom DGX OS-u, jer još nije pokazano da spavanje radi na tom hardveru. Prebacivanje mirovanja i postavljanje hibernacije tamo se ne primjenjuju.

Da ipak ponovno uključite spavanje, uklonite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` naredbom `sudo rm`. Mirovanje se tada vraća u izbornik, a hibernacija se može postaviti kao na ostalim računalima. Pokretanje `sudo omarchy apply hardware --install-user "$USER"` vraća datoteku natrag.
