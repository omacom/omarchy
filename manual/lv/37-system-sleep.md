# Barošana, miegs un hibernācija

Šajā nodaļā aprakstīts, kā jūsu dators taupa enerģiju: jaudas profils, kurā tas darbojas, apturēšana (miegs, kad jūsu sesija tiek saglabāta atmiņā) un hibernācija (jūsu sesija tiek saglabāta diskā un dators tiek izslēgts). Apturēšana pēc noklusējuma ir ieslēgta. Hibernācijas iestatīšanai pietiek ar vienu komandu. Ja kāda no tām jūsu aparatūrā darbojas nepareizi, varat to izslēgt.

### Jaudas profili

Jaudas profils līdzsvaro veiktspēju un akumulatora darbības laiku. Klēpjdatorā Omarchy atceras jūsu profilu atsevišķi, kad dators ir pievienots strāvai un kad tas darbojas ar akumulatoru, un pārslēdzas starp abiem, kad pievienojat vai atvienojat strāvu. Pēc noklusējuma tas nozīmē veiktspēju ar AC un līdzsvarotu režīmu ar akumulatoru.

Ātrākais veids, kā to mainīt, ir jaudas panelis augšējā joslā (`Super + Ctrl + P`), kurā uzskaitīti profili, ko piedāvā jūsu dators. Atbalstītos klēpjdatoros tas arī iestata uzlādes limitu ar papildināšanu līdz 100% ceļojumu laikam.

![Jaudas panelis, kurā redzams akumulatora uzlādes līmenis, stāvoklis, vienas dienas akumulatora vēsture un trīs jaudas profili](images/power-panel.webp)

No termināļa:

| Komanda | Ko tā dara |
| --- | --- |
| `omarchy powerprofiles list` | Rāda profilus, ko piedāvā jūsu dators |
| `omarchy powerprofiles set autodetect power-saver` | Iestata profilu stāvoklim, kurā pašlaik atrodaties |
| `omarchy powerprofiles set battery power-saver` | Iestata profilu stāvoklim pēc nosaukuma, neko neatvienojot |

Lai ko jūs izvēlētos, to pašu saņemsiet atpakaļ, kad nākamreiz būsiet šajā stāvoklī.

Datorā ar ļoti mazu atmiņas apjomu vai datorā, kam viss, kas tam ir, jāatdod vienam darbam, varat darbināt Omarchy vispār bez augšējās joslas, paneļiem un animācijām. Skatiet [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Apturēšanas pārslēgšana

Apturēšana atrodas sistēmas izvēlnē, Omarchy izvēlnes sadaļā _System_ vai ar `Super + Esc`. Klēpjdatora vāka aizvēršana, darbojoties ar akumulatoru, arī aptur datoru (skatiet [monitori](34-monitors.md#extending-and-mirroring-laptop-displays), lai uzzinātu, ko vāks dara, kad esat pievienots strāvai).

Ja apturēšana jūsu datorā nedarbojas konsekventi, palaidiet terminālī `omarchy toggle suspend`, lai paslēptu šo opciju no sistēmas izvēlnes. Tā pati komanda to atgriež atpakaļ.

### Hibernācijas pārslēgšana

Hibernācija netiek iestatīta, līdz jūs to palūdzat:

1. Pārliecinieties, ka jums ir pietiekami daudz vietas diskā. Hibernācija izveido `/swap` sējumu jūsu sāknēšanas diskā jūsu RAM lielumā, tāpēc 32GB datorā jums tam vienmēr vajadzēs 32GB+ brīvas vietas.
2. Palaidiet terminālī `omarchy hibernation setup`.
3. Meklējiet hibernācijas opciju sistēmas izvēlnē (_System_ vai `Super + Esc`) un pārbaudiet, vai tā jūsu sistēmā darbojas konsekventi.

Ja tā nedarbojas, noņemiet to atkal ar `omarchy hibernation remove`.

Hibernācija darbojas ar abiem sāknēšanas ielādētājiem (systemd-boot vai Limine), bet ne tad, kad ir ieslēgts [Secure Boot](49-security.md#secure-boot), un tā nav pieejama Apple Silicon Mac datoros.

### NVIDIA DGX Spark un citi GB10 datori

NVIDIA GB10 datoros, piemēram, DGX Spark un ASUS Ascent GX10, apturēšana un hibernācija ir izslēgtas, tāpat kā NVIDIA DGX OS, jo vēl nav pierādīts, ka miegs uz šīs aparatūras darbojas. Apturēšanas pārslēgšana un hibernācijas iestatīšana tur neattiecas.

Lai tik un tā ieslēgtu miegu atpakaļ, noņemiet `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` ar `sudo rm`. Apturēšana pēc tam atgriežas izvēlnē, un hibernāciju var iestatīt tāpat kā citos datoros. Komandas `sudo omarchy apply hardware --install-user "$USER"` palaišana atgriež failu atpakaļ.
