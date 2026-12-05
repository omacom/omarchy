# Windows VM

Ja ir kāda Windows programma, bez kuras nekādi nevari iztikt, piemēram, Microsoft Office, vari palaist Windows 11 virtuālajā mašīnā (VM) tieši savā Omarchy darbvirsmā. Tā paredzēta parastām lietotnēm: GPU caurlaides nav, tāpēc tā nav piemērota spēlēm vai video montāžai. Pieejama tikai x86_64 datoros.

## Instalēšana

Pirms sāc, pārbaudi divas lietas:

- **Virtualizācija.** Tavam datoram nepieciešams KVM — Linux iebūvētā virtualizācija, ko atbalsta lielākā daļa datoru. Dažkārt tā BIOS ir izslēgta, un instalētājs tev to paziņos, ja tā būs.
- **Diska vieta.** Tev vajadzēs tik daudz, cik atvēlēsi Windows, plus aptuveni 10GB pašam attēlam.

Pēc tam:

1. Omarchy izvēlnē (`Super + Space`) izvēlies _Install > Windows_.
2. Norādi, cik daudz RAM, cik procesora kodolu un cik daudz diska vietas atvēlēt (64GB vai vairāk ir saprātīgā apakšējā robeža).
3. Izvēlies Windows lietotājvārdu un paroli. Atstāj tos tukšus, un iegūsi `docker` / `admin`.
4. Pagaidi lejupielādi. 10-15 minūtes ir normāli, un progresam vari sekot pārlūkprogrammā adresē `http://127.0.0.1:8006`. Pirms konsoles atvēršanas pārlūkprogramma prasīs to pašu lietotājvārdu un paroli.

![Windows darbvirsma ar atvērtu Outlook, kas darbojas logā uz Omarchy](images/windows-vm.webp)

## Lietošana

Kad instalēšana pabeigta, palaid _Windows_ no Omarchy izvēlnes (`Super + Space`). Tas palaiž VM, ja tā vēl nedarbojas, un pieslēdz tevi tai pilnekrāna režīmā, izmantojot RDP — paša Windows attālās darbvirsmas protokolu. Aukstai palaišanai ieplāno 15-30 sekundes.

Sesija nodrošina skaņu, tavu mikrofonu un koplietotu starpliktuvi, tāpēc tekstu kopēšana starp Linux un Windows vienkārši strādā. Izšķirtspēja seko tavam logam, un Omarchy nodod tālāk tavas displeja mērogošanas iestatījumus, tāpēc HiDPI ekrānā attēls nav izplūdis murgs.

Kad aizver logu, VM automātiski izslēdzas. Ja labprātāk to atstātu darbojamies — teiksim, tev tur kaut kas fonā strādā —, palaid to tā vietā ar `omarchy windows vm launch --keep-alive`.

Pārējās vadības iespējas ir tai pašā komandā:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Failu koplietošana

Katalogs `~/Windows` tavā mājas katalogā tiek automātiski koplietots ar VM. Liec tur failus, ja vēlies, lai tie būtu pieejami Windows. Pašas VM virtuālais disks atrodas `~/.windows`.

Windows nevar piekļūt nekam citam tavā failu sistēmā, tāpēc esi pasargāts no visa ļaunā Windows pusē. Arī tīklā nekas nevar piekļūt Windows: tās porti atbild tikai uz localhost, un tīmekļa konsole 8006. portā prasa Windows lietotājvārdu un paroli, tāpēc cits lokālais konts nevar vadīt VM.

Abi katalogi var būt simboliskās saites uz tev piederošiem katalogiem, kas ir ērti, ja vēlies virtuālo disku glabāt uz lielāka diska. Instalētājs mēra brīvo vietu failu sistēmā, kurā patiesībā atrodas `~/.windows`. Saglabā abus kā atsevišķus katalogus un neliec vienu otra iekšā: noņemšana iztukšo diska katalogu un saglabā koplietoto, un Omarchy atsakās noņemt kaut ko, ja nevar abus atšķirt.

## Licencēšana

Instalētā versija ir Windows 11 Pro bez aktivizācijas. Lai izmantotu funkcijas, kurām nepieciešama licence, tev vajadzēs pašam savu licences atslēgu.

Ja šis dators piegādāts ar Windows, OEM atslēga joprojām ir programmaparatūrā pat pēc Omarchy instalēšanas. Izdrukā to ar `omarchy windows key`. Šī atslēga ir piesaistīta šim datoram. Tā aktivizēs Windows, kas no jauna instalēts uz šīs aparatūras, bet parasti neaktivizēs VM.

## Mainīšana vai noņemšana

Lai vēlāk mainītu resursu piešķiršanu, terminālī palaid `omarchy windows vm install`, kas pārraksta VM konfigurāciju pēc tavām atbildēm.

VM Docker Compose fails atrodas `/var/lib/omarchy/windows/docker-compose.yml` un pieder root, tāpēc process, kas darbojas ar tavām tiesībām, to nevar pārrakstīt. Ja tev tas jārediģē pašam (piemēram, lai pievienotu USB ierīci), rediģē to ar `sudo` un visas iespējas skati [Dockur Windows projektā](https://github.com/dockur/windows).

Lai tiktu vaļā no visa pilnībā, izmanto _Remove > Windows_ Omarchy izvēlnē. Tas izdzēš VM disku `~/.windows` un visu, kas instalēts Windows iekšienē, tāpēc vispirms izkopē no VM visu, kas tev vajadzīgs. Tavs koplietotais `~/Windows` katalogs tiek atstāts neskarts.
