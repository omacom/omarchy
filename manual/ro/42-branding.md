# Branding

Economizorul de ecran și ecranul Despre afișează amândouă logo-ul Omarchy, desenat din caractere de text. Îl poți înlocui cu logo-ul companiei tale, cu propria ta creație sau cu câteva cuvinte. Amândouă se schimbă din _Aspect > Branding_ în meniul Omarchy (`Super + Space`).

### Economizor de ecran

Schimbă logo-ul economizorului de ecran din _Aspect > Branding > Economizor de ecran_. Este un logo ASCII, așa că poți edita textul direct, dar îi poți da și o imagine png sau svg, iar Omarchy o convertește în ASCII. Arată destul de tare.

![Economizorul de ecran animând logo-ul Omarchy din caractere de text](images/branding-screensaver.webp)

În meniul acela sunt trei intrări:

- **Editează textul** deschide `~/.config/omarchy/branding/screensaver.txt` în editorul tău. Tastează sau lipește ce vrei: artă ASCII, numele tău, un cuvânt nepoliticos. Salvează și închide, iar economizorul de ecran pornește imediat ca să-l poți vedea.
- **Setează din imagine** deschide un selector de fișiere pentru un png sau svg, îl convertește în ASCII și îți arată rezultatul. Logo-urile cu o siluetă clară merg mult mai bine decât fotografiile.
- **Restabilește valoarea implicită** pune logo-ul Omarchy la loc.

### Ecranul Despre

Aceleași trei opțiuni se află sub _Aspect > Branding > Despre_ pentru ecranul _Despre_ pe care îl deschizi din meniul Omarchy și funcționează identic. Fișierul este `~/.config/omarchy/branding/about.txt`, iar fereastra Despre apare după fiecare modificare. Arta pentru Despre este convertită la o dimensiune mai mică decât cea a economizorului de ecran, fiindcă trebuie să încapă într-o fereastră, nu să-ți umple ecranul.

Cât timp fereastra este deschisă, o bandă de lumină albă puternică trece peste artă la fiecare câteva secunde. Și arta ta primește același tratament, atâta timp cât fiecare caracter din ea are lățimea de o coloană, cum este orice produce _Setează din imagine_. Arta construită din emoji sau caractere cu lățime dublă rămâne nemișcată, la fel și ecranul dacă îți păstrezi o configurație fastfetch proprie. Asta e intenționat, nu e un bug.

![Ecranul Despre cu logo-ul Omarchy lângă detalii hardware și software](images/branding-about.webp)

### Cum să convertești singur imaginile

Ambele opțiuni _Setează din imagine_ nu fac decât să apeleze `omarchy transcode ascii`, pe care îl poți rula direct dacă vrei control asupra conversiei:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Preia `--width` și `--height` în coloane și rânduri de terminal, un `--mode` fie `braille` (implicit și mult mai fin), fie `block`, un `--threshold` procentual pentru a decide care pixeli contează ca parte din logo și `--invert` pentru când logo-ul tău este deschis pe un fundal întunecat. Dacă o conversie iese ca o pată, de obicei pragul este ceea ce trebuie reglat.

### Cuvinte în loc de logo

`omarchy ascii` desenează text în Delta Corps Priest 1, fontul FIGlet în care este desenat însuși cuvântul-marcă Omarchy, așa că un economizor de ecran poate spune ceva în loc să arate o imagine:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Preia textul ca argumente sau îl citește dintr-un pipe când nu i se dă niciunul. Fontul are doar litere și spații, fără cifre sau punctuație, așa că orice altceva este omis, iar comanda îți spune ce caractere a eliminat.
