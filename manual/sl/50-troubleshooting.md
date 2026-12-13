# Odpravljanje težav

To poglavje je za primere, ko je nekaj pokvarjeno. Spodaj poiščite svoj simptom. Za vprašanja »kako naredim ...« glejte [pogosta vprašanja](51-faq.md).

Če vaše težave tukaj ni, v terminalu zaženite `omarchy debug`. Izberite _Upload log_ in delite povezavo v #omarchy-help na [Discordu](https://omarchy.org/discord). Če ste brez povezave, izberite _Save in current directory_ in delite dnevnik, ko boste spet na spletu.

## Namestitev in zagon

### Ključek USB se ne zažene

Pred zagonom s ključka v nastavitvah UEFI (zaslon za nastavitev vdelane programske opreme, imenovan tudi BIOS) izklopite **Secure Boot**, **TPM 2.0** pa pustite vklopljen. Namestitveni program se z vklopljenim Secure Boot ne more zagnati. Secure Boot znova [nastavite](49-security.md#secure-boot), ko je Omarchy nameščen. Glejte [Namestitev Omarchy](02-getting-started.md).

### Ob zagonu ne morem vnesti gesla za disk

Verjetno uporabljate tipkovnico Bluetooth. Gesla za disk ob zagonu z nje ni mogoče vnesti, prav tako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na PC-ju. Uporabite tipkovnico s kablom ali ključkom 2.4GHz. Glejte [Namestitev Omarchy](02-getting-started.md).

### Windows je izginil iz zagonskega menija

Zaženite `omarchy boot backend`, da vidite, kateri zagonski nalagalnik imate. Pri `systemd-boot` med zagonom računalnika držite `Space`, da se prikaže meni, in če Windows ni na seznamu, namesto tega izberite Windows Boot Manager v zagonskem meniju samega računalnika. Pri `limine` zaženite `limine-scan`, da dodate Windows. Glejte [dvojni zagon](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows zahteva obnovitveni ključ za BitLocker

Do tega pride, ko Windows z BitLockerjem zaženete iz zagonskega menija Omarchy. Namesto tega ga zaženite iz zagonskega menija samega računalnika. Glejte [dvojni zagon](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavitev Secure Boot ne uspe ali sporoči napako

Glejte [tabelo za odpravljanje težav s Secure Boot](49-security.md#troubleshooting).

## Posodobitve

### Posodobitev je pokvarila moj sistem

Vrnite se na posnetek, narejen tik pred posodobitvijo: glejte [posnetki sistema](48-system-snapshots.md). Če to ne odpravi težave, zaženite `omarchy debug`, izberite _Upload log_ in delite povezavo v #omarchy-help na [Discordu](https://omarchy.org/discord). V skrajnem primeru `omarchy reinstall` vrne vsak privzeti paket in konfiguracijo ter prepiše vaše spremembe konfiguracije. Glejte [ponastavitev na privzete vrednosti](44-dotfiles.md#resetting-to-the-defaults).

## Prijava

### Moje geslo je pri prijavi ali sudo zavrnjeno

Verjetno ste ga desetkrat napačno vnesli in ste bili zaklenjeni. Zaklep se samodejno odpravi po dveh minutah.

Če imate drug skrbniški račun, pritisnite `Ctrl + Alt + F2`, da se v besedilni konzoli prijavite vanj, in zaženite `sudo faillock --reset --user <your-username>`. Sicer počakajte, da se zaklep odpravi, preden poskusite znova.

### Geslo je sprejeto, a se vrnem na zaslon za prijavo

Pokvarjena datoteka z okoljem seje lahko prepreči zagon namizja, tudi ko je vaše geslo pravilno. To je še posebej vredno preveriti po urejanju `~/.config/uwsm/env.d/`.

Pritisnite `Ctrl + Alt + F2`, prijavite se z običajnim uporabniškim imenom in geslom ter preglejte dnevnik uporabnika za trenutni zagon:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Poiščite napako, ki poimenuje eno od vaših datotek z okoljem, na primer `bad substitution`, tik pred sporočilom, da oznaka izhoda okolja ni bila najdena. To datoteko premaknite iz `env.d`, preden se poskusite znova prijaviti. Če napaka na primer poimenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, upravitelj seje, ki zažene namizje, preskoči datoteko s sintaktično napako, vendar usodna napaka, ki se pokaže šele med izvajanjem datoteke, kot je `bad substitution`, še vedno lahko prepreči zagon namizja. Vrnitev na posnetek sistema teh datotek ne popravi, ker se `/home` ne vrne nazaj.

Ko se lahko prijavite, popravite shranjeno kopijo, preden jo premaknete nazaj. `sh -n` ujame sintaktične napake, ne da bi datoteko zagnal, ne more pa ujeti vsake napake, ki se pojavi, ko se datoteka izvede kot vir. Med preizkušanjem sprememb imejte odprt delujoč terminal.

### Namizje se ne zažene ali pa ima naprava premalo pomnilnika zanj

Tiny je Omarchy, ki mu je odvzeto vse razen upravitelja oken. Dobite Hyprland s svojimi bližnjicami in pravimi okni, majhno vrstico stanja z delovnimi prostori, uro in baterijo ter majhen zaganjalnik na `Super + Space`, ki odpira aplikacije in znova zažene ali izklopi sistem. Zgornja vrstica, plošče, obvestila in animacije ostanejo izklopljene.

Želeli bi ga v dveh primerih: kot pot nazaj, ko se polno namizje ne zažene, ali za uporabo naprave z zelo malo pomnilnika (prenosnik z 2 GB, Raspberry Pi) ali naprave, ki mora ves pomnilnik nameniti enemu opravilu, na primer lokalnemu modelu.

Za vstop za en zagon, ko je namizje pokvarjeno:

1. Med zagonom računalnika prikažite zagonski meni. Pri systemd-boot držite `Space`. Pri Limine pritisnite katero koli tipko, takoj ko se prikaže. (`omarchy boot backend` vam je povedal, katerega imate, ko je vse še delovalo; če ne veste, poskusite oba.)
2. Pri systemd-boot izberite _Tiny Omarchy_. Pri Limine pritisnite `e` pri vnosu Omarchy in na konec ukazne vrstice jedra dodajte `omarchy.tiny`.
3. Prijavite se, odprite terminal in popravite, kar je pokvarjeno. Naslednji zagon je spet polno namizje.

Da ostanete v Tiny, dokler ne rečete drugače:

1. Odprite meni System (`Super + Escape`), držite `Ctrl` in _Reboot_ se spremeni v _Reboot into Tiny_. Ali pa zaženite `omarchy system tiny on`.
2. Za vrnitev zaženite `omarchy system tiny off`, kar znova zažene sistem v polno namizje.

`omarchy system tiny status` vam pove, v katerem ste in kateri bo ob naslednjem zagonu.

Nekaj stvari v Tiny deluje drugače, ker deli, ki jih običajno opravijo, ne tečejo:

- Zaklepanje s `Super + Ctrl + L`, zapiranje pokrova ali preklop v stanje pripravljenosti vas odjavi na zaslon za prijavo. Ko naprava miruje, se nič ne zaklene, a na prenosniku se zaslon izklopi po desetih minutah brez tipkanja ali premikanja kazalca (samo drsenje, klikanje ali dotik ne šteje), vsaka tipka pa ga znova vklopi. Videoposnetki in igre ga ohranjajo vklopljenega.
- Obvestil ni.
- Wi-Fi in Bluetooth se nastavita iz terminala: `nmtui` za Wi-Fi in `omarchy bluetooth start` za vklop Bluetooth, preden uporabite `omarchy bluetooth`.
- Vse, kar bi sicer prikazalo poziv za geslo, namesto tega potrebuje `sudo` v terminalu.
- Teme se spreminjajo z `omarchy theme set`.

## Tipkovnica in zaslon

### Vse moje bližnjice s Super so prenehale delovati

Pri nekaterih prenosnikih ASUS ROG in TUF je `Fn + Super` zlahka spregledana kombinacija, ki preklopi zaklep tipke Windows v vdelani programski opremi (namenjen igranju iger, da igre ne zapustite po nesreči). Nič na zaslonu vam ne pove, da se je to zgodilo. Dokler je zaklep vklopljen, Super ne odda ničesar, zato vsaka bližnjica Omarchy, ki uporablja Super, preprosto preneha delovati in videti je, kot da se je pokvaril Hyprland.

Pritisnite `Fn + Super` enkrat, preden se poglobite v `~/.config/hypr/`, in če to Super ne vrne, pritisnite znova, da zaklepa ne pustite vklopljenega. To ni Fn-lock, ki spremeni le delovanje vrste tipk F.

### Nekatere aplikacije so na mojem zaslonu ogromne

Aplikacije GTK in X11 se sprva izrišejo za zaslon 2x. Če ste na zaslonu 1x, zanj v plošči za zaslon (`Super + Ctrl + D`) izberite 1x in nato znova zaženite vsako aplikacijo, ki je prevelika. Glejte [monitorji](34-monitors.md#when-some-apps-come-out-oversized).

Pri Spotify lahko uporabite `Ctrl + Minus` za pomanjšanje vmesnika (in `Ctrl + Plus`, da ga povečate).

## Strojna oprema

### Ali vsa moja strojna oprema deluje?

V terminalu zaženite `omarchy rollcall`. Preveri stvari, ki na novi ali nenavadni strojni opremi običajno manjkajo, in za vsako pove pass, fail ali skip z razlogom:

| Preverjanje | Uspe, ko |
| --- | --- |
| `wifi` | Adapter Wi-Fi ima gonilnik in ga NetworkManager lahko uporablja |
| `bluetooth` | Krmilnik Bluetooth ima gonilnik in je vklopljen |
| `audio-output` | Zvočniki ali slušalke dosežejo zvočni sistem |
| `audio-input` | Tudi vgrajeni mikrofon doseže zvočni sistem (prenosniki) |
| `panel` | Vgrajeni zaslon je povezan (prenosniki) |
| `backlight` | Svetlost vgrajenega zaslona je mogoče nastaviti (prenosniki) |
| `touchpad` | Vgrajena sledilna ploščica je zaznana (prenosniki) |
| `graphics` | Namizje izrisuje GPU, ne CPU |
| `battery` | Napolnjenost in zdravje baterije je mogoče prebrati |
| `services` | Nobena sistemska storitev ni odpovedala |

Strojna oprema, ki je vaša naprava nima, je preskočena, prav tako radijski vmesnik, ki ste ga sami izklopili. Strojna oprema, ki je prisotna brez delujočega gonilnika, je neuspeh.

Poimenujte preverjanja, da zaženete le nekatera, na primer `omarchy rollcall wifi bluetooth`. Ničesar ne spremeni in ne potrebuje gesla.

Poročilo izpusti vse osebno, kot so imena omrežij, serijske številke in vaše uporabniško ime, zato ga lahko prilepite naravnost v [prijavo težave na GitHubu](https://github.com/omacom/omarchy/issues) ali #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvok ali sledilna ploščica je pravkar prenehala delovati

Preden znova zaženete sistem, poskusite znova zagnati samo povzročitelja težav. _Update > Hardware_ v meniju Omarchy (`Super + Space`) ima Wi-Fi, Bluetooth, Audio in Trackpad, ponovno nalaganje enega od njih pa odpravi večino situacij »pred petimi minutami je delovalo«: slušalke Bluetooth, ki se nočejo znova povezati, sledilna ploščica, ki je odpovedala po stanju pripravljenosti, zvok, ki je izginil, ko ste izklopili monitor.

### Moji zunanji zvočniki ne predvajajo zvoka

Verjetno zato, ker niso nastavljeni kot primarni izhod. Kliknite ikono zvočnika na desni strani zgornje vrstice in odprla bo ploščo za glasnost, kjer lahko izberete izhodno napravo (in mešate glasnost za vsako aplikacijo posebej).

### Zvočniki mojega prenosnika zvenijo narobe

Pri nekaterih prenosnikih Omarchy samodejno uporabi uglasitev zvočnikov, ki popravi frekvenčni odziv vgrajenih zvočnikov. `omarchy audio tuning status` vam pove, ali je na vaši napravi aktivna, `omarchy audio tuning off` pa jo izklopi, če raje poslušate zvočnike v surovi obliki.

### Stanje pripravljenosti ali mirovanje ne deluje zanesljivo

Vsa strojna oprema ne spi dobro. Stanje pripravljenosti lahko skrijete z `omarchy toggle suspend`, mirovanje pa odstranite z `omarchy hibernation remove`. Glejte [napajanje, spanje in mirovanje](37-system-sleep.md).

### Kamera na mojem Macu z Intelom se ne prikaže

Njena vdelana programska oprema se prenese, ko je Mac na spletu. Glejte [kamero FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacije

### Pozivi za avtorizacijo 1Password za agenta SSH ali CLI se ne prikažejo

Možna sta dva razloga:

1. Pospeševanje s strojno opremo je izklopljeno. Da se prikaže podrobni poziv za odobritev, mora biti v 1Password vklopljeno _Settings > Advanced > Use Hardware Acceleration_. Da začne delovati, je potreben ponovni zagon.
2. Od zagona sistema še niste zagnali 1Password. Zaženite ga in pozivi se prikažejo.

![Napredne nastavitve 1Password z označenim Use Hardware Acceleration](images/troubleshooting-1password.webp)
