# Odpravljanje težav

### Z posodobitvijo sem pokvaril sistem!

Najprej poskusite [vrniti sistem](47-system-snapshots.md) na različico pred vašo zadnjo posodobitvijo. Če to ne deluje, z `omarchy-debug` delite svojo težavo na #omarchy-help v Discordu. In če vse to odpove, lahko z `omarchy-reinstall` znova namestite privzete konfiguracije in pakete.

### Zakaj so nekatere aplikacije na mojem zaslonu tako velike?

Omarchy za aplikacije GTK in X11 predpostavlja zaslon z visoko ločljivostjo v merilu 2x, zato nastavi `GDK_SCALE` na 2, dokler v nadzorni plošči za zaslon (`Super + Ctrl + D`) ne izberete merila. Če imate zaslon 1x in so aplikacije GTK ali X11 prevelike, zanj v nadzorni plošči za zaslon izberite 1x ali dodajte `hl.env("GDK_SCALE", "1")` v `~/.config/hypr/monitors.lua` (in nato znova zaženite vsako aplikacijo, ki je prevelika). Glejte [priročnik o monitorjih](33-monitors.md).

Pri Spotifyju lahko z `Ctrl + Minus` pomanjšate uporabniški vmesnik (z `Ctrl + Plus` pa ga povečate).

### Zakaj so vse moje bližnjice s tipko Super prenehale delovati?

Na nekaterih prenosnikih ASUS ROG in TUF je `Fn + Super` kombinacija tipk, ki jo zlahka spregledate, in preklopi zaklepanje tipke Windows v vdelani programski opremi (namenjeno igranju iger, da igre po pomoti ne zapustite). Nič na zaslonu vam ne pove, da se je to zgodilo. Dokler je zaklepanje vklopljeno, Super ne oddaja prav nič — zato vsaka bližnjica v Omarchyju, ki uporablja Super, preprosto preneha delovati, in zdi se, kot da se je pokvaril Hyprland.

Enkrat pritisnite `Fn + Super`, preden začnete brskati po `~/.config/hypr/`, in če to ne obudi Superja, pritisnite znova, da zaklepanja ne pustite vklopljenega. To ni zaklepanje Fn, ki spremeni le delovanje vrste tipk F.

### Moj Wi-Fi, Bluetooth, zvok ali sledilna ploščica je kar prenehala delovati

Preden znova zaženete računalnik, poskusite samostojno znova zagnati moteči podsistem. _Update > Hardware_ v meniju Omarchy vsebuje Wi-Fi, Bluetooth, Audio in Trackpad, vnovični zagon katerega od njih pa odpravi večino situacij „še pred petimi minutami je delovalo“ — slušalke Bluetooth, ki se nočejo znova povezati, sledilno ploščico, ki po spanju ne deluje več, zvok, ki je izginil, ko ste odklopili monitor.

### Zakaj moji zunanji zvočniki ne predvajajo zvoka?

Verjetno zato, ker niso nastavljeni kot primarni izhod. Kliknite ikono zvočnika na desni strani vrstice in odprl se bo pojavni okvir za glasnost, kjer lahko izberete izhodno napravo (in prilagodite tudi glasnost za posamezne aplikacije).

### Zvočniki mojega prenosnika zvenijo čudno

Na nekaterih prenosnikih Omarchy samodejno uporabi uglasitev zvočnikov, ki popravi frekvenčni odziv vgrajenih zvočnikov. `omarchy audio tuning status` vam pove, ali je katera aktivna na vašem računalniku, `omarchy audio tuning off` pa jo izklopi, če raje poslušate zvočnike brez obdelave.

### Zakaj se ne morem prijaviti ali uporabiti sudo s svojim geslom?

Verjetno ste ga desetkrat napačno vnesli in si zaklenili dostop. Zaklenitev se po dveh minutah sama izteče. Če ne morete čakati in se to dogaja na zaslonu za zaklepanje, lahko pritisnete `CTRL + ALT + F2`, da zaženete nov TTY, kjer se lahko prijavite kot root, nato pa zaženete `faillock --reset --user [your-username]`. To bo ponastavilo zaklenitev in pripravljeni boste.

### Moje geslo je sprejeto, a se vrnem na prijavni zaslon

Pokvarjena datoteka z okoljem seje lahko prepreči zagon namizja, tudi če je vaše geslo pravilno. To je še posebej vredno preveriti po urejanju `~/.config/uwsm/env.d/`.

Pritisnite `Ctrl + Alt + F2`, prijavite se z običajnim uporabniškim imenom in geslom ter preglejte uporabniški dnevnik trenutnega zagona:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Poiščite napako, ki poimenuje eno od vaših datotek z okoljem, kot je `bad substitution`, tik pred sporočilom, da oznaka izhoda env ni bila najdena. To datoteko premaknite iz `env.d`, preden se poskusite znova prijaviti. Če napaka na primer poimenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM preskoči datoteko s sintaktično napako, a usodna napaka, ki se pokaže šele med izvajanjem datoteke, kot je `bad substitution`, lahko še vedno prepreči zagon namizja. Vrnitev na posnetek sistema teh datotek ne popravi, ker se `/home` ne vrne v prejšnje stanje.

Ko se lahko prijavite, popravite shranjeno kopijo, preden jo premaknete nazaj. `sh -n` ujame sintaktične napake, ne da bi datoteko zagnal, a ne more ujeti vseh napak, ki se pojavijo, ko se datoteka naloži z ukazom source. Med preizkušanjem sprememb imejte odprt delujoč terminal.

### Zakaj se mi pozivi za pooblastitev 1Password za 1Password SSH Agent / CLI ne prikažejo?

Do tega lahko pride iz dveh razlogov:

Da se prikaže obogateni poziv za odobritev, mora biti vklopljena možnost Settings > Advanced > Use Hardware Acceleration. _Opomba: Da bo začela delovati, je potreben vnovični zagon._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Ali pa se poziv ne bo prikazal, če od zagona računalnika še niste zagnali 1Password.
