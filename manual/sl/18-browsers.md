# Brskalniki

Omarchy je privzeto opremljen z brskalnikom [Google Chrome](https://www.google.com/chrome/). Odprete ga z `Super + Shift + Return` (ali `Super + Shift + B`), z `Super + Shift + Alt + B` pa odprete zasebno okno. Prilagojen je temi preostalega sistema in v njem teče vsaka [spletna aplikacija](19-web-apps.md).

![Google Chrome v temi Omarchy s prikazano stranjo omarchy.org](images/browsers-chrome.webp)

Chrome se odpre naravnost v okno brskalnika: ni pozdravnega zaslona ali poziva za prijavo, statistika uporabe in poročila o zrušitvah se ne pošiljajo Googlu, pozivi glede zasebnosti oglasov pa so izklopljeni. Še vedno se lahko prijavite v svoj Google račun z gumbom za profil, kadarkoli želite sinhronizacijo.

Če Chrome ni po vašem okusu, niste obtičali z njim. Pod _Install > Browser_ v meniju Omarchy boste našli [Chromium](https://www.chromium.org/) (navadno odprtokodno različico, iz katere je narejen Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) in [Ladybird](https://ladybird.org/) (Edge samo na računalnikih x86). Izberite enega in Omarchy ga bo namestil, nastavil s smiselnimi privzetimi nastavitvami in nanj uporabil vašo trenutno temo.

## Kako enega nastaviti za privzetega

Namestitev brskalnika ga ne poviša v privzetega. Za zamenjavo pojdite v _Setup > Defaults > Browser_ in izberite enega. Trenutni privzeti je označen s kljukico, izbira brskalnika, ki ga še nimate, pa ga najprej namesti.

Iz terminala gre takole:

```bash
omarchy default browser firefox
```

Zaženite ga brez argumenta in povedal vam bo trenutnega privzetega. To nastavi privzetega za celoten sistem, zato se temu ne prilagodijo samo bližnjične tipke v Omarchyju. Vse, kar odpre povezavo, od aplikacije za klepet do terminalskega ukaza, gre v brskalnik, ki ste ga izbrali.

## Kopiranje URL-ja in prenos videa

Brskalniki iz družine Chromium (sam Chromium, Chrome, Edge, Brave in Brave Origin) so opremljeni s tremi razširitvami Omarchy: dvema, ki segata iz brskalnika v preostali del vašega sistema, in eno, ki uredi WhatsApp.

**Copy URL** z `Alt + Shift + L` postavi naslov trenutnega zavihka v vaše odložišče. To je hitreje kot klikanje v naslovno vrstico in kopiranje, in ker gre prek sistemskega odložišča namesto brskalnikovega, prejmete obvestilo Omarchy, ki to potrdi, URL pa je takoj na voljo v [zgodovini odložišča](11-unified-clipboard-history.md) in vsaki drugi aplikaciji. Če raje klikate, je na voljo tudi gumb v orodni vrstici.

**Download Video** z `Alt + Shift + D` zgrabi video, ki se predvaja na strani, ki jo gledate. URL preda orodju [yt-dlp](https://github.com/yt-dlp/yt-dlp), zato deluje na veliko več kot le YouTubu, prenos pa pristane v `~/Videos`. Obvestilo spremlja prenos z njegovim imenom in velikostjo ter predvaja video, ko na koncu kliknete nanj. Če prenos spodleti, pove, zakaj, in ponudi, da poskusite znova. Nastavite `OMARCHY_YTDLP_DIR`, če želite, da gredo datoteke raje kam drugam. Oglejte si [FAQ](51-faq.md), kje nastaviti spremenljivke okolja.

Obe razširitvi komunicirata z Omarchyjem prek majhnega pomočnika, ki se namesti skupaj z brskalnikom. To je tisti del, ki omogoči, da video s spletne strani konča v vaši domači mapi in URL v zgodovini odložišča, česar običajna razširitev sama ne more narediti.

**WhatsApp Slim** poskrbi, da WhatsApp Web sledi vaši sistemski temi in strne seznam klepetov, ko je okno ozko.

Te so samo za družino Chromium. Firefox in Zen jih ne dobita.

## Firefox in Zen

Firefox in Zen sta iz druge družine, zato sta deležna drugačne obravnave: Omarchy ju nastavi s smiselnimi privzetimi nastavitvami in ju preklopi v izvorni način Wayland (Wayland je prikazni sistem, na katerem teče Omarchy), ki ga želite za delno skaliranje in gladko drsenje s sledilno ploščico.

Ne dobita zgornjih razširitev za Chromium in Omarchy jima ne uporabi teme, zato sta tista dela izkušnje prepuščena vaši nastavitvi.

## Ladybird

Ladybird je brskalnik, napisan od nič, z lastnim pogonom namesto Chromiumovega ali Firefoxovega. Še vedno je v različici alfa, zato pričakujte strani, ki še ne delujejo, Omarchy pa ga namesti takšnega, kot je: brez razširitev, brez teme, brez pravilnikov. Nima niti zasebnega okna, zato ga `Super + Shift + Alt + B` odpre z začasnim profilom, ki se izbriše, ko ga zaprete. [Spletne aplikacije](19-web-apps.md) še naprej tečejo v Chromu ali Chromiumu.

## Ponovna odstranitev

Vsakega od teh brskalnikov, vključno s Chromom, lahko znova odstranite pod _Remove > Browser_. Povezave nato gredo v Chrome ali Chromium, če je drugi še vedno nameščen.
