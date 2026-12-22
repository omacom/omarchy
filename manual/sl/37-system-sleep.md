# Napajanje, spanje in mirovanje

To poglavje pokriva, kako vaša naprava varčuje z energijo: profil napajanja, v katerem deluje, začasno zaustavitev (spanje, pri katerem vaša seja ostane v pomnilniku) in mirovanje (vaša seja se shrani na disk in naprava se izklopi). Začasna zaustavitev je privzeto vklopljena. Mirovanje nastavite z enim samim ukazom. Če se katero od njiju na vaši strojni opremi ne obnaša pravilno, ju lahko izklopite.

### Profili napajanja

Profil napajanja je kompromis med zmogljivostjo in življenjsko dobo baterije. Na prenosniku si Omarchy vaš profil zapomni ločeno za priklopljeno napajanje in za delovanje na baterijo ter med njima preklaplja, ko napravo priklopite in izklopite. Privzeto to pomeni zmogljivost na napajanju z izmeničnim tokom in uravnoteženo delovanje na bateriji.

Najhitreje ga spremenite s ploščo za napajanje v zgornji vrstici (`Super + Ctrl + P`), ki navede profile, ki jih ponuja vaša naprava. Na podprtih prenosnikih nastavi tudi omejitev polnjenja, z dopolnitvijo do 100% za takrat, ko potujete.

![Plošča za napajanje, ki prikazuje napolnjenost baterije, stanje baterije, zgodovino baterije za en dan in tri profile napajanja](images/power-panel.webp)

Iz terminala:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Shows the profiles your machine offers |
| `omarchy powerprofiles set autodetect power-saver` | Sets the profile for the state you're currently in |
| `omarchy powerprofiles set battery power-saver` | Sets the profile for a state by name, without unplugging anything |

Karkoli izberete, boste dobili nazaj naslednjič, ko boste v tem stanju.

Na napravi z zelo malo pomnilnika ali na taki, ki mora vse, kar ima, nameniti enemu samemu opravilu, lahko Omarchy uporabljate povsem brez zgornje vrstice, plošč in animacij. Glejte [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Vklop in izklop začasne zaustavitve

Začasna zaustavitev je v sistemskem meniju, pod _Sistem_ v meniju Omarchy ali na `Super + Esc`. Tudi zapiranje pokrova prenosnika na bateriji sproži začasno zaustavitev (glejte [monitorji](34-monitors.md#extending-and-mirroring-laptop-displays) za to, kaj pokrov naredi, ko ste priklopljeni).

Če začasna zaustavitev na vaši napravi ne deluje dosledno, v terminalu zaženite `omarchy toggle suspend`, da možnost skrijete iz sistemskega menija. Isti ukaz jo prikaže nazaj.

### Vklop in izklop mirovanja

Mirovanje ni nastavljeno, dokler ga ne zahtevate:

1. Prepričajte se, da imate prostor na disku. Mirovanje na vašem zagonskem pogonu ustvari nosilec `/swap` v velikosti vašega RAM, zato boste na napravi z 32GB vedno potrebovali več kot 32GB prostega prostora zanj.
2. V terminalu zaženite `omarchy hibernation setup`.
3. Poiščite možnost mirovanja v sistemskem meniju (_Sistem_ ali `Super + Esc`) in preverite, ali na vašem sistemu deluje dosledno.

Če ne deluje, ga znova odstranite z `omarchy hibernation remove`.

Mirovanje deluje z obema zagonskima nalagalnikoma (systemd-boot ali Limine), ne pa, ko je vklopljen [Secure Boot](49-security.md#secure-boot), in ni na voljo na Macih z Apple Silicon.

### NVIDIA DGX Spark in druge naprave GB10

Na napravah NVIDIA GB10, kot sta DGX Spark in ASUS Ascent GX10, sta začasna zaustavitev in mirovanje izklopljena, tako kot v NVIDIINEM DGX OS, ker še ni bilo dokazano, da spanje na tej strojni opremi deluje. Preklop začasne zaustavitve in nastavitev mirovanja tam ne veljata.

Če želite spanje vseeno znova vklopiti, s `sudo rm` odstranite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`. Začasna zaustavitev se nato vrne v meni, mirovanje pa lahko nastavite kot na drugih napravah. Zagon `sudo omarchy apply hardware --install-user "$USER"` datoteko vrne nazaj.
