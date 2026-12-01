# Drošība

Omarchy drošību uztver ārkārtīgi nopietni. Šai ir jābūt operētājsistēmai, ko vari izmantot _Reāla darba_ veikšanai _Reālajā pasaulē_. Kur klēpjdatora pazaudēšana nevar pārvērsties drošības ārkārtas situācijā. Lūk, ko mēs darām:

1. *Pilna diska šifrēšana vienmēr ir ieslēgta*: Tas ir vissvarīgākais solis tavu datu fiziskajai aizsardzībai. Ja tavs dators tiek pazaudēts vai nozagts, dati ir pilnībā šifrēti, izmantojot standarta LUKS (Linux Unified Key Setup).
2. *Ugunsmūris pēc noklusējuma ir iespējots*: Visa ienākošā datplūsma pēc noklusējuma ir bloķēta, ar dažiem izņēmumiem: ports 53317 [LocalSend](https://localsend.org/) vajadzībām; DNS pieprasījumi datora paša pārveidotājam Docker tilta adresē (172.17.0.1), kas tiek pieņemti no privāto adrešu diapazoniem, ko Docker piešķir saviem konteineriem; un multiraides DNS (ports 5353), kas ļauj printeriem un citām ierīcēm tavā tīklā atrast vienai otru un arī paziņo tur tava datora nosaukumu. Papildus tiem ugunsmūris saglabā UFW standarta atļaujas ping, adreses iegūšanai no maršrutētāja (DHCP) un UPnP atklāšanai. Pat ssh ir izslēgts, līdz tu to ieslēdz sadaļā _Iestatīšana > Drošība > SSHD_, kas autorizē tavu SSH atslēgu, izslēdz pieteikšanos ar paroli un tikai tad atver 22. portu (ar ātruma ierobežojumu pret brutāla spēka uzbrukumiem). Mēs pat ierobežojam Docker piekļuvi, izmantojot [ufw-docker](https://github.com/chaifeng/ufw-docker) iestatījumu, lai novērstu tavu konteineru nejaušu atklāšanu pasaulei.
3. *Arch vienmēr ir jaunākie atjauninājumi*: Arch, pamatā esošā distributīva, uz kuras balstīta Omarchy, ir distributīva ar nepārtrauktiem atjauninājumiem. Tas nozīmē, ka jebkura drošības ievainojamība, kas tiek atklāta un izlabota jebkurā pakotnē, ātri kļūst pieejama instalēšanai, izmantojot `omarchy-update`. Tādā veidā tu vienmēr izmanto jaunākās, visdrošākās visa versijas.
4. *Omarchy uztur savas pakotnes un spoguli*: Omarchy pēc noklusējuma paļaujas tikai uz pakotnēm no Arch paša core/extra/multilib repozitorijiem (ARM iekārtās — Arch Linux ARM) un sava Omarchy Package Repository. Tu vari instalēt programmatūru tieši no AUR, bet bāzes instalācija to nedara — tikai daži neobligāti instalējumi, piemēram, trešo pušu pārlūkprogrammas, izmanto AUR.
5. *Cloudflare mūs aizsargā pret DDoS*: Omarchy izplatīšanas infrastruktūra — ISO, Omarchy pakotnes, Arch spogulis — ir aizsargāta aiz Cloudflare iespaidīgā DDoS vairoga un tiek viesota viņu CDN. Tas nodrošina lielisku pieejamību.

## Paroļu mainīšana

Šifrētā instalācijā tev ir divas paroles: viena, kas sāknēšanas laikā atbloķē disku, un otra, ar kuru tu piesakies un izmanto `sudo`. Iestatīšana padara tās vienādas. _Atjaunināšana > Parole_ Omarchy izvēlnē maina abas vienlaikus, tāpēc tās paliek vienādas: tā prasa pašreizējo diska paroli, pēc tam jauno, nomaina diska paroli un pēc tam iestata tavu pieteikšanās paroli tai atbilstošu. Bez diska šifrēšanas tā nomaina tikai tavu pieteikšanās paroli. Ja maiņa tiek pārtraukta, palaid _Atjaunināšana > Parole_ vēlreiz: tā prasīs paroli, kas tagad atbloķē disku, pabeigs maiņu un iestatīs tavu pieteikšanās paroli atbilstoši tai. Lai mainītu cita šifrēta diska paroli, terminālī palaid `omarchy-drive-password`.

## Jau lietotas iekārtas nodošana citam

Ja tu nodod savu iekārtu kādam citam, tev tā nav jāpārinstalē. Omarchy izvēlnē palaid _Noņemšana > Rūpnīcas atiestatīšana_, ieraksti `reset` apstiprināšanai, ievadi diska šifrēšanas paroli, ja tā tiek prasīta, un pārstartē. Tas izdzēš katru lietotāja kontu un visu, kas atrodas `/home`, atmet visas pakotnes un sistēmas izmaiņas, ko esi veicis kopš instalēšanas, un notīra iekārtas identitāti — tīkla savienojumus, resursdatora atslēgas un visu pārējo. Pēc tam parādās iestatīšanas vednis no pirmās sāknēšanas, gatavs jaunajam īpašniekam ievadīt savu vārdu un paroli, kas arī atbloķē disku, ja tas ir šifrēts.

Tas darbojas, atjaunojot bāzes momentuzņēmumu, ko uzņem instalētājs, tāpēc tas ir pieejams tikai iekārtās, kas instalētas no Omarchy ISO. Un diskā, kas instalēts bez šifrēšanas, kā to atļāva vecāki instalētāji, atiestatīšana ir dzēšana, nevis droša dzēšana, tāpēc, ja dati bija sensitīvi, tā vietā veic svaigu instalēšanu.

## sudo bez paroles

Dažreiz tu vēlies, lai `sudo` pārstātu prasīt, visbiežāk tad, kad AI aģents tavā vietā veic garu sistēmas darba posmu. _Iestatīšana > Drošība > sudo bez paroles_ jautā, cik ilgi atļaut piekļuvi: **15 minūtes**, **1 stunda**, **1 diena** vai **Pastāvīgi**. Kamēr piekļuve ir aktīva, blakus pārējiem izvēlnes joslas rādītājiem parādās sarkana brīdinājuma ikona. Noklikšķini uz tās vai palaid komandu vēlreiz, lai izslēgtu piekļuvi. Tu vari arī norādīt savu minūšu skaitu (no 1 līdz 1440), izmantojot `omarchy-sudo-passwordless 30`, vai izmantot `omarchy-sudo-passwordless permanent`.

Piekļuve ar laika ierobežojumu automātiski beidzas, tostarp tūlīt pēc atsākšanas no miega režīma, kas šķērsoja termiņu. Datora restartēšana to izbeidz agrāk. Pastāvīga piekļuve saglabājas pēc pārstartēšanas un paliek iespējota, līdz tu to atspējo.

Omarchy iestatījumu pakotnes atjaunināšana vai noņemšana izbeidz jebkuru pagaidu piešķiršanu, pirms mainās tās termiņa beigu atbalsts. Ja komanda ziņo par autorizācijas vai tīrīšanas kļūdu, novērs to, pirms mēģini iespējot citu piešķiršanu; kļūda nenozīmē, ka piekļuve bez paroles ir neaktīva.

Skaidri apzinies šo: kamēr tas ir ieslēgts, jebkas, kas darbojas ar tavu lietotāju, var darīt jebko kā root, netiekot prasīts. Tieši tas ir mērķis, un tieši tas ir arī risks.

## Pieteikšanās bez paroles

Dažām iekārtām jāsākas, kad tur nav neviena, kas ievadītu diska paroli: attāla iekārta, mājas serveris vai iekārta, ko esi nodevis aģentam. _Iestatīšana > Drošība > Pieteikšanās bez paroles_ ievieto atslēgu, kas atbloķē disku, sāknēšanas attēlā, tāpēc iekārta sāknējas tieši tavā darbvirsmā **Nākamajai sāknēšanai**, **Nākamajām 3 sāknēšanām** vai **Vienmēr**. Arī pamostoties no miega režīma, tā pārstāj prasīt tavu paroli. Palaid to vēlreiz, lai izslēgtu, kas noņem atslēgu no diska.

Kamēr tas ir ieslēgts, šifrēšana vairs neaizsargā iekārtu pret kādu, kurš to paņem: atslēga ceļo tai līdz. Ieslēdz to tikai tik ilgi, cik tev tas nepieciešams.

## Parakstīšanas atslēgas

Publiskā atslēga visiem ISO parakstiem un Omarchy repozitorija pakotnēm ir `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([pārbaudīt vietnē openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakotnē `omarchy/omarchy-keyring` tā arī ir iekļauta, un tā tiks izmantota, lai nemanāmi ieviestu jebkādus iespējamos atjauninājumus.

Tu vari atrast parakstu jebkuram ISO laidienam, pievienojot tā URL `.sig`, piemēram, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
