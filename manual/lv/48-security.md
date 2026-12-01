# Drošība

Omarchy uztver drošību ārkārtīgi nopietni. Šī ir domāta kā operētājsistēma, ko vari izmantot, lai veiktu _Reālu darbu_ _Reālajā pasaulē_. Kur klēpjdatora pazaudēšana nevar novest pie drošības ārkārtas situācijas. Lūk, ko mēs darām:

1. *Pilna diska šifrēšana ir vienmēr ieslēgta*: Šis ir vissvarīgākais solis tavu datu fiziskajai aizsardzībai. Ja tavs dators tiek pazaudēts vai nozagts, dati ir pilnībā šifrēti, izmantojot standarta LUKS (Linux Unified Key Setup).
2. *Ugunsmūris ir iespējots pēc noklusējuma*: Visa ienākošā datplūsma pēc noklusējuma ir bloķēta, ar dažiem izņēmumiem: ports 53317 [LocalSend](https://localsend.org/); DNS pieprasījumi uz datora paša atrisinātāju Docker tilta adresē (172.17.0.1), kas tiek pieņemti no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem; un multiraides DNS (ports 5353), kas ļauj printeriem un citām ierīcēm tavā tīklā atrast vienai otru un tur arī paziņo tava datora nosaukumu. Papildus tam ugunsmūris saglabā UFW standarta atļaujas ping, adreses iegūšanai no tava maršrutētāja (DHCP) un UPnP atklāšanai. Pat ssh ir izslēgts, līdz tu to ieslēdz sadaļā _Iestatījumi > Drošība > SSHD_, kas autorizē tavu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). Mēs pat ierobežojam Docker piekļuvi, izmantojot [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai neļautu taviem konteineriem nejauši tikt atklātiem pasaulei.
3. *Arch vienmēr ir jaunākie atjauninājumi*: Arch, pamatā esošā izplatīšana, uz kuras balstīta Omarchy, ir ritošā izplatīšana. Tas nozīmē, ka jebkura drošības ievainojamība, kas tiek atklāta un izlabota jebkurā paketē, ātri kļūst pieejama instalēšanai, izmantojot `omarchy-update`. Tādā veidā tu vienmēr palaid jaunākās, visdrošākās visa versijas.
4. *Omarchy uztur savas paketes un spoguli*: Omarchy pēc noklusējuma paļaujas tikai uz paketēm no Arch paša core/extra/multilib repozitorijiem (ARM datoros — Arch Linux ARM) un sava Omarchy pakotņu repozitorija. Programmatūru vari instalēt tieši no AUR, bet bāzes instalācija to nedara — tikai dažas izvēles instalācijas, piemēram, trešo pušu pārlūkprogrammas, ņem no AUR.
5. *Cloudflare mūs aizsargā no DDoS*: Omarchy izplatīšanas infrastruktūra — ISO, Omarchy paketes, Arch spogulis — ir aizsargāta aiz Cloudflare iespaidīgā DDoS vairoga un viesota viņu CDN. Tas nodrošina izcilu pieejamību.

## Paroļu maiņa

Tev šifrētā instalācijā ir divas paroles: viena, kas atbloķē disku sāknēšanas laikā, un viena, ar kuru tu piesakies un izmanto `sudo`. Iestatīšana padara tās vienādas. _Atjaunināšana > Parole_ Omarchy izvēlnē maina abas vienlaikus, lai tās paliktu vienādas: tā prasa pašreizējo diska paroli, pēc tam jauno, maina diska paroli un pēc tam iestata tavu pieteikšanās paroli atbilstoši. Bez diska šifrēšanas tā maina tikai tavu pieteikšanās paroli. Ja maiņa tiek pārtraukta, palaid _Atjaunināšana > Parole_ vēlreiz: tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs tavu pieteikšanās paroli par to. Lai mainītu cita šifrēta diska paroli, terminālī palaid `omarchy-drive-password`.

## Nodot tālāk datoru, kuru jau esi lietojis

Ja tu nodod savu datoru kādam citam, tev tas nav jāpārinstalē. Palaid _Noņemšana > Rūpnīcas atiestatīšana_ Omarchy izvēlnē, ieraksti `reset`, lai apstiprinātu, ievadi diska šifrēšanas paroli, ja tiek prasīts, un pārstartē. Tas dzēš katru lietotāja kontu un visu mapē `/home`, atmet visas paketes un sistēmas izmaiņas, ko esi veicis kopš instalēšanas, un notīra datora identitāti — tīkla savienojumus, resursdatora atslēgas un visu. Tas, kas atkal startējas, ir pirmās sāknēšanas iestatīšanas vednis, gatavs jaunajam īpašniekam ievadīt savu vārdu, paroli un šifrēšanas paroli.

Tas darbojas, atjaunojot bāzes momentuzņēmumu, ko uzņem instalētājs, tāpēc tas ir pieejams tikai datoros, kas instalēti no Omarchy ISO. Un diskā, kas instalēts bez šifrēšanas, kā to atļāva vecāki instalētāji, atiestatīšana ir dzēšana, nevis droša izdzēšana, tāpēc, ja dati bija sensitīvi, tā vietā veic svaigu instalēšanu.

## sudo bez paroles

Dažreiz tu vēlies, lai `sudo` beigtu prasīt, visbiežāk tad, kad AI aģents tavā vietā veic garu sistēmas darba posmu. _Iestatījumi > Drošība > sudo bez paroles_ prasa, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Sarkana brīdinājuma ikona parādās blakus citiem izvēlņu joslas indikatoriem, kamēr piekļuve ir aktīva. Noklikšķini uz tās vai palaid komandu vēlreiz, lai izslēgtu piekļuvi. Vari arī norādīt savu minūšu skaitu (no 1 līdz 1440) ar `omarchy-sudo-passwordless 30` vai izmantot `omarchy-sudo-passwordless permanent`.

Piekļuve ar laika ierobežojumu automātiski beidzas, tostarp tūlīt pēc atsākšanas no apturēšanas, kas šķērsoja termiņu. Datora restartēšana to beidz ātrāk. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz tu to atspējo.

Omarchy iestatījumu paketes atjaunināšana vai noņemšana beidz jebkuru pagaidu piešķiršanu, pirms mainās tās termiņa beigu atbalsts. Ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērs to, pirms mēģini iespējot citu piešķiršanu; kļūda nenozīmē, ka piekļuve bez paroles ir neaktīva.

Skaties uz šo lietu skaidrām acīm: kamēr tas ir ieslēgts, jebkas, kas darbojas kā tavs lietotājs, var darīt jebko kā root, netiekot prasīts. Tas ir viss mērķis, un tas ir arī viss risks.

## Pieteikšanās bez paroles

Dažiem datoriem ir jāstartē, kad tur nav neviena, kas ievadītu diska paroli: attālināts dators, mājas serveris vai dators, ko esi nodevis aģentam. _Iestatījumi > Drošība > Pieteikšanās bez paroles_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, lai dators sāknētos tieši uz tavu darbvirsmu — **Nākamajai sāknēšanai**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Arī pamodināšana no miega pārstāj prasīt tavu paroli. Palaid to vēlreiz, lai to izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs neaizsargā datoru pret kādu, kas to paņem: atslēga ceļo kopā ar to. Ieslēdz to tikai tik ilgi, cik tev tas nepieciešams.

## Parakstīšanas atslēgas

Visu ISO parakstu un Omarchy repozitorija paketes publiskā atslēga ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` arī to satur un tiks izmantota, lai nemanāmi ieviestu jebkurus iespējamos atjauninājumus.

Jebkura ISO laidiena parakstu vari atrast, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
