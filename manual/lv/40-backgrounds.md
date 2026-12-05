# Foni

Katrai tēmai ir savs fonu komplekts. Nospied `Super + Ctrl + W`, lai izvēlētos kādu no pašreizējās tēmas foniem. Tēma, kurai nav savu fonu, saņem vienu, kas uzzīmēts no tās krāsām: Omarchy logotips tēmas akcenta krāsā uz tās fona krāsas.

## Savu fonu pievienošana

Papildu foni tiek glabāti atsevišķi katrai tēmai, tāpēc pievienotais fons parādīsies tikai ar to tēmu, kurai to pievienoji. Lai pievienotu fonu:

1. Omarchy izvēlnē (`Super + Space`) ej uz _Install > Style > Background_. Tiks atvērta mape, kurā glabājas pašreizējās tēmas foni.
2. Nospied `Super + Shift + F`, lai palaistu vēl vienu failu pārvaldnieku, atrodi savu fonu un pārkopē to.
3. Nospied `Super + Ctrl + W`, un tas būs iekļauts izvēlē.

Ja pievieno savu fonu tēmai, kurai tādu nebija, tas aizstāj uzzīmēto logotipa fonu.

Milzīgu foršu, atlasītu fonu kolekciju vari atrast [dharmx/walls](https://github.com/dharmx/walls).

## Video foni

Foni var būt arī video, ne tikai nekustīgi attēli. Iemet `mp4`, `m4v`, `mov`, `webm`, `mkv` vai `avi` failu tajā pašā mapē, un tas parādīsies līdzās attēliem.

Video atskaņo OWE fona attēlu dzinējs. Tas dekodē video vienreiz visiem monitoriem, atskaņo tā skaņu caur noklusējuma audio izvadi un aptur atskaņošanu ikreiz, kad to nekas nevar redzēt. Video fons joprojām patērē daudz vairāk enerģijas nekā nekustīgs fons.

Bloķēšanas ekrāns rāda nekustīgu kadru no video fona, tāpat kā tas rāda nekustīgu kadru no animēta GIF.

## Ievadi un cilpas

Tēma nekustīgam fonam var piešķirt divu veidu pavadošos video. Neviens no tiem neparādās fonu izvēlē.

| | Ievads | Cilpa |
| --- | --- | --- |
| Kas tas ir | Īss video, kas tiek atskaņots vienreiz, pēc tam atgriežas pie nekustīgā attēla | Klusa tā paša attēla versija, kas turpina kustēties un tiek rādīta nekustīgā attēla vietā |
| Fails priekš `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kad tas tiek atskaņots | Sāknējot, pārslēdzoties uz tēmu ar izvēlētu šo fonu un izvēloties šo fonu. Nevis atsvaidzinot tēmu. | Visu laiku, pēc ievada, ja tāds ir. Ar akumulatoru tā vietā tiek rādīts nekustīgais attēls, un cilpa atgriežas, tiklīdz pieslēdzies pie strāvas. |

Izvēloties _Appearance > Animations Off_, tiek izslēgti gan ievadi, gan cilpas, un Omarchy to pēc noklusējuma dara virtuālajā mašīnā. Lai izslēgtu tikai ievadus, palaid `omarchy theme bg intro toggle`.
