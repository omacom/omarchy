# Windows VM

Kui on mõni Windowsi programm, mis sul tingimata vaja on, nagu Microsoft Office, saad käitada Windows 11 virtuaalmasinas (VM) otse oma Omarchy töölaual. See on mõeldud tavaliste rakenduste jaoks: GPU läbipääsu ei ole, nii et see ei sobi mängimiseks ega videotöötluseks. See on saadaval ainult x86_64 masinatel.

## Installimine

Enne alustamist kontrolli kahte asja:

- **Virtualiseerimine.** Sinu masin vajab KVM-i, Linuxisse sisse ehitatud virtualiseerimist, mida enamik masinaid toetab. Mõnikord on see BIOS-is välja lülitatud ja paigaldaja ütleb sulle, kui see nii on.
- **Kettaruum.** Sul läheb vaja nii palju ruumi, kui palju sa Windowsile eraldad, pluss umbes 10GB kettaruumi image'i enda jaoks.

Seejärel:

1. Vali Omarchy menüüst (`Super + Space`) _Install > Windows_.
2. Vasta, kui palju RAM-i, mitu CPU tuuma ja kui palju kettaruumi üle anda (64GB või rohkem on mõistlik alampiir).
3. Vali Windowsi kasutajanimi ja parool. Jäta need tühjaks ja saad `docker` / `admin`.
4. Oota allalaadimist. 10-15 minutit on tavaline ja saad edenemist jälgida brauseris aadressil `http://127.0.0.1:8006`. Brauser küsib enne konsooli avamist sama kasutajanime ja parooli.

![Windowsi töölaud avatud Outlookiga, mis töötab Omarchy peal aknas](images/windows-vm.webp)

## Kasutamine

Kui see on paigaldatud, käivita Omarchy menüüst (`Super + Space`) _Windows_. See käivitab VM-i, kui see veel ei tööta, ja ühendab sind sellega üle ekraani RDP kaudu, mis on Windowsi enda kaugtöölaua protokoll. Külmkäivituse korral anna sellele 15-30 sekundit.

Sessioon edastab heli, sinu mikrofoni ja jagatud lõikelaua, nii et teksti kopeerimine Linuxi ja Windowsi vahel lihtsalt töötab. Eraldusvõime järgib sinu akent ja Omarchy annab sinu ekraani skaleerimise edasi, nii et see ei ole HiDPI ekraanil udune jama.

Kui sa akna sulged, lülitub VM automaatselt välja. Kui eelistad selle tööle jätta, ütleme et sul on seal midagi töös, käivita see hoopis käsuga `omarchy windows vm launch --keep-alive`.

Ülejäänud käsud on samal käsul:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Failide jagamine

Sinu kodukataloogis olev kataloog `~/Windows` jagatakse VM-iga automaatselt. Pane failid sinna, kui tahad, et need oleksid Windowsile kättesaadavad. VM-i enda virtuaalketas asub kaustas `~/.windows`.

Windows ei pääse ligi millelegi muule sinu failisüsteemis, nii et oled Windowsi poole pealt tuleva iga pahavara eest kaitstud. Ka mitte miski sinu võrgus ei pääse Windowsini: selle pordid vastavad ainult localhostil ja veebikonsool pordil 8006 küsib Windowsi kasutajanime ja parooli, nii et teine kohalik konto ei saa VM-i juhtida.

Mõlemad kaustad võivad olla sümbolviidad sinu enda kataloogidele, mis on mugav, kui tahad virtuaalketta hoida suuremal kettal. Paigaldaja mõõdab vaba ruumi failisüsteemil, millel `~/.windows` tegelikult asub. Hoia need kaks eraldi kataloogidena ja ära pane üht teise sisse: eemaldamine tühjendab kettakataloogi ja jätab jagatud kausta alles ning Omarchy keeldub midagi eemaldamast, kui ta ei suuda neil kahel vahet teha.

## Litsentsimine

Paigaldatud versioon on Windows 11 Pro, aktiveerimata. Lukustatud funktsioonide kasutamiseks läheb sul vaja oma litsentsivõtit.

Kui see arvuti tarniti koos Windowsiga, on OEM-võti püsivaras alles ka pärast Omarchy paigaldamist. Prindi see käsuga `omarchy windows key`. See võti on seotud selle masinaga. See aktiveerib sellele riistvarale uuesti paigaldatud Windowsi, kuid tavaliselt VM-i ei aktiveeri.

## Muutmine või eemaldamine

Ressursside eraldamise hilisemaks muutmiseks käivita terminalis `omarchy windows vm install`, mis kirjutab VM-i konfiguratsiooni sinu vastuste põhjal uuesti.

VM-i Docker Compose fail asub aadressil `/var/lib/omarchy/windows/docker-compose.yml` ja kuulub root kasutajale, nii et sinu kasutajana töötav protsess ei saa seda ümber kirjutada. Kui sul on vaja seda käsitsi muuta (näiteks USB-seadme ühendamiseks), muuda seda `sudo` abil ja vaata kõiki valikuid [Dockur Windowsi projektist](https://github.com/dockur/windows).

Kogu asjast lahtisaamiseks kasuta Omarchy menüüst _Remove > Windows_. See kustutab VM-i ketta kaustas `~/.windows` ja kõik Windowsi sisse paigaldatu, nii et kopeeri kõik vajalik enne VM-ist välja. Sinu jagatud `~/Windows` kausta ei puututa.
