# Fonti

Omarchy visam izmanto vienu monospace fontu: terminālim, augšējai joslai un visam pārējam, kam tāds ir vajadzīgs. Pēc noklusējuma tas ir JetBrainsMono Nerd Font, izņemot instalāciju vienkāršotajā ķīniešu valodā, kas sāk ar Maple Mono CN (skatīt zemāk).

![Neovim, kurā redzams Ruby kods ar JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Mainiet to Omarchy izvēlnē sadaļā _Izskats > Fonts_ (`Super + Space`).

Sarakstā ir arī citi populāri programmēšanas fonti: Cascadia Mono (kā CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (kā BitstromWera), Iosevka un Maple Mono CN. Izvēlieties kādu, kura jums vēl nav, un Omarchy to lejupielādēs, pirms pārslēgsies uz to. Tie ir pieejami Nerd Font versijās, kas pievieno ikonu glifus, uz kuriem paļaujas augšējā josla un terminālis.

## Ķīniešu, japāņu un korejiešu

Ķīniešu, japāņu un korejiešu valodām ir daudz kopīgu rakstzīmju, taču dažas no tām tās zīmē atšķirīgi, tāpēc viena un tā pati rakstzīme vienam lasītājam izskatās pareiza, bet citam sveša. Izvēloties kādu no šīm valodām sadaļā _Iestatīšana > Reģions > Valoda_ vai tās ievades metodi, atbilstošās formas tiks iestatītas jūsu vietā.

Lai izvēlētos tās pats, terminālī palaidiet `omarchy font cjk` ar vienu no šiem argumentiem:

| Arguments | Formas |
| --- | --- |
| `jp` | Japāņu |
| `kr` | Korejiešu |
| `sc` | Vienkāršotā ķīniešu |
| `tc` | Tradicionālā ķīniešu (Taivāna) |
| `hk` | Tradicionālā ķīniešu (Honkonga) |
| `default` | Sistēmas izvēle, kas ir japāņu formas |

Divas lietas saglabā savas formas neatkarīgi no jūsu iestatījuma: teksts, kam tīmekļa lapa vai dokuments piešķir savu valodu, un visa darbvirsma, kamēr tās valoda ir viena no šīm trim.

Terminālim, kurā tiek rādīta ķīniešu valoda, izmantojiet Maple Mono CN. Tas pats zīmē Han rakstzīmes, katru tieši divu šūnu platumā, tajā pašā stilā kā tā latīņu burtus un ikonas. Omarchy, kas instalēta vienkāršotajā ķīniešu valodā, sāk ar to, un valodas maiņa vēlāk fontu nemaina.

Maple Mono CN Han rakstzīmes vienmēr zīmē kontinentālās Ķīnas formās. Tāpēc visur, kur tas ir jūsu monospace fonts, monospace Han teksts izskatās tā, kā to zīmē tas, un to nemaina ne iepriekš minētais formu iestatījums, ne lapas pašas valodas tags. Tie attiecas tikai uz pārējiem fontiem.
