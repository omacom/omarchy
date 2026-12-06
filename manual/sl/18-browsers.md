# Brskalniki

Omarchy ima za privzeti brskalnik prednameščen [Google Chrome](https://www.google.com/chrome/). Odprete ga s `Super + Shift + Return` (ali `Super + Shift + B`), s `Super + Shift + Alt + B` pa odprete zasebno okno. Njegova tema se ujema s preostalim delom vašega sistema in v njem se izvajajo vse [spletne aplikacije](19-web-apps.md).

![Google Chrome v temi Omarchy, ki prikazuje omarchy.org](images/browsers-chrome.webp)

Chrome se odpre naravnost v oknu brskalnika: ni pozdravnega zaslona ali poziva k prijavi, statistika uporabe in poročila o zrušitvah se ne pošiljajo Googlu, pozivi glede zasebnosti oglasov pa so izklopljeni. Še vedno se lahko kadar koli prijavite v svoj Google račun z gumbom za profil, če želite sinhronizacijo.

Če vam Chrome ne ustreza, niste obsojeni nanj. V meniju Omarchy pod _Namesti > Brskalnik_ boste našli [Chromium](https://www.chromium.org/) (preprosto odprtokodno različico, iz katere je narejen Chrome), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) in [Ladybird](https://ladybird.org/) (Edge samo na računalnikih x86). Izberite enega in Omarchy ga bo namestil, ga nastavil s smiselnimi privzetimi nastavitvami in nanj uporabil vašo trenutno temo.

## Nastavitev privzetega brskalnika

Namestitev brskalnika ga ne naredi za privzetega. Če ga želite zamenjati, pojdite na _Nastavitev > Privzete nastavitve > Brskalnik_ in izberite enega. Trenutni privzeti brskalnik je označen s kljukico, ob izbiri brskalnika, ki ga še nimate, pa se ta najprej namesti.

Iz terminala to storite tako:

```bash
omarchy default browser firefox
```

Zaženite ga brez argumenta in povedal vam bo, kateri brskalnik je trenutno privzeti. S tem nastavite privzeti brskalnik za celoten sistem, zato mu ne sledijo le bližnjice Omarchy. Vse, kar odpre povezavo, od aplikacije za klepet do ukaza v terminalu, bo šlo v brskalnik, ki ste ga izbrali.

## Copy URL in Download Video

Brskalniki iz družine Chromium (sam Chromium, Chrome, Edge, Brave in Brave Origin) imajo tri razširitve Omarchy: dve, ki segata iz brskalnika v preostali del vašega sistema, in eno, ki uredi WhatsApp.

**Copy URL** z `Alt + Shift + L` postavi naslov trenutnega zavihka v vaše odložišče. To je hitreje kot klikanje v naslovno vrstico in kopiranje, in ker gre skozi sistemsko odložišče namesto brskalnikovega, prejmete obvestilo Omarchy, ki to potrdi, URL pa je takoj na voljo v [zgodovini odložišča](11-unified-clipboard-history.md) in vsaki drugi aplikaciji. Če raje klikate, je na voljo tudi gumb v orodni vrstici.

**Download Video** z `Alt + Shift + D` zgrabi videoposnetek, ki se predvaja na strani, ki jo gledate. URL preda orodju [yt-dlp](https://github.com/yt-dlp/yt-dlp), zato deluje na precej več straneh kot samo na YouTube, prenos pa konča v `~/Videos`. Napredek se prikaže v istem zaslonskem prikazu, ki ga uporabljata glasnost in svetlost, in se posodablja na mestu, namesto da bi kopičil obvestila. Nastavite `OMARCHY_YTDLP_DIR`, če želite, da datoteke končajo drugje. Kje nastaviti okoljske spremenljivke, si oglejte v [pogostih vprašanjih](51-faq.md).

Obe razširitvi komunicirata z Omarchy prek majhnega pomožnega programa, ki se namesti skupaj z brskalnikom. To je tisti del, ki omogoča, da videoposnetek s spletne strani konča v vašem domačem imeniku in URL v zgodovini vašega odložišča, česar običajna razširitev sama ne zmore.

**WhatsApp Slim** poskrbi, da WhatsApp Web sledi temi vašega sistema, in strne njegov seznam klepetov, ko je okno ozko.

Te razširitve so samo za družino Chromium. Firefox in Zen jih ne dobita.

## Firefox in Zen

Firefox in Zen sta iz druge družine, zato sta deležna drugačne obravnave: Omarchy ju nastavi s smiselnimi privzetimi nastavitvami in ju preklopi v izvorni način Wayland (Wayland je prikazni sistem, na katerem deluje Omarchy), kar želite za delno skaliranje in gladko drsenje s sledilno ploščico.

Ne dobita zgornjih razširitev Chromium in Omarchy jima ne nastavi teme, zato sta ta dela izkušnje prepuščena vam.

## Ladybird

Ladybird je brskalnik, napisan od nič, z lastnim pogonom namesto Chromovega ali Firefoxovega. Še vedno je v različici alfa, zato pričakujte strani, ki še ne delujejo, Omarchy pa ga namesti takšnega, kot je: brez razširitev, brez teme, brez pravilnikov. Nima niti zasebnega okna, zato ga `Super + Shift + Alt + B` odpre z začasnim profilom, ki se izbriše, ko ga zaprete. [Spletne aplikacije](19-web-apps.md) se še naprej izvajajo v Chrome ali Chromium.

## Odstranitev brskalnika

Vsakega od teh brskalnikov, vključno s Chrome, lahko znova odstranite pod _Odstrani > Brskalnik_. Povezave bodo nato šle v Chrome ali Chromium, če je drugi še vedno nameščen.
