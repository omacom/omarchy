# Brendiranje

Čuvar zaslona i zaslon O programu prikazuju logotip Omarchyja, nacrtan tekstualnim znakovima. Možete ga zamijeniti logotipom svoje tvrtke, vlastitom grafikom ili s nekoliko riječi. Oba se mijenjaju pod _Izgled > Brendiranje_ u izborniku Omarchy (`Super + Space`).

### Čuvar zaslona

Promijenite logotip čuvara zaslona pod _Izgled > Brendiranje > Čuvar zaslona_. To je ASCII logotip, pa tekst možete uređivati izravno, ali možete mu dati i sliku png ili svg, a Omarchy je pretvara u ASCII. Izgleda prilično zgodno.

![Čuvar zaslona koji animira logotip Omarchyja u tekstualnim znakovima](images/branding-screensaver.webp)

U tom izborniku postoje tri stavke:

- **Uredi tekst** otvara `~/.config/omarchy/branding/screensaver.txt` u vašem uređivaču. Upišite ili zalijepite što god želite: ASCII crtež, svoje ime, nepristojnu riječ. Spremite i izađite, a čuvar zaslona odmah se pokreće da ga možete vidjeti.
- **Postavi iz slike** otvara birač datoteka za png ili svg, pretvara je u ASCII i prikazuje vam rezultat. Logotipi s jasnom siluetom funkcioniraju daleko bolje od fotografija.
- **Vrati zadano** vraća logotip Omarchyja.

### Zaslon O programu

Iste tri opcije nalaze se pod _Izgled > Brendiranje > O programu_ za zaslon _O programu_ koji dobivate iz izbornika Omarchy i funkcioniraju identično. Datoteka je `~/.config/omarchy/branding/about.txt`, a prozor O programu pojavljuje se nakon svake promjene. Grafika za O programu pretvara se u manju veličinu od one za čuvar zaslona jer mora stati u prozor, a ne ispuniti cijeli zaslon.

Dok je prozor otvoren, traka jarkog bijelog svjetla prelazi preko grafike svakih nekoliko sekundi. Dobiva je i vaša vlastita grafika, pod uvjetom da je svaki znak u njoj širok jedan stupac, što je sve što proizvede _Postavi iz slike_. Grafika izrađena od emotikona ili znakova dvostruke širine ostaje nepomična, a ostaje nepomičan i zaslon ako zadržite vlastitu konfiguraciju fastfetch. To je namjerno, nije greška.

![Zaslon O programu s logotipom Omarchyja pokraj pojedinosti o hardveru i softveru](images/branding-about.webp)

### Samostalno pretvaranje slika

Obje opcije _Postavi iz slike_ samo pozivaju `omarchy transcode ascii`, što možete i izravno pokrenuti ako želite kontrolu nad pretvorbom:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Prihvaća `--width` i `--height` u stupcima i retcima terminala, `--mode` kao `braille` (zadano i mnogo finije) ili `block`, `--threshold` kao postotak za odlučivanje koji se pikseli smatraju dijelom logotipa i `--invert` za slučaj kada je vaš logotip svijetao na tamnoj pozadini. Ako pretvorba ispadne kao mrlja, prag je obično kotačić koji treba okrenuti.

### Riječi umjesto logotipa

`omarchy ascii` iscrtava tekst u Delta Corps Priest 1, FIGlet fontu u kojem je iscrtan i sam natpis Omarchy, pa čuvar zaslona može nešto reći umjesto da prikazuje sliku:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Tekst prima kao argumente ili ga čita iz cjevovoda kada mu se ne zada nijedan. Font ima samo slova i razmake, bez znamenki ili interpunkcijskih znakova, pa se sve ostalo izostavlja, a naredba vam kaže koje je znakove odbacila.
