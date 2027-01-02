# Odpravljanje težav

To poglavje je namenjeno primerom, ko je nekaj pokvarjeno. Spodaj poiščite svoj simptom. Za vprašanja »kako lahko ...« glejte [pogosta vprašanja](51-faq.md).

Če vaša težava ni navedena tukaj, v terminalu zaženite `omarchy debug`. Izberite _Upload log_ in delite povezavo v #omarchy-help na [Discord](https://omarchy.org/discord). Če nimate povezave, izberite _Save in current directory_ in delite dnevnik, ko boste spet na spletu.

## Namestitev in zagon

### USB-ključ se ne zažene

Pred zagonom s ključa v nastavitvah UEFI (zaslon za nastavitev vdelane programske opreme, imenovan tudi BIOS) izklopite **Secure Boot**, vendar pustite **TPM 2.0** vklopljen. Namestitveni program se z vklopljenim Secure Boot ne more zagnati. Ko je Omarchy nameščen, [znova nastavite Secure Boot](49-security.md#secure-boot). Glejte [Namestitev Omarchy](02-getting-started.md).

### Ne morem vnesti gesla za disk ob zagonu

Verjetno uporabljate tipkovnico Bluetooth. Gesla za disk z njo ob zagonu ni mogoče vnesti, tako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na PC-ju. Uporabite tipkovnico s kablom ali sprejemnikom 2.4GHz. Glejte [Namestitev Omarchy](02-getting-started.md).

### Windows je izginil iz zagonskega menija

Zaženite `omarchy boot backend`, da vidite, kateri zagonski nalagalnik imate. Pri `systemd-boot` med zagonom računalnika držite `Space`, da se prikaže meni, in če Windows ni na seznamu, namesto tega izberite Windows Boot Manager iz zagonskega menija vašega računalnika. Pri `limine` zaženite `limine-scan`, da dodate Windows. Glejte [dvojni zagon](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows zahteva obnovitveni ključ za BitLocker

To se zgodi, ko Windows z BitLockerjem zaženete iz zagonskega menija Omarchy. Namesto tega ga zaženite iz zagonskega menija vašega računalnika. Glejte [dvojni zagon](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavitev Secure Boot ne uspe ali sporoči napako

Glejte [tabelo za odpravljanje težav s Secure Boot](49-security.md#troubleshooting).

## Posodobitve

### Posodobitev je pokvarila moj sistem

Vrnite se na posnetek, izdelan tik pred posodobitvijo: glejte [posnetki sistema](48-system-snapshots.md). Če to ne pomaga, zaženite `omarchy debug`, izberite _Upload log_ in delite povezavo v #omarchy-help na [Discord](https://omarchy.org/discord). Kot zadnjo možnost `omarchy reinstall` znova namesti vsak privzeti paket in konfiguracijo ter prepiše vaše spremembe konfiguracije. Glejte [ponastavitev na privzete vrednosti](44-dotfiles.md#resetting-to-the-defaults).

## Prijava

### Moje geslo je zavrnjeno ob prijavi ali pri sudo

Verjetno ste ga desetkrat napačno vnesli in ste bili zaklenjeni. Zaklepanje se po dveh minutah samo odpravi.

Če imate drug skrbniški račun, pritisnite `Ctrl + Alt + F2`, da se vanj prijavite na besedilni konzoli, in zaženite `sudo faillock --reset --user <your-username>`. Sicer počakajte, da se zaklepanje odpravi, preden poskusite znova.

### Moje geslo je sprejeto, vendar se vrnem na prijavni zaslon

Pokvarjena datoteka z okoljem seje lahko prepreči zagon namizja, tudi ko je vaše geslo pravilno. To je še posebej vredno preveriti po urejanju `~/.config/uwsm/env.d/`.

Pritisnite `Ctrl + Alt + F2`, prijavite se z običajnim uporabniškim imenom in geslom ter preglejte uporabniški dnevnik trenutnega zagona:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Poiščite napako, ki poimenuje eno od vaših okoljskih datotek, in to datoteko premaknite iz `env.d`, preden se poskusite znova prijaviti. Če napaka na primer poimenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Usodna napaka med izvajanjem preglasitve lahko prepreči zagon namizja. Vrnitev na posnetek sistema pusti te datoteke v `/home` takšne, kot so.

Ko se lahko prijavite, popravite shranjeno kopijo, preden jo premaknete nazaj. `bash -n` ujame sintaktične napake, ne da bi zažnal datoteko. Med preizkušanjem sprememb imejte odprt delujoč terminal.

### Namizje se ne zažene ali pa ima naprava premalo pomnilnika zanj

Tiny je Omarchy, pri katerem je odstranjeno vse razen upravljalnika oken. Dobite Hyprland z bližnjicami in pravimi okni, majhno vrstico stanja z delovnimi prostori, uro in baterijo ter majhen zaganjalnik na `Super + Space`, ki odpira aplikacije ter znova zažene ali zaustavi sistem. Zgornja vrstica, plošče, obvestila in animacije ostanejo izklopljeni.

Želeli bi ga v dveh primerih: kot pot nazaj, ko se celotno namizje ne zažene, ali za poganjanje naprave z zelo malo pomnilnika (prenosnik z 2 GB, Raspberry Pi) ali naprave, ki mora ves svoj pomnilnik nameniti eni nalogi, kot je lokalni model.

Za vstop za en zagon, ko je namizje pokvarjeno:

1. Med zagonom računalnika prikažite zagonski meni. Pri systemd-boot držite `Space`. Pri Limine pritisnite katero koli tipko, takoj ko se prikaže. (`omarchy boot backend` vam je povedal, katerega imate, takrat ko je vse še delovalo; če ne veste, poskusite oba.)
2. Pri systemd-boot izberite _Tiny Omarchy_. Pri Limine pritisnite `e` na vnosu Omarchy in na konec ukazne vrstice jedra dodajte `omarchy.tiny`.
3. Prijavite se, odprite terminal in popravite, kar je pokvarjeno. Naslednji zagon bo spet celotno namizje.

Če želite ostati v Tiny, dokler ne rečete drugače:

1. Odprite meni System (`Super + Escape`), držite `Ctrl` in _Reboot_ se spremeni v _Reboot into Tiny_. Ali zaženite `omarchy system tiny on`.
2. Za vrnitev zaženite `omarchy system tiny off`, ki znova zažene celotno namizje.

`omarchy system tiny status` vam pove, v katerem ste in kateri bo naslednji zagon.

Nekaj stvari v Tiny deluje drugače, ker deli, ki jih običajno opravijo, ne tečejo:

- Zaklepanje s `Super + Ctrl + L`, zapiranje pokrova ali prehod v spanje vas odjavi na prijavni zaslon. Ko je naprava nedejavna, se nič ne zaklene, vendar se na prenosniku zaslon izklopi po desetih minutah brez tipkanja ali premikanja kazalca (samo drsenje, klikanje ali dotikanje ne šteje), katera koli tipka pa ga znova vklopi. Videoposnetki in igre ga ohranjajo vklopljenega.
- Obvestil ni.
- Wi-Fi in Bluetooth nastavite iz terminala: `nmtui` za Wi-Fi in `omarchy bluetooth start` za vklop Bluetootha, preden uporabite `omarchy bluetooth`.
- Vse, kar bi sicer prikazalo poziv za geslo, namesto tega potrebuje `sudo` v terminalu.
- Teme spremenite z `omarchy theme set`.

## Tipkovnica in zaslon

### Vse moje bližnjice s Super so prenehale delovati

Na nekaterih prenosnikih ASUS ROG in TUF je `Fn + Super` zlahka spregledana kombinacija, ki preklopi zaklepanje tipke Windows v vdelani programski opremi (namenjeno igranju iger, da igre ne zapustite po pomoti). Na zaslonu vas nič ne opozori, da se je to zgodilo. Ko je zaklepanje vklopljeno, Super ne oddaja ničesar, zato vsaka bližnjica Omarchy, ki uporablja Super, preprosto preneha delovati in zdi se, kot da se je Hyprland pokvaril.

Enkrat pritisnite `Fn + Super`, preden začnete kopati po `~/.config/hypr/`, in če to ne vrne Super, pritisnite znova, da zaklepanja ne pustite vklopljenega. To ni Fn-lock, ki spremeni samo delovanje vrste tipk F.

### Nekatere aplikacije so na mojem zaslonu prevelike ali premajhne

Aplikacije GTK in X11 si delijo eno merilo na vseh zaslonih. Ko je priklopljenih več zaslonov, so lahko aplikacije na gostejšem videti majhne. Če so aplikacije prevelike, preverite preglasitev `GDK_SCALE` v `~/.config/hypr/monitors.lua`. V plošči za zaslon (`Super + Ctrl + D`) izberite merilo za svoj zaslon in znova zaženite prizadete aplikacije. Glejte [monitorji](34-monitors.md#when-some-apps-come-out-oversized).

Pri Spotify lahko s `Ctrl + Minus` pomanjšate uporabniški vmesnik (in s `Ctrl + Plus` ga povečate).

## Strojna oprema

### Ali vsa moja strojna oprema deluje?

V terminalu zaženite `omarchy rollcall`. Preveri stvari, ki na novi ali nenavadni strojni opremi običajno manjkajo, in za vsako pove pass, fail ali skip, skupaj z razlogom:

| Preverjanje | Uspešno, ko |
| --- | --- |
| `wifi` | Vmesnik Wi-Fi ima gonilnik in NetworkManager ga lahko uporablja |
| `bluetooth` | Krmilnik Bluetooth ima gonilnik in je vklopljen |
| `audio-output` | Zvočniki ali slušalke dosežejo zvočni sistem |
| `audio-input` | Tudi vgrajeni mikrofon ga doseže (prenosniki) |
| `panel` | Vgrajeni zaslon je priklopljen (prenosniki) |
| `backlight` | Svetlost vgrajenega zaslona je mogoče nastaviti (prenosniki) |
| `touchpad` | Vgrajena sledilna ploščica je zaznana (prenosniki) |
| `graphics` | Namizje riše GPU, ne CPU |
| `battery` | Stanje napolnjenosti in zdravje baterije je mogoče prebrati |
| `services` | Nobena sistemska storitev ni odpovedala |

Strojna oprema, ki je vaša naprava nima, je preskočena, prav tako radio, ki ste ga sami izklopili. Strojna oprema, ki je prisotna brez delujočega gonilnika, je napaka.

Poimenujte preverjanja, če želite zagnati samo nekatera, na primer `omarchy rollcall wifi bluetooth`. Ničesar ne spremeni in ne potrebuje gesla.

Poročilo izpusti vse osebno, kot so imena omrežij, serijske številke in vaše uporabniško ime, zato ga lahko prilepite neposredno v [težavo na GitHubu](https://github.com/omacom/omarchy/issues) ali v #omarchy-help na Discord.

### Wi-Fi, Bluetooth, zvok ali sledilna ploščica so pravkar prenehali delovati

Preden znova zaženete sistem, poskusite znova zagnati samo problematični del. _Update > Hardware_ v meniju Omarchy (`Super + Space`) vsebuje Wi-Fi, Bluetooth, Audio in Trackpad, ponovna obremenitev enega od njih pa odpravi večino situacij »pred petimi minutami je še delovalo«: slušalke Bluetooth, ki se ne želijo znova povezati, sledilna ploščica, ki je po spanju obmrla, zvok, ki je izginil, ko ste izklopili monitor.

### Moji zunanji zvočniki ne predvajajo

Verjetno zato, ker niso nastavljeni kot primarni izhod. Kliknite ikono zvočnika na desni strani zgornje vrstice in odprla bo ploščo za glasnost, kjer lahko izberete izhodno napravo (in mešate tudi glasnost posameznih aplikacij).

### Zvočniki mojega prenosnika zvenijo čudno

Na nekaterih prenosnikih Omarchy samodejno uporabi uglasitev zvočnikov, ki popravi frekvenčni odziv vgrajenih zvočnikov. `omarchy audio tuning status` vam pove, ali je kakšna aktivna na vaši napravi, `omarchy audio tuning off` pa jo izklopi, če želite raje slišati zvočnike surove.

### Spanje ali hibernacija ne delujeta zanesljivo

Vsa strojna oprema ne spi dobro. Preklop v spanje lahko skrijete z `omarchy toggle suspend`, hibernacijo pa odstranite z `omarchy hibernation remove`. Glejte [napajanje, spanje in hibernacija](37-system-sleep.md).

### Kamera na mojem Macu z Intelom se ne prikaže

Njena vdelana programska oprema se prenese, ko je Mac na spletu. Glejte [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacije

### Pozivi za avtorizacijo 1Password za agenta SSH ali CLI se ne prikažejo

Obstajata dva možna razloga:

1. Strojno pospeševanje je izklopljeno. Da se prikaže podroben poziv za odobritev, mora biti v 1Password vklopljeno _Settings > Advanced > Use Hardware Acceleration_. Za začetek delovanja je potreben ponovni zagon.
2. Od zagona niste zagnali 1Password. Zaženite ga in pozivi se prikažejo.

![Napredne nastavitve 1Password z označenim Use Hardware Acceleration](images/troubleshooting-1password.webp)
