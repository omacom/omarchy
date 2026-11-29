# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šī ir operētājsistēma, ko varat izmantot, lai veiktu _Īstu Darbu_ _Īstajā Pasaulē_. Kur klēpjdatora pazaudēšana nevar izvērsties drošības ārkārtas situācijā. Lūk, ko mēs darām:

1. *Pilna diska šifrēšana ir ieslēgta pēc noklusējuma*: Tas ir vissvarīgākais solis jūsu datu fiziskās aizsardzības nodrošināšanā. Ja jūsu dators tiek pazaudēts vai nozagts, dati ir pilnībā šifrēti, izmantojot standarta LUKS (Linux Unified Key Setup). Instalētājs ļauj no tās atteikties vienreizlietojamām iekārtām (skatiet [Sākšana](02-getting-started.md)); instalācijai bez šifrēšanas šādas aizsardzības nav, un ikviens, kura rokās ir disks, to var izlasīt.
2. *Ugunsmūris ir iespējots pēc noklusējuma*: Visa ienākošā datplūsma pēc noklusējuma ir bloķēta, ar dažiem izņēmumiem: ports 53317 [LocalSend](https://localsend.org/); DNS vaicājumi datora paša atrisinātājam Docker tilta adresē (172.17.0.1), kas pieņemti no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem; un multiraides DNS (ports 5353), kas ļauj printeriem un citām ierīcēm jūsu tīklā atrast vienai otru un arī paziņo tur jūsu datora nosaukumu. Papildus tiem ugunsmūris saglabā UFW standarta atļaujas ping, adreses iegūšanai no jūsu maršrutētāja (DHCP) un UPnP atklāšanai. Pat ssh ir izslēgts, līdz to ieslēdzat, izmantojot _Setup > Security > SSHD_, kas autorizē jūsu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ierobežotu ātrumu pret brutāla spēka uzbrukumiem). Mēs pat ierobežojam Docker piekļuvi, izmantojot [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai novērstu jūsu konteineru nejaušu atklāšanu pasaulei.
3. *Arch vienmēr ir jaunākie atjauninājumi*: Arch, pamatā esošā distributīva, uz kuras ir balstīta Omarchy, ir nepārtraukti atjaunināma distributīva. Tas nozīmē, ka jebkura drošības ievainojamība, kas tiek atklāta un izlabota jebkurā pakotnē, ir ātri pieejama instalēšanai, izmantojot `omarchy-update`. Tādējādi jūs vienmēr izmantojat jaunākās, visdrošākās visa versijas.
4. *Omarchy uztur savas pakotnes un spoguli*: Omarchy pēc noklusējuma paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM iekārtās — Arch Linux ARM repozitorijiem, kā arī Asahi ALARM Apple Silicon ierīcēs) un sava Omarchy Package Repository. Programmatūru varat instalēt tieši no AUR, bet bāzes instalācija to nedara — tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, izmanto AUR.
5. *Cloudflare mūs aizsargā no DDoS*: Omarchy izplatīšanas infrastruktūra — ISO, Omarchy pakotnes, Arch spogulis — ir aizsargāta aiz Cloudflare iespaidīgā DDoS vairoga un tiek viesota viņu CDN. Tas nodrošina izcilu pieejamību.

## Paroļu maiņa

Šifrētā instalācijā jums ir divas paroles: viena, kas sāknēšanas laikā atbloķē disku, un otra, ar kuru piesakāties un izmantojat `sudo`. Iestatīšana tās padara vienādas. _Update > Password_ Omarchy izvēlnē maina abas vienlaikus, lai tās paliktu vienādas: tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata jūsu pieteikšanās paroli tai atbilstošu. Bez diska šifrēšanas tā maina tikai jūsu pieteikšanās paroli. Ja maiņa tiek pārtraukta, palaidiet _Update > Password_ vēlreiz: tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs jūsu pieteikšanās paroli atbilstoši tai. Lai mainītu cita šifrēta diska paroli, terminālī palaidiet `omarchy-drive-password`.

## Jau lietotas iekārtas nodošana citam

Ja nododat savu iekārtu kādam citam, jums tā nav jāpārinstalē. Omarchy izvēlnē palaidiet _Remove > Factory Reset_, ierakstiet `reset`, lai apstiprinātu, ievadiet diska šifrēšanas paroli, ja tiek prasīts, un pārstartējiet. Tas dzēš katru lietotāja kontu un visu, kas atrodas `/home`, atmet visas pakotnes un sistēmas izmaiņas, ko esat veicis kopš instalēšanas, un notīra iekārtas identitāti — tīkla savienojumus, resursdatora atslēgas un visu pārējo. Pēc tam tiek palaists pirmās sāknēšanas iestatīšanas vednis, kas ir gatavs, lai jaunais īpašnieks ievadītu savu vārdu, paroli un šifrēšanas paroli.

Tas darbojas, atjaunojot bāzes momentuzņēmumu, ko uzņem instalētājs, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO. Un diskā bez šifrēšanas atiestatīšana ir dzēšana, nevis droša izdzēšana, tāpēc, ja dati bija sensitīvi, tā vietā veiciet jaunu instalēšanu.

## Sudo bez paroles

Dažreiz vēlaties, lai `sudo` pārstātu prasīt paroli, visbiežāk tad, kad AI aģents jūsu vietā veic ilgu sistēmas darbu. _Setup > Security > Passwordless Sudo_ jautā, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, blakus citiem izvēļņu joslas indikatoriem parādās sarkana brīdinājuma ikona. Noklikšķiniet uz tās vai palaidiet komandu vēlreiz, lai piekļuvi izslēgtu. Varat arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy-sudo-passwordless 30` vai izmantot `omarchy-sudo-passwordless permanent`.

Piekļuve ar laika ierobežojumu beidzas automātiski, tostarp tūlīt pēc atsākšanas no apturēšanas, kas šķērsoja termiņu. Datora restartēšana to izbeidz priekšlaicīgi. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz to atspējojat.

Omarchy iestatījumu pakotnes atjaunināšana vai noņemšana izbeidz jebkuru pagaidu piešķiršanu, pirms mainās tās derīguma termiņa atbalsts. Ja komanda ziņo par autorizācijas vai attīrīšanas kļūdu, novērsiet to, pirms mēģināt iespējot citu piešķiršanu; kļūda nenozīmē, ka piekļuve bez paroles ir neaktīva.

Esiet par šo pilnīgi skaidrībā: kamēr tā ir ieslēgta, jebkas, kas darbojas kā jūsu lietotājs, var darīt jebko kā root, netiekot prasīts. Tāds ir viss tās mērķis, un tāds ir arī viss tās risks.

## Parakstīšanas atslēgas

Visu ISO parakstu un Omarchy repo pakotņu publiskā atslēga ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotne `omarchy/omarchy-keyring` to arī satur un tiks izmantota, lai bez sarežģījumiem izplatītu jebkādus iespējamos atjauninājumus.

Jebkuras ISO versijas parakstu varat atrast, pievienojot tās URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
