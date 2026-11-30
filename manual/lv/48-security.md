# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Tai jābūt operētājsistēmai, ar kuru varat paveikt _Īstu Darbu_ _Īstajā Pasaulē_. Kur klēpjdatora pazaudēšana nevar pārvērsties drošības ārkārtas situācijā. Lūk, ko mēs darām:

1. *Pilna diska šifrēšana ir vienmēr ieslēgta*: Šis ir vissvarīgākais solis jūsu datu fiziskajai aizsardzībai. Ja jūsu dators tiek pazaudēts vai nozagts, dati ir pilnībā šifrēti, izmantojot standarta LUKS (Linux Unified Key Setup).
2. *Ugunsmūris ir iespējots pēc noklusējuma*: Visa ienākošā datplūsma pēc noklusējuma ir bloķēta, ar dažiem izņēmumiem: ports 53317 [LocalSend](https://localsend.org/) vajadzībām; DNS pieprasījumi datora paša resolverim Docker tilta adresē (172.17.0.1), kas tiek pieņemti no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem; un multicast DNS (ports 5353), kas ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru un arī paziņo tur jūsu datora nosaukumu. Papildus tiem ugunsmūris saglabā UFW standarta atļaujas ping, adreses iegūšanai no jūsu maršrutētāja (DHCP) un UPnP atklāšanai. Pat ssh ir izslēgts, līdz to ieslēdzat sadaļā _Setup > Security > SSHD_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver portu 22 (ar ātruma ierobežojumu pret brute force uzbrukumiem). Mēs pat ierobežojam Docker piekļuvi, izmantojot [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai jūsu konteineri nejauši netiktu atklāti pasaulei.
3. *Arch vienmēr ir jaunākie atjauninājumi*: Arch, pamatā esošā distributīva, uz kuras ir būvēta Omarchy, ir rolling distribution. Tas nozīmē, ka jebkura drošības ievainojamība, kas tiek atklāta un izlabota jebkurā paketē, ir ātri pieejama instalēšanai, izmantojot `omarchy-update`. Tādējādi jūs vienmēr izmantojat visjaunākās, visdrošākās visu programmu versijas.
4. *Omarchy uztur savas paketes un spoguli*: Omarchy pēc noklusējuma paļaujas tikai uz paketēm no Arch paša core/extra/multilib repozitorijiem (Arch Linux ARM repozitorijiem ARM ierīcēs, kā arī Asahi ALARM Apple Silicon ierīcēs) un sava Omarchy Package Repository. Jūs varat instalēt programmatūru tieši no AUR, bet bāzes instalācija to nedara — tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, izmanto AUR.
5. *Cloudflare mūs aizsargā pret DDoS*: Omarchy izplatīšanas infrastruktūra — ISO, Omarchy paketes, Arch spogulis — ir aizsargāta aiz Cloudflare iespaidīgā DDoS vairoga un mitināta viņu CDN. Tas nodrošina izcilu pieejamību.

## Paroļu maiņa

Šifrētā instalācijā jums ir divas paroles: viena, kas sāknēšanas laikā atbloķē disku, un otra, ar kuru piesakāties un izmantojat `sudo`. Iestatīšana padara tās vienādas. Sadaļa _Update > Password_ Omarchy izvēlnē maina abas vienlaikus, lai tās paliktu vienādas: tā pieprasa pašreizējo diska paroli, pēc tam jauno, maina diska paroli un pēc tam iestata tai atbilstošu jūsu pieteikšanās paroli. Bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli. Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz: tā pieprasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs tai atbilstošu jūsu pieteikšanās paroli. Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy-drive-password`.

## Jau lietotas ierīces nodošana citam

Ja nododat savu ierīci kādam citam, jums tā nav jāinstalē no jauna. Omarchy izvēlnē palaidiet _Remove > Factory Reset_, ierakstiet `reset`, lai apstiprinātu, ievadiet diska šifrēšanas paroli, ja tā tiek pieprasīta, un pārstartējiet. Tas izdzēš katru lietotāja kontu un visu, kas atrodas `/home`, atmet visas paketes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra ierīces identitāti — tīkla savienojumus, host keys un visu pārējo. Pēc tam atkal parādās pirmās sāknēšanas iestatīšanas vednis, gatavs jaunajam īpašniekam ievadīt savu vārdu, paroli un šifrēšanas paroli.

Tas darbojas, atjaunojot bāzes momentuzņēmumu, ko uzņem instalētājs, tāpēc tas ir pieejams tikai ierīcēs, kas instalētas no Omarchy ISO. Un diskā, kas instalēts bez šifrēšanas, kā to pieļāva vecāki instalētāji, atiestatīšana ir dzēšana, nevis droša dzēšana, tāpēc, ja dati bija sensitīvi, tā vietā veiciet jaunu instalēšanu.

## sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI aģents jūsu vietā veic ilgu sistēmas darbu. Sadaļa _Setup > Security > Passwordless Sudo_ jautā, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, blakus citiem izvēlnes joslas indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai piekļuvi izslēgtu. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy-sudo-passwordless 30` vai izmantot `omarchy-sudo-passwordless permanent`.

Piekļuve ar laika ierobežojumu beidzas automātiski, tostarp tūlīt pēc atgriešanās no miega režīma, kas šķērsojis termiņu. Datora pārstartēšana to izbeidz agrāk. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz to atspējojat.

Omarchy iestatījumu paketes atjaunināšana vai noņemšana izbeidz jebkuru pagaidu piešķiršanu, pirms mainās tās termiņa beigu atbalsts. Ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērsiet to, pirms mēģināt iespējot citu piešķiršanu; kļūda nenozīmē, ka piekļuve bez paroles ir neaktīva.

Skatieties uz šo ar skaidrām acīm: kamēr tā ir ieslēgta, jebkas, kas darbojas ar jūsu lietotāju, var bez jautāšanas darīt jebko kā root. Tā ir visa jēga, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažām ierīcēm jāsāk darboties, kad tur nav neviena, kas ievadītu diska paroli: attālinātai ierīcei, mājas serverim vai tādai, ko esat nodevis aģentam. Sadaļa _Setup > Security > Passwordless Login_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, lai ierīce sāknētos tieši uz jūsu darbvirsmu **Nākamajai sāknēšanai**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Arī pamodināšana no miega režīma vairs neprasa jūsu paroli. Palaidiet to vēlreiz, lai izslēgtu, kas noņem atslēgu no diska.

Kamēr tā ir ieslēgta, šifrēšana vairs neaizsargā ierīci pret kādu, kurš to paņem: atslēga ceļo tai līdzi. Ieslēdziet to tikai uz tik ilgu laiku, cik nepieciešams.

## Parakstīšanas atslēgas

Visu ISO parakstu un Omarchy repo paketes publiskā atslēga ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` to arī satur un tiks izmantota, lai bez aizķeršanās ieviestu jebkādus iespējamos atjauninājumus.

Jebkuras ISO relīzes parakstu varat atrast, pievienojot tās URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
