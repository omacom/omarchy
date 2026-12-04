# Mirovanje sustava

Omarchy prema zadanim postavkama omogućuje obustavu, a hibernaciju nakon što je postavite, ali ako na svom računalu imate problema s bilo čime od toga, možete ih isključiti.

Na NVIDIA GB10 računalima, kao što su DGX Spark i ASUS Ascent GX10, obustava i hibernacija isključene su, kao i u NVIDIA DGX OS-u, jer još nije dokazano da mirovanje radi na tom hardveru. Prekidač za obustavu i postavljanje hibernacije tamo se ne primjenjuju. Da biste ponovno uključili mirovanje, uklonite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` pomoću `sudo rm`; obustava se zatim vraća u izbornik, a hibernacija se može postaviti kao i na drugim računalima. Pokretanje `sudo omarchy apply hardware --install-user "$USER"` vraća datoteku.

### Profili napajanja

Na prijenosnom računalu Omarchy zasebno pamti vaš profil napajanja za rad dok je priključeno na napajanje i za rad na bateriju te se prebacuje između njih kako ga priključujete i isključujete. Po zadanim postavkama to znači performanse na AC napajanju i uravnoteženi način na bateriji.

Najbrži način da ga promijenite ploča je za napajanje u gornjoj traci (`Super + Ctrl + P`), koja navodi profile koje vaše računalo nudi. Na podržanim prijenosnim računalima ona također postavlja ograničenje punjenja, uz dopunjavanje do 100% za vrijeme putovanja.

Pomoću `omarchy powerprofiles list` možete vidjeti što vaše računalo nudi, a pomoću `omarchy powerprofiles set autodetect power-saver` postaviti onaj koji želite za stanje u kojem se trenutno nalazite. Da biste postavili drugo stanje, a da ništa ne isključujete, izravno ga imenujte: `omarchy powerprofiles set battery power-saver`. Što god odaberete, to ćete ponovno dobiti sljedeći put kada budete u tom stanju.

### Uključivanje i isključivanje obustave

Obustavu uključujete i isključujete pokretanjem `omarchy toggle suspend` iz terminala. Time se samo otkriva/skriva mogućnost pod _Sustav_ (ili `Super + Esc`), a zatim možete provjeriti radi li dosljedno na vašem sustavu. Ako ne radi, možete je ponovno sakriti istom naredbom.

### Uključivanje i isključivanje hibernacije

Hibernaciju postavljate pokretanjem `omarchy hibernation setup` iz terminala (nije dostupna na Apple Silicon Macovima). Hibernacija stvara /swap podvolumen na vašem pogonu za pokretanje, veličine vaše dodjele fizičke RAM memorije, pa pripazite da imate dovoljno slobodnog prostora. Na računalu s 32GB uvijek će vam za ovaj volumen trebati 32GB+ slobodnog prostora. Hibernacija radi i sa systemd-boot i s Limine, ali ne dok je [Sigurno pokretanje](48-security.md#secure-boot) uključeno.

Nakon postavljanja vidjet ćete mogućnost hibernacije pod _Sustav_ (ili `Super + Esc`), a zatim možete provjeriti radi li dosljedno na vašem sustavu. Ako ne radi, možete je ponovno ukloniti pokretanjem `omarchy hibernation remove`.
