# Windows VM

Kui on mõni Windowsi programm, milleta sa kuidagi hakkama ei saa, näiteks Microsoft Office, saad Windows 11 käitada virtuaalmasinas (VM) otse oma Omarchy töölaual. See on mõeldud tavaliste rakenduste jaoks: GPU edastamist ei ole, nii et see ei sobi mängimiseks ega videotöötluseks. See on saadaval x86_64 ja aarch64 masinatel (Windows 11 on Arm paigaldamine aarch64 peale, sealhulgas Apple Silicon Macidele, millel töötab Omarchy).

## Paigaldamine

Enne alustamist kontrolli kahte asja:

- **Virtualiseerimine.** Sinu masin vajab KVM-i, Linuxisse sisseehitatud virtualiseerimist, mida enamik masinaid toetab. x86_64 puhul on see mõnikord BIOS-is välja lülitatud; aarch64 puhul peab Linux käivituma juurdepääsuga hypervisor-režiimile (EL2). Paigaldaja annab sulle teada, kui KVM pole saadaval.
- **Kettaruum.** Sul läheb vaja nii palju ruumi, kui palju sa Windowsile annad, pluss umbes 10GB kujutise enda jaoks.

Seejärel:

1. Vali Omarchy menüüst (`Super + Space`) _Install > Windows_.
2. Vasta, kui palju RAM-i, kui mitu CPU tuuma ja kui palju kettaruumi üle anda (64GB või rohkem on mõistlik miinimum).
3. Vali Windowsi kasutajanimi ja parool. Jäta need tühjaks ja saad `docker` / `admin`.
4. Oota allalaadimist. 10-15 minutit on normaalne ja edenemist saad jälgida brauseris aadressil `http://127.0.0.1:8006`. Brauser küsib enne konsooli avamist sama kasutajanime ja parooli.

![Windowsi töölaud avatud Outlookiga, mis töötab aknas Omarchy peal](images/windows-vm.webp)

## Kasutamine

Kui see on paigaldatud, käivita Omarchy menüüst (`Super + Space`) _Windows_. See käivitab VM-i, kui see juba ei tööta, ja ühendab sind sellega täisekraanil RDP kaudu, Windowsi enda kaugtöölaua protokolliga. Külmkäivituse korral anna sellele 15-30 sekundit.

Seanss edastab heli, sinu mikrofoni ja jagatud lõikelaua, nii et teksti kopeerimine Linuxi ja Windowsi vahel lihtsalt töötab. Eraldusvõime järgib sinu akent ja Omarchy edastab sinu ekraani mastaapimise, nii et HiDPI ekraanil pole see udune jama.

Kui akna sulged, lülitub VM automaatselt välja. Kui eelistad selle tööle jätta, ütleme, et sul töötab seal midagi, käivita see hoopis käsuga `omarchy windows vm launch --keep-alive`.

Ülejäänud juhtnupud on samal käsul:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Failide jagamine

Sinu kodukataloogis olev kataloog `~/Windows` on VM-iga automaatselt jagatud. Pane failid sinna, kui tahad, et need oleksid Windowsile kättesaadavad. VM-i enda virtuaalketas asub kaustas `~/.windows`.

Windows ei pääse ligi mitte millelegi muule sinu failisüsteemis, nii et oled kaitstud kõige kurja eest Windowsi poolel. Ka miski sinu võrgus ei pääse Windowsini: selle pordid vastavad ainult localhostis ja pordil 8006 olev veebikonsool küsib Windowsi kasutajanime ja parooli, nii et teine kohalik konto ei saa VM-i juhtida.

Mõlemad kaustad võivad olla sümboollingid sulle kuuluvatele kataloogidele, mis on mugav, kui tahad virtuaalketast hoida suuremal kettal. Paigaldaja mõõdab vaba ruumi failisüsteemis, mis tegelikult hoiab kausta `~/.windows`. Hoia need kaks eraldi kataloogidena ja ära pane üht teise sisse: eemaldamine tühjendab kettakataloogi ja jätab jagatud kataloogi alles ning Omarchy keeldub midagi eemaldamast, kui ta ei suuda neil kahel vahet teha.

## Litsentsimine

Paigaldatud versioon on Windows 11 Pro, aktiveerimata. Lukustatud funktsioonide kasutamiseks läheb sul vaja oma litsentsivõtit.

Kui see arvuti tarniti koos Windowsiga, on OEM-võti püsivaras alles ka pärast Omarchy paigaldamist. Prindi see käsuga `omarchy windows key`. See võti on seotud selle masinaga. See aktiveerib sellele riistvarale uuesti paigaldatud Windowsi, kuid tavaliselt ei aktiveeri see VM-i.

## Muutmine või eemaldamine

Ressursside jaotuse hilisemaks muutmiseks käivita terminalis `omarchy windows vm install`, mis kirjutab VM-i konfiguratsiooni sinu vastuste põhjal ümber.

VM-i Docker Compose fail asub aadressil `/var/lib/omarchy/windows/docker-compose.yml` ja kuulub root kasutajale, nii et sinuna töötav protsess ei saa seda ümber kirjutada. Kui pead seda käsitsi muutma (näiteks USB-seadme ühendamiseks), tee seda `sudo` abil ja vaata kõiki valikuid [Dockur Windowsi projektist](https://github.com/dockur/windows).

Kogu asjast vabanemiseks kasuta Omarchy menüüst valikut _Remove > Windows_. See kustutab VM-i ketta kaustas `~/.windows` ja kõik Windowsi sisse paigaldatu, nii et kopeeri kõik vajalik enne VM-ist välja. Sinu jagatud kaust `~/Windows` jäetakse rahule.
