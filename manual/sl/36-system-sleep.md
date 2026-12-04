# Spanje sistema

Omarchy privzeto omogoči mirovanje in, ko je nastavljena, tudi hibernacijo, če pa imate na svoji napravi težave s katerim od njiju, ju lahko izklopite.

Na napravah NVIDIA GB10, kot sta DGX Spark in ASUS Ascent GX10, sta mirovanje in hibernacija izklopljena, tako kot v NVIDIA DGX OS, ker spanje na tej strojni opremi še ni dokazano delovalo. Preklop mirovanja in nastavitev hibernacije tam ne veljata. Če želite spanje znova vklopiti, s `sudo rm` odstranite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`; mirovanje se nato vrne v meni, hibernacijo pa lahko nastavite kot na drugih napravah. Zagon `sudo omarchy apply hardware --install-user "$USER"` datoteko vrne nazaj.

### Profili napajanja

Na prenosniku si Omarchy vaš profil napajanja zapomni ločeno za priključenost na napajanje in za delovanje na baterijo ter med njima preklaplja, ko napajanje priklopite in odklopite. Privzeto to pomeni zmogljivost na omrežnem napajanju in uravnotežen način na bateriji.

Najhitreje ga spremenite prek plošče za napajanje v zgornji vrstici (`Super + Ctrl + P`), ki navede profile, ki jih vaša naprava ponuja. Na podprtih prenosnikih nastavi tudi omejitev polnjenja, z dopolnitvijo do 100 % za čas, ko potujete.

Kaj vaša naprava ponuja, lahko vidite z `omarchy powerprofiles list`, želenega za stanje, v katerem ste trenutno, pa nastavite z `omarchy powerprofiles set autodetect power-saver`. Če želite nastaviti drugo stanje, ne da bi karkoli odklopili, ga poimenujte neposredno: `omarchy powerprofiles set battery power-saver`. Karkoli izberete, boste dobili nazaj, ko boste naslednjič v tem stanju.

### Preklop mirovanja

Mirovanje preklopite tako, da v terminalu zaženete `omarchy toggle suspend`. To samo pokaže/skrije možnost pod _Sistem_ (ali `Super + Esc`), nato pa lahko vidite, ali na vašem sistemu deluje dosledno. Če ne, jo lahko z istim ukazom znova skrijete.

### Preklop hibernacije

Hibernacijo nastavite tako, da v terminalu zaženete `omarchy hibernation setup` (na računalnikih Mac z Apple Silicon ni na voljo). Hibernacija na vašem zagonskem pogonu ustvari podzvezek /swap v velikosti vaše dodelitve fizičnega pomnilnika RAM, zato poskrbite, da boste imeli dovolj prostora na pretek. Na napravi s 32 GB boste za ta zvezek vedno potrebovali 32 GB+ prostega prostora. Hibernacija deluje tako s systemd-boot kot z Limine, ne pa tudi, ko je vklopljen [Varni zagon](48-security.md#secure-boot).

Ko bo nastavljena, boste možnost hibernacije videli pod _Sistem_ (ali `Super + Esc`), nato pa lahko vidite, ali na vašem sistemu deluje dosledno. Če ne, jo lahko znova odstranite z zagonom `omarchy hibernation remove`.
