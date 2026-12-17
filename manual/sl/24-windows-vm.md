# Windows VM

Ko obstaja program za Windows, ki ga nujno morate imeti, na primer Microsoft Office, lahko Windows 11 poganjate v virtualnem stroju (VM) kar na svojem namizju Omarchy. Namenjen je običajnim aplikacijam: ni posredovanja GPU, zato ni primeren za igranje iger ali urejanje videa. Na voljo je na računalnikih x86_64 in aarch64 (namestitev sistema Windows 11 on Arm na aarch64, vključno z računalniki Apple Silicon Mac z nameščenim Omarchy).

## Namestitev

Preden začnete, preverite dve stvari:

- **Virtualizacija.** Vaš računalnik potrebuje KVM, virtualizacijo, vgrajeno v Linux, ki jo podpira večina računalnikov. Na x86_64 je včasih izklopljena v BIOS-u; na aarch64 se mora Linux zagnati z dostopom do načina hipervizorja (EL2). Namestitveni program vam bo povedal, če KVM ni na voljo.
- **Prostor na disku.** Potrebujete toliko, kolikor ga dodelite sistemu Windows, plus približno 10GB za samo sliko.

Nato:

1. V meniju Omarchy (`Super + Space`) izberite _Namesti > Windows_.
2. Navedite, koliko RAM-a, koliko procesorskih jeder in koliko prostora na disku mu želite predati (64GB ali več je smiselna spodnja meja).
3. Izberite uporabniško ime in geslo za Windows. Če ju pustite prazna, dobite `docker` / `admin`.
4. Počakajte na prenos. 10-15 minut je običajno, napredek pa lahko spremljate v brskalniku na `http://127.0.0.1:8006`. Brskalnik bo pred odpiranjem konzole zahteval isto uporabniško ime in geslo.

![Namizje Windows z odprtim Outlookom, ki teče v oknu na Omarchy](images/windows-vm.webp)

## Uporaba

Ko je nameščen, v meniju Omarchy (`Super + Space`) zaženite _Windows_. To zažene VM, če še ne teče, in vas z njim poveže v celozaslonskem načinu prek RDP, lastnega protokola sistema Windows za oddaljeno namizje. Ob hladnem zagonu mu dajte 15-30 sekund.

Seja prenaša zvok, vaš mikrofon in skupno odložišče, zato kopiranje besedila med Linuxom in Windows preprosto deluje. Ločljivost sledi vašemu oknu, Omarchy pa posreduje skaliranje vašega zaslona, zato na zaslonu HiDPI ni zamegljena zmešnjava.

Ko zaprete okno, se VM samodejno zaustavi. Če želite, da raje ostane zagnan, recimo da v njem nekaj pridno dela, ga namesto tega zaženite z `omarchy windows vm launch --keep-alive`.

Preostali ukazi za upravljanje so pri istem ukazu:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Skupna raba datotek

Imenik `~/Windows` v vašem domačem imeniku je samodejno v skupni rabi z VM. Datoteke dajte tja, če želite, da so dostopne sistemu Windows. Lastni virtualni disk VM živi v `~/.windows`.

Windows ne more doseči ničesar drugega v vašem datotečnem sistemu, zato ste varni pred vsem zlonamernim na strani Windows. Tudi nič v vašem omrežju ne more doseči sistema Windows: njegova vrata odgovarjajo samo na localhost, spletna konzola na vratih 8006 pa zahteva uporabniško ime in geslo za Windows, zato drug lokalni račun ne more upravljati VM.

Obe mapi sta lahko simbolni povezavi do imenikov v vaši lasti, kar prav pride, ko želite virtualni disk na večjem pogonu. Namestitveni program meri prosti prostor na datotečnem sistemu, ki dejansko vsebuje `~/.windows`. Obdržite ju kot ločena imenika in enega ne postavljajte znotraj drugega: odstranitev izprazni imenik diska in obdrži tistega v skupni rabi, Omarchy pa noče odstraniti ničesar, če ju ne more ločiti.

## Licenciranje

Nameščena različica je Windows 11 Pro, neaktivirana. Za funkcije z omejenim dostopom boste potrebovali svoj licenčni ključ.

Če je bil ta računalnik dobavljen z Windows, je ključ OEM še vedno v vdelani programski opremi tudi po namestitvi Omarchy. Izpišite ga z `omarchy windows key`. Ta ključ je vezan na ta računalnik. Aktiviral bo Windows, znova nameščen na tej strojni opremi, običajno pa ne bo aktiviral VM.

## Spreminjanje ali odstranjevanje

Če želite pozneje spremeniti dodelitev virov, v terminalu zaženite `omarchy windows vm install`, ki iz vaših odgovorov znova zapiše konfiguracijo VM.

Datoteka Docker Compose za VM živi na `/var/lib/omarchy/windows/docker-compose.yml` in je v lasti uporabnika root, zato je proces, ki teče kot vi, ne more prepisati. Če jo morate ročno urediti (na primer za priklop naprave USB), jo uredite s `sudo`, vse možnosti pa si oglejte na [projektu Dockur Windows](https://github.com/dockur/windows).

Če se želite znebiti celotne zadeve, v meniju Omarchy uporabite _Odstrani > Windows_. To izbriše disk VM v `~/.windows` in vse, kar je nameščeno znotraj sistema Windows, zato prej iz VM kopirajte vse, kar potrebujete. Vaša mapa v skupni rabi `~/Windows` ostane nedotaknjena.
