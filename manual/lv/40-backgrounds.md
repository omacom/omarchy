# Foni

Katrai tēmai ir savs fonu komplekts. Nospiediet `Super + Ctrl + W`, lai izvēlētos kādu no pašreizējās tēmas foniem. Tēmai, kurai nav savu fonu, vienu fonu izveido no tās krāsām: Omarchy logotips tēmas akcenta krāsā uz tās fona krāsas.

## Savu fonu pievienošana

Papildu foni tiek glabāti atsevišķi katrai tēmai, tāpēc jūsu pievienotais fons būs redzams tikai ar to tēmu, kurai to pievienojāt. Lai pievienotu fonu:

1. Omarchy izvēlnē (`Super + Space`) dodieties uz _Appearance > Background > Install_. Tiks atvērta mape, kurā glabājas jūsu pašreizējās tēmas foni.
2. Nospiediet `Super + Shift + F`, lai palaistu vēl vienu failu pārvaldnieku, atrodiet savu fonu un pārkopējiet to.
3. Nospiediet `Super + Ctrl + W`, un tas būs iekļauts izvēlē.

Ja pievienojat savu fonu tēmai, kurai iepriekš nebija neviena fona, tas aizstāj uzzīmēto logotipa fonu.

Milzīgu lielisku atlasītu fonu kolekciju varat atrast [dharmx/walls](https://github.com/dharmx/walls).

## Video foni

Foni var būt ne tikai attēli, bet arī video. Ielieciet `mp4`, `m4v`, `mov`, `webm`, `mkv` vai `avi` failu tajā pašā mapē, un tas parādīsies līdzās attēliem.

Video atskaņo OWE tapešu dzinējs. Tas dekodē video vienu reizi visiem monitoriem, atskaņo tā skaņu caur noklusējuma audio izvadi un aptur atskaņošanu ikreiz, kad to nekas nevar redzēt. Video fons joprojām patērē daudz vairāk enerģijas nekā nekustīgs fons.

Bloķēšanas ekrānā tiek rādīts video fona nekustīgs kadrs, tāpat kā tajā tiek rādīts animēta GIF nekustīgs kadrs.

## Ievadi un cilpas

Tēma nekustīgam fonam var piešķirt divu veidu pavadošos video. Neviens no tiem netiek rādīts fonu izvēlnē.

| | Ievads | Cilpa |
| --- | --- | --- |
| Kas tas ir | Īss video, kas tiek atskaņots vienu reizi un pēc tam atgriežas pie nekustīgā attēla | Klusa tā paša attēla versija, kas nepārtraukti kustas un tiek rādīta nekustīgā attēla vietā |
| Fails fonam `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kad tas tiek atskaņots | Sāknēšanas laikā, pārslēdzoties uz tēmu ar atlasītu šo fonu un izvēloties šo fonu. Nevis atsvaidzinot tēmu. | Visu laiku pēc ievada, ja tāds ir. Darbojoties ar akumulatoru, tā vietā tiek rādīts nekustīgais attēls, un cilpa atgriežas, tiklīdz pievienojat ierīci strāvai. |

Izvēloties _Appearance > Animations Off_, tiek izslēgti gan ievadi, gan cilpas, un Omarchy virtuālajā mašīnā to pēc noklusējuma arī dara. Lai izslēgtu tikai ievadus, palaidiet `omarchy theme bg intro toggle`.
