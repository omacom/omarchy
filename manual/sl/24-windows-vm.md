# Windows VM

Ko obstaja program za Windows, ki ga nujno morate imeti, na primer Microsoft Office, lahko Windows 11 poganjate v virtualnem stroju (VM) kar na namizju Omarchy. Namenjen je običajnim aplikacijam: ni prepuščanja GPU, zato ni primeren za igranje iger ali urejanje videa. Na voljo je samo na napravah x86_64.

## Namestitev

Preden začnete, preverite dve stvari:

- **Virtualizacija.** Vaša naprava potrebuje KVM, virtualizacijo, vgrajeno v Linux, ki jo podpira večina naprav. Včasih je v BIOS-u izklopljena in namestitveni program vam bo povedal, če je tako.
- **Prostor na disku.** Potrebujete toliko, kolikor ga dodelite sistemu Windows, plus približno 10GB za samo sliko.

Nato:

1. V meniju Omarchy (`Super + Space`) izberite _Namesti > Windows_.
2. Odgovorite, koliko RAM-a, koliko jeder CPU in koliko prostora na disku mu boste predali (64GB ali več je razumna spodnja meja).
3. Izberite uporabniško ime in geslo za Windows. Če pustite polji prazni, dobite `docker` / `admin`.
4. Počakajte na prenos. 10-15 minut je običajno, napredek pa lahko spremljate v brskalniku na `http://127.0.0.1:8006`. Brskalnik pred odpiranjem konzole zahteva isto uporabniško ime in geslo.

![Namizje Windows z odprtim Outlookom, ki teče v oknu v sistemu Omarchy](images/windows-vm.webp)

## Uporaba

Ko je nameščen, v meniju Omarchy (`Super + Space`) zaženite _Windows_. To zažene VM, če še ne teče, in vas z njim poveže v celozaslonskem načinu prek RDP, lastnega protokola za oddaljeno namizje sistema Windows. Pri hladnem zagonu mu dajte 15-30 sekund.

Seja prenaša zvok, vaš mikrofon in skupno odložišče, zato kopiranje besedila med Linuxom in Windows preprosto deluje. Ločljivost sledi vašemu oknu, Omarchy pa posreduje tudi merilo prikaza vašega zaslona, zato na zaslonu HiDPI ni vse zamegljena packarija.

Ko zaprete okno, se VM samodejno zaustavi. Če želite, da raje ostane vklopljen, recimo da v njem nekaj pridno dela, ga namesto tega zaženite z `omarchy windows vm launch --keep-alive`.

Ostali ukazi za upravljanje so pri istem ukazu:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Deljenje datotek

Imenik `~/Windows` v vašem domačem imeniku se samodejno deli z VM. Datoteke dajte tja, če želite, da so dostopne sistemu Windows. Lastni virtualni disk VM je v `~/.windows`.

Windows ne more doseči ničesar drugega v vašem datotečnem sistemu, zato ste varni pred vsem grdim na strani Windows. Tudi iz vašega omrežja nič ne more doseči Windows: njegova vrata se odzivajo samo na localhost, spletna konzola na vratih 8006 pa zahteva uporabniško ime in geslo za Windows, zato VM ne more upravljati drug lokalni račun.

Obe mapi sta lahko simbolni povezavi do imenikov v vaši lasti, kar prav pride, ko želite virtualni disk imeti na večjem pogonu. Namestitveni program meri prosti prostor v datotečnem sistemu, v katerem je dejansko `~/.windows`. Mapi imejte kot ločena imenika in ne postavljajte enega v drugega: odstranitev izprazni imenik diska in ohrani deljenega, Omarchy pa zavrne odstranitev česarkoli, če ju ne more ločiti.

## Licenciranje

Nameščena različica je Windows 11 Pro, neaktivirana. Za funkcije, zaklenjene za licenco, boste potrebovali svoj licenčni ključ.

Če je bil ta računalnik dobavljen z Windows, je ključ OEM tudi po namestitvi Omarchy še vedno v vdelani programski opremi. Izpišete ga z `omarchy windows key`. Ta ključ je vezan na to napravo. Aktiviral bo Windows, znova nameščen na tej strojni opremi, običajno pa ne bo aktiviral VM.

## Spreminjanje ali odstranitev

Če želite pozneje spremeniti dodelitev virov, v terminalu zaženite `omarchy windows vm install`, kar znova zapiše konfiguracijo VM na podlagi vaših odgovorov.

Datoteka Docker Compose za VM je na `/var/lib/omarchy/windows/docker-compose.yml` in je v lasti uporabnika root, zato je proces, ki teče kot vi, ne more prepisati. Če jo morate urediti ročno (na primer za priklop naprave USB), jo uredite s `sudo` in si vse možnosti oglejte pri [projektu Dockur Windows](https://github.com/dockur/windows).

Če se želite znebiti vsega skupaj, v meniju Omarchy uporabite _Odstrani > Windows_. To izbriše disk VM v `~/.windows` in vse, kar je nameščeno znotraj Windows, zato prej iz VM kopirajte vse, kar potrebujete. Vaša deljena mapa `~/Windows` ostane nedotaknjena.
