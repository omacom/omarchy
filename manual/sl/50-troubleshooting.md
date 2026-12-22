# Odpravljanje težav

To poglavje je za primere, ko je nekaj pokvarjeno. Spodaj poiščite svoj simptom. Za vprašanja vrste »kako naredim ...« glejte [pogosta vprašanja](51-faq.md).

Če vaše težave tukaj ni, v terminalu zaženite `omarchy debug`. Izberite _Naloži dnevnik_ in povezavo delite v #omarchy-help na [Discord](https://omarchy.org/discord). Če niste povezani, izberite _Shrani v trenutni imenik_ in dnevnik delite, ko boste znova povezani.

## Namestitev in zagon

### USB-ključek se ne zažene

Pred zagonom ključka v nastavitvah UEFI (zaslon za nastavitev vdelane programske opreme, imenovan tudi BIOS) izklopite **Secure Boot**, vendar pustite **TPM 2.0** vklopljen. Namestitveni program se ne more zagnati, če je Secure Boot vklopljen. Ko je Omarchy nameščen, [Secure Boot znova nastavite](49-security.md#secure-boot). Glejte [Namestitev sistema Omarchy](02-getting-started.md).

### Ob zagonu ne morem vtipkati gesla za disk

Verjetno uporabljate tipkovnico Bluetooth. Gesla za disk ob zagonu ni mogoče vnesti z nje, tako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na PC. Uporabite tipkovnico s kablom ali s sprejemnikom 2.4GHz. Glejte [Namestitev sistema Omarchy](02-getting-started.md).

### Windows je izginil iz zagonskega menija

Zaženite `omarchy boot backend`, da vidite, kateri zagonski nalagalnik imate. Pri `systemd-boot` med zagonom računalnika držite `Space`, da prikažete meni, in če Windows ni na seznamu, namesto tega izberite Windows Boot Manager v zagonskem meniju samega računalnika. Pri `limine` zaženite `limine-scan`, da dodate Windows. Glejte [dvojni zagon](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows zahteva ključ za obnovitev BitLocker

To se zgodi, ko se Windows z BitLocker zažene iz zagonskega menija Omarchy. Namesto tega ga zaženite iz zagonskega menija samega računalnika. Glejte [dvojni zagon](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavitev Secure Boot ne uspe ali sporoči napako

Glejte [tabelo za odpravljanje težav s Secure Boot](49-security.md#troubleshooting).

## Posodobitve

### Posodobitev je pokvarila moj sistem

Vrnite se na posnetek, ustvarjen tik pred posodobitvijo: glejte [posnetki sistema](48-system-snapshots.md). Če to ne odpravi težave, zaženite `omarchy debug`, izberite _Naloži dnevnik_ in povezavo delite v #omarchy-help na [Discord](https://omarchy.org/discord). V skrajnem primeru `omarchy reinstall` vrne vsak privzeti paket in konfiguracijo ter prepiše vaše spremembe konfiguracije. Glejte [ponastavitev na privzete vrednosti](44-dotfiles.md#resetting-to-the-defaults).

## Prijava

### Moje geslo je ob prijavi ali sudo zavrnjeno

Verjetno ste ga desetkrat napačno vtipkali in bili zaklenjeni. Zaklep se po dveh minutah sam od sebe počisti.

Če imate drug skrbniški račun, pritisnite `Ctrl + Alt + F2`, da se vanj prijavite v besedilni konzoli, in zaženite `sudo faillock --reset --user <your-username>`. V nasprotnem primeru počakajte, da se zaklep počisti, preden poskusite znova.

### Moje geslo je sprejeto, vendar se vrnem na prijavni zaslon

Pokvarjena datoteka z okoljem seje lahko prepreči zagon namizja, tudi če je vaše geslo pravilno. To je še posebej vredno preveriti po urejanju `~/.config/uwsm/env.d/`.

Pritisnite `Ctrl + Alt + F2`, prijavite se z običajnim uporabniškim imenom in geslom ter preglejte uporabniški dnevnik trenutnega zagona:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Poiščite napako, ki poimenuje eno od vaših datotek z okoljem, in to datoteko premaknite iz `env.d`, preden se poskusite znova prijaviti. Na primer, če napaka poimenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Usodna napaka med izvajanjem preglasitve lahko prepreči zagon namizja. Vrnitev na posnetek sistema pusti te datoteke v `/home` takšne, kot so.

Ko se lahko prijavite, popravite shranjeno kopijo, preden jo premaknete nazaj. `bash -n` ujame napake v skladnji, ne da bi datoteko zagnal. Med preizkušanjem sprememb imejte odprt delujoč terminal.

### Namizje se ne zažene ali pa ima naprava premalo pomnilnika zanj

Tiny je Omarchy, pri katerem je odstranjeno vse razen upravljalnika oken. Dobite Hyprland z bližnjicami in pravimi okni, majhno vrstico stanja z delovnimi prostori, uro in baterijo ter majhen zaganjalnik na `Super + Space`, ki odpira aplikacije in znova zažene ali zaustavi sistem. Zgornja vrstica, plošče, obvestila in animacije ostanejo izklopljeni.

Želeli ga boste v dveh primerih: kot pot nazaj, ko se polno namizje ne zažene, ali za uporabo naprave z zelo malo pomnilnika (prenosnik z 2 GB, Raspberry Pi) ali naprave, ki mora ves pomnilnik nameniti enemu opravilu, na primer lokalnemu modelu.

Kako vstopiti za en zagon, ko je namizje pokvarjeno:

1. Med zagonom računalnika prikažite zagonski meni. Pri systemd-boot držite `Space`. Pri Limine pritisnite katero koli tipko, takoj ko se pojavi. (`omarchy boot backend` vam je povedal, katerega imate, ko so stvari še delovale; če ne veste, poskusite oba.)
2. Pri systemd-boot izberite _Tiny Omarchy_. Pri Limine pritisnite `e` na vnosu Omarchy in na konec ukazne vrstice jedra dodajte `omarchy.tiny`.
3. Prijavite se, odprite terminal in popravite, kar je pokvarjeno. Naslednji zagon bo znova polno namizje.

Kako ostati v Tiny, dokler ne rečete drugače:

1. Odprite meni Sistem (`Super + Escape`), držite `Ctrl` in _Vnovični zagon_ se spremeni v _Vnovični zagon v Tiny_. Ali pa zaženite `omarchy system tiny on`.
2. Za vrnitev zaženite `omarchy system tiny off`, kar znova zažene sistem v polno namizje.

`omarchy system tiny status` vam pove, v katerem ste in kateri bo ob naslednjem zagonu.

Nekaj stvari v Tiny deluje drugače, ker deli, ki jih običajno opravljajo, ne tečejo:

- Zaklepanje s `Super + Ctrl + L`, zapiranje pokrova ali preklop v stanje pripravljenosti vas odjavi na prijavni zaslon. Nič se ne zaklene, ko naprava miruje, vendar se na prenosniku zaslon izklopi po desetih minutah brez tipkanja ali premikanja kazalca (samo drsenje, klikanje ali dotikanje ne šteje), katera koli tipka pa ga znova vklopi. Videoposnetki in igre ga ohranjajo vklopljenega.
- Obvestil ni.
- Wi-Fi in Bluetooth se nastavita iz terminala: `nmtui` za Wi-Fi in `omarchy bluetooth start` za vklop Bluetooth, preden uporabite `omarchy bluetooth`.
- Vse, kar bi sicer prikazalo poziv za geslo, namesto tega potrebuje `sudo` v terminalu.
- Teme se spreminjajo z `omarchy theme set`.

## Tipkovnica in zaslon

### Vse moje bližnjice s Super so prenehale delovati

Na nekaterih prenosnikih ASUS ROG in TUF je `Fn + Super` kombinacija, ki jo je lahko spregledati in ki preklopi zaklep tipke Windows v vdelani programski opremi (namenjen igranju iger, da igre ne zapustite po nesreči). Nič na zaslonu vam ne pove, da se je to zgodilo. Dokler je zaklep vklopljen, Super ne oddaja ničesar, zato vsaka bližnjica Omarchy, ki uporablja Super, preprosto preneha delovati in videti je, kot da se je pokvaril Hyprland.

Enkrat pritisnite `Fn + Super`, preden začnete brskati po `~/.config/hypr/`, in če to ne vrne Super, ga pritisnite znova, da zaklepa ne pustite vklopljenega. To ni zaklep Fn, ki spremeni le delovanje vrste tipk F.

### Nekatere aplikacije so na mojem zaslonu ogromne

Aplikacije GTK in X11 se sprva izrišejo za zaslon 2x. Če ste na zaslonu 1x, zanj v plošči za zaslon (`Super + Ctrl + D`) izberite 1x in nato znova zaženite vsako aplikacijo, ki je prevelika. Glejte [monitorji](34-monitors.md#when-some-apps-come-out-oversized).

Pri Spotify lahko uporabite `Ctrl + Minus` za pomanjšanje uporabniškega vmesnika (in `Ctrl + Plus` za povečanje).

## Strojna oprema

### Ali vsa moja strojna oprema deluje?

V terminalu zaženite `omarchy rollcall`. Preveri stvari, ki na novi ali nenavadni strojni opremi pogosto manjkajo, in za vsako pove uspešno, neuspešno ali preskočeno, z razlogom:

| Preverjanje | Uspešno, ko |
| --- | --- |
| `wifi` | Vmesnik Wi-Fi ima gonilnik in NetworkManager ga lahko uporablja |
| `bluetooth` | Krmilnik Bluetooth ima gonilnik in je vklopljen |
| `audio-output` | Zvočniki ali slušalke dosežejo zvočni sistem |
| `audio-input` | Tudi vgrajeni mikrofon (prenosniki) |
| `panel` | Vgrajeni zaslon je povezan (prenosniki) |
| `backlight` | Svetlost vgrajenega zaslona je mogoče nastaviti (prenosniki) |
| `touchpad` | Vgrajena sledilna ploščica je zaznana (prenosniki) |
| `graphics` | Namizje izrisuje GPU, ne CPU |
| `battery` | Napolnjenost in stanje baterije je mogoče prebrati |
| `services` | Nobena sistemska storitev ni odpovedala |

Strojna oprema, ki je vaša naprava nima, je preskočena, prav tako radijski vmesnik, ki ste ga sami izklopili. Strojna oprema, ki je prisotna, vendar nima delujočega gonilnika, je neuspešna.

Poimenujte preverjanja, da zaženete le nekatera, na primer `omarchy rollcall wifi bluetooth`. Ničesar ne spremeni in ne potrebuje gesla.

Poročilo izpusti vse osebno, kot so imena omrežij, serijske številke in vaše uporabniško ime, zato ga lahko prilepite neposredno v [zadevo na GitHubu](https://github.com/omacom/omarchy/issues) ali v #omarchy-help na Discord.

### Wi-Fi, Bluetooth, zvok ali sledilna ploščica so pravkar prenehali delovati

Preden znova zaženete sistem, poskusite znova zagnati le težavni del. _Posodobitev > Strojna oprema_ v meniju Omarchy (`Super + Space`) ima Wi-Fi, Bluetooth, Zvok in Sledilna ploščica in ponovno nalaganje enega od teh odpravi večino situacij »pred petimi minutami je delovalo«: slušalke Bluetooth, ki se nočejo znova povezati, sledilna ploščica, ki je po preklopu v stanje pripravljenosti obnemogla, zvok, ki je izginil, ko ste izklopili monitor.

### Moji zunanji zvočniki ne predvajajo zvoka

Verjetno zato, ker niso nastavljeni kot primarni izhod. Kliknite ikono zvočnika na desni strani zgornje vrstice in odprla se bo plošča za glasnost, kjer lahko izberete izhodno napravo (in mešate tudi glasnost za posamezne aplikacije).

### Zvočniki mojega prenosnika zvenijo narobe

Na nekaterih prenosnikih Omarchy samodejno uporabi uglasitev zvočnikov, ki popravi frekvenčni odziv vgrajenih zvočnikov. `omarchy audio tuning status` vam pove, ali je kakšna aktivna na vaši napravi, `omarchy audio tuning off` pa jo izklopi, če raje slišite zvočnike brez obdelave.

### Stanje pripravljenosti ali mirovanje ne deluje zanesljivo

Vsa strojna oprema ne spi dobro. Stanje pripravljenosti lahko skrijete z `omarchy toggle suspend`, mirovanje pa odstranite z `omarchy hibernation remove`. Glejte [napajanje, spanje in mirovanje](37-system-sleep.md).

### Kamera na mojem Intel Mac se ne prikaže

Njena vdelana programska oprema se prenese, ko je Mac povezan v splet. Glejte [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacije

### Pozivi za avtorizacijo 1Password za agenta SSH ali CLI se ne prikažejo

Možna sta dva razloga:

1. Strojno pospeševanje je izklopljeno. Da se prikaže bogati poziv za odobritev, mora biti v 1Password vklopljeno _Nastavitve > Napredno > Uporabi strojno pospeševanje_. To začne delovati šele po vnovičnem zagonu.
2. Od zagona še niste zagnali 1Password. Zaženite ga in pozivi se prikažejo.

![Napredne nastavitve 1Password z označenim Uporabi strojno pospeševanje](images/troubleshooting-1password.webp)
