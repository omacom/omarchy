# Napajanje, spanje in hibernacija

V tem poglavju je razloženo, kako vaš računalnik varčuje z energijo: profil napajanja, v katerem deluje, spanje (pri katerem vaša seja ostane v pomnilniku) in hibernacija (pri kateri se vaša seja shrani na disk, računalnik pa se izklopi). Spanje je privzeto vklopljeno. Hibernacijo nastavite z enim samim ukazom. Če se katera od njiju na vaši strojni opremi ne obnaša pravilno, jo lahko izklopite.

### Profili napajanja

Profil napajanja je kompromis med zmogljivostjo in avtonomijo baterije. Na prenosniku si Omarchy vaš profil zapomni ločeno za priklopljeno napajanje in za delovanje na baterijo ter med njima preklaplja, ko računalnik priklopite in izklopite. Privzeto to pomeni zmogljivost na AC in uravnoteženi način na baterijo.

Najhitreje ga spremenite na plošči za napajanje v zgornji vrstici (`Super + Ctrl + P`), kjer so navedeni profili, ki jih ponuja vaš računalnik. Če ima vaš prenosnik tipko za zmogljivost, z njo preklapljate med njimi. Na podprtih prenosnikih nastavi tudi omejitev polnjenja, z dopolnitvijo do 100 % za takrat, ko potujete.

![Plošča za napajanje, ki prikazuje napolnjenost baterije, njeno stanje, en dan zgodovine baterije in tri profile napajanja](images/power-panel.webp)

Iz terminala:

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy powerprofiles list` | Prikaže profile, ki jih ponuja vaš računalnik |
| `omarchy powerprofiles set autodetect power-saver` | Nastavi profil za stanje, v katerem ste trenutno |
| `omarchy powerprofiles set battery power-saver` | Nastavi profil za stanje po imenu, ne da bi karkoli izklopili |

Kar koli izberete, boste dobili nazaj, ko boste naslednjič v tem stanju.

Na računalniku z zelo malo pomnilnika ali na takem, ki mora vse, kar ima, nameniti enemu samemu opravilu, lahko Omarchy zaženete sploh brez zgornje vrstice, plošč in animacij. Oglejte si [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Preklop spanja

Spanje je v sistemskem meniju, pod _System_ v meniju Omarchy ali na `Super + Esc`. Zapiranje pokrova prenosnika na baterijo prav tako preklopi v spanje (kaj pokrov naredi, ko ste priklopljeni na napajanje, si oglejte v razdelku [monitorji](34-monitors.md#extending-and-mirroring-laptop-displays)).

Če spanje na vašem računalniku ne deluje dosledno, v terminalu zaženite `omarchy toggle suspend`, da to možnost skrijete iz sistemskega menija. Z istim ukazom jo vrnete nazaj.

### Preklop hibernacije

Hibernacija ni nastavljena, dokler je ne zahtevate:

1. Poskrbite, da imate dovolj prostora na disku. Hibernacija na vašem zagonskem pogonu ustvari nosilec `/swap` v velikosti vašega pomnilnika RAM, tako da boste na računalniku z 32GB zanjo vedno potrebovali več kot 32GB prostega prostora.
2. V terminalu zaženite `omarchy hibernation setup`.
3. V sistemskem meniju (_System_ ali `Super + Esc`) poiščite možnost hibernacije in preverite, ali na vašem sistemu deluje dosledno.

Če ne deluje, jo znova odstranite z `omarchy hibernation remove`.

Hibernacija deluje s katerim koli zagonskim nalagalnikom (systemd-boot ali Limine), vendar ne, ko je vklopljen [Secure Boot](49-security.md#secure-boot), in ni na voljo na računalnikih Mac z Apple Silicon.

### NVIDIA DGX Spark in drugi računalniki GB10

Na računalnikih NVIDIA GB10, kot sta DGX Spark in ASUS Ascent GX10, sta spanje in hibernacija izklopljena, tako kot v sistemu NVIDIA DGX OS, ker za zdaj še ni dokazano, da spanje na tej strojni opremi deluje. Preklop spanja in nastavitev hibernacije tam ne veljata.

Če želite spanje kljub temu znova vklopiti, s `sudo rm` odstranite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`. Spanje se nato vrne v meni, hibernacijo pa lahko nastavite kot na drugih računalnikih. Z zagonom `sudo omarchy apply hardware --install-user "$USER"` datoteko vrnete nazaj.
