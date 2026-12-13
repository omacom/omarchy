# Windows VM

Kad ir kāda Windows programma, bez kuras nekādi nevari iztikt, piemēram, Microsoft Office, vari palaist Windows 11 virtuālajā mašīnā (VM) tieši savā Omarchy darbvirsmā. Tā paredzēta parastām lietojumprogrammām: GPU caurlaides nav, tāpēc tā nav piemērota spēlēm vai video montāžai. Tā pieejama x86_64 un aarch64 datoros (Windows 11 on Arm instalēšana uz aarch64, tostarp Apple Silicon Mac datoros, kuros darbojas Omarchy).

## Instalēšana

Pirms sāc, pārbaudi divas lietas:

- **Virtualizācija.** Tavam datoram vajadzīgs KVM — Linux iebūvētā virtualizācija, ko atbalsta lielākā daļa datoru. Uz x86_64 tā dažkārt ir izslēgta BIOS; uz aarch64 Linux jāstartējas ar piekļuvi hipervizora režīmam (EL2). Instalētājs paziņos, ja KVM nav pieejams.
- **Vieta diskā.** Tev vajadzīgs tik, cik iedod Windows, plus vēl apmēram 10GB pašam attēlam.

Tad:

1. Omarchy izvēlnē (`Super + Space`) izvēlies _Instalēt > Windows_.
2. Norādi, cik daudz RAM, cik daudz CPU kodolu un cik daudz vietas diskā atvēlēt (64GB vai vairāk ir saprātīgā apakšējā robeža).
3. Izvēlies Windows lietotājvārdu un paroli. Atstāj tos tukšus, un iegūsi `docker` / `admin`.
4. Pagaidi lejupielādi. 10-15 minūtes ir normāli, un progresam vari sekot pārlūkā adresē `http://127.0.0.1:8006`. Pirms konsoles atvēršanas pārlūks prasīs to pašu lietotājvārdu un paroli.

![Windows darbvirsma ar atvērtu Outlook, kas darbojas logā uz Omarchy](images/windows-vm.webp)

## Lietošana

Kad tā ir instalēta, Omarchy izvēlnē (`Super + Space`) palaid _Windows_. Tas palaiž VM, ja tā vēl nedarbojas, un pilnekrāna režīmā savieno tevi ar to caur RDP — paša Windows attālās darbvirsmas protokolu. Aukstai palaišanai atvēli 15-30 sekundes.

Sesija pārnes skaņu, tavu mikrofonu un kopīgu starpliktuvi, tāpēc teksta kopēšana starp Linux un Windows vienkārši darbojas. Izšķirtspēja seko tavam logam, un Omarchy nodod tālāk tava displeja mērogojumu, tāpēc HiDPI ekrānā tas nav izplūdis juceklis.

Kad aizver logu, VM automātiski izslēdzas. Ja labāk to atstātu darbojamies — teiksim, tev tur kaut kas strādā — tā vietā palaid to ar `omarchy windows vm launch --keep-alive`.

Pārējās vadīklas ir tajā pašā komandā:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Failu kopīgošana

Katalogs `~/Windows` tavā mājas katalogā tiek automātiski kopīgots ar VM. Liec tur failus, ja vēlies, lai tie būtu pieejami Windows. VM pašas virtuālais disks atrodas `~/.windows`.

Windows nevar piekļūt nekam citam tavā failu sistēmā, tāpēc esi pasargāts no jebkādām nelietībām Windows pusē. Arī nekas tavā tīklā nevar piekļūt Windows: tās porti atbild tikai uz localhost, un tīmekļa konsole portā 8006 prasa Windows lietotājvārdu un paroli, tāpēc cits lokālais konts nevar vadīt VM.

Abas mapes var būt simboliskās saites uz katalogiem, kas pieder tev, kas noder, kad vēlies virtuālo disku novietot lielākā diskā. Instalētājs mēra brīvo vietu failu sistēmā, kurā faktiski atrodas `~/.windows`. Turi abas kā atsevišķus katalogus un neliec vienu otrā: noņemšana iztukšo diska katalogu un saglabā kopīgoto, un Omarchy atsakās kaut ko noņemt, ja nevar abus atšķirt.

## Licencēšana

Instalētā versija ir Windows 11 Pro, neaktivizēta. Tev vajadzēs savu licences atslēgu, lai izmantotu ar licenci ierobežotās funkcijas.

Ja šis dators piegādāts ar Windows, OEM atslēga joprojām ir aparātprogrammatūrā pat pēc Omarchy instalēšanas. Parādi to ar `omarchy windows key`. Šī atslēga ir piesaistīta šim datoram. Tā aktivizēs Windows, kas pārinstalēts uz šīs aparatūras, bet parasti neaktivizēs VM.

## Mainīšana vai noņemšana

Lai vēlāk mainītu resursu piešķiršanu, terminālī palaid `omarchy windows vm install`, kas pārraksta VM konfigurāciju, pamatojoties uz tavām atbildēm.

VM Docker Compose fails atrodas `/var/lib/omarchy/windows/docker-compose.yml` un pieder root, tāpēc process, kas darbojas tavā vārdā, to nevar pārrakstīt. Ja tev tas jārediģē manuāli (piemēram, lai pievienotu USB ierīci), rediģē to ar `sudo` un visas opcijas skaties [Dockur Windows projektā](https://github.com/dockur/windows).

Lai atbrīvotos no tā visa, Omarchy izvēlnē izmanto _Noņemt > Windows_. Tas izdzēš VM disku `~/.windows` un visu Windows iekšienē instalēto, tāpēc vispirms izkopē no VM visu, kas tev vajadzīgs. Tava kopīgotā `~/Windows` mape tiek atstāta neskarta.
