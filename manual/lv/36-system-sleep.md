# Sistēmas miegs

Omarchy pēc noklusējuma iespējo apturēšanu un hibernāciju, tiklīdz tā ir iestatīta, bet, ja ar kādu no tām tavā datorā rodas problēmas, vari tās izslēgt.

NVIDIA GB10 datoros, piemēram, DGX Spark un ASUS Ascent GX10, apturēšana un hibernācija ir izslēgtas, tāpat kā NVIDIA DGX OS, jo vēl nav pierādīts, ka miegs uz šīs aparatūras darbojas. Apturēšanas pārslēgs un hibernācijas iestatīšana tur neattiecas. Lai miegu ieslēgtu atpakaļ, noņem `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` ar `sudo rm`; tad apturēšana atgriezīsies izvēlnē, un hibernāciju varēs iestatīt tāpat kā citos datoros. Palaižot `sudo omarchy apply hardware --install-user "$USER"`, fails tiks ielikts atpakaļ.

### Enerģijas profili

Klēpjdatorā Omarchy atceras tavu enerģijas profilu atsevišķi pieslēgtam strāvai un darbam no akumulatora, un pārslēdzas starp abiem, kad pievieno un atvieno strāvu. Uzreiz pēc uzstādīšanas tas nozīmē veiktspēju uz maiņstrāvas un sabalansētu režīmu uz akumulatora.

Ātrākais veids, kā to mainīt, ir enerģijas panelis augšējā joslā (`Super + Ctrl + P`), kurā uzskaitīti profili, ko piedāvā tavs dators. Atbalstītos klēpjdatoros tas arī iestata uzlādes limitu, ar uzlādi līdz 100%, kad dodies ceļā.

Vari redzēt, ko tavs dators piedāvā, ar `omarchy powerprofiles list`, un iestatīt vēlamo profilu stāvoklim, kurā pašlaik esi, ar `omarchy powerprofiles set autodetect power-saver`. Lai iestatītu otru stāvokli, neko neatvienojot, nosauc to tieši: `omarchy powerprofiles set battery power-saver`. Lai ko tu izvēlētos, to pašu saņemsi atpakaļ nākamreiz, kad būsi šajā stāvoklī.

### Pārslēgt apturēšanu

Apturēšanu pārslēdz, terminālī palaižot `omarchy toggle suspend`. Tas tikai parāda/paslēpj opciju sadaļā _System_ (vai ar `Super + Esc`), un tad vari redzēt, vai tā tavā sistēmā darbojas konsekventi. Ja ne, ar to pašu komandu vari to atkal paslēpt.

### Pārslēgt hibernāciju

Hibernāciju iestata, terminālī palaižot `omarchy hibernation setup` (tas nav pieejams Apple Silicon Mac datoros). Hibernācija izveido /swap apakšsējumu tavā sāknēšanas diskā tavas fiziskās RAM apjoma lielumā, tāpēc pārliecinies, ka tev ir pietiekami daudz brīvas vietas. 32GB datorā šim sējumam vienmēr vajadzēs 32GB+ brīvas vietas. Hibernācija darbojas gan ar systemd-boot, gan Limine, bet ne tad, kad ir ieslēgts [Secure Boot](48-security.md#secure-boot).

Kad tā ir iestatīta, sadaļā _System_ (vai ar `Super + Esc`) redzēsi hibernācijas opciju, un tad vari redzēt, vai tā tavā sistēmā darbojas konsekventi. Ja ne, vari to atkal noņemt, palaižot `omarchy hibernation remove`.
