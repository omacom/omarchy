# Fonti

Omarchy visam izmanto vienu monospace fontu: terminālim, augšējai joslai un visam pārējam, kam tāds vajadzīgs. Pēc noklusējuma tas ir JetBrainsMono Nerd Font, izņemot instalācijā vienkāršotajā ķīniešu valodā, kas sāk ar Maple Mono CN (skatiet tālāk).

![Neovim, kurā redzams Ruby kods ar JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Mainiet to Omarchy izvēlnes sadaļā _Izskats > Fonts_ (`Super + Space`).

Instalējiet citus populārus programmēšanas fontus sadaļā _Instalēt > Stils > Fonts_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka un Maple Mono CN ir tikai viena klikšķa attālumā. Tie ir pieejami Nerd Font versijās, kas pievieno ikonu glifus, uz kuriem paļaujas augšējā josla un terminālis. Kāda no tiem instalēšana arī pārslēdz visu sistēmu uz to, un jebkurā laikā varat pārslēgties atpakaļ sadaļā _Izskats > Fonts_.

## Ķīniešu, japāņu un korejiešu valoda

Ķīniešu, japāņu un korejiešu valodām ir daudz kopīgu rakstzīmju, taču dažas no tām tās zīmē atšķirīgi, tāpēc viena un tā pati rakstzīme vienam lasītājam izskatās pareizi, bet citam — sveši. Ja sadaļā _Iestatīšana > Reģions > Valoda_ izvēlaties kādu no šīm valodām vai tās ievades metodi, jums tiek iestatītas atbilstošās formas.

Lai tās izvēlētos paši, terminālī palaidiet `omarchy font cjk` ar kādu no šiem argumentiem:

| Arguments | Formas |
| --- | --- |
| `jp` | Japāņu |
| `kr` | Korejiešu |
| `sc` | Vienkāršotā ķīniešu |
| `tc` | Tradicionālā ķīniešu (Taivāna) |
| `hk` | Tradicionālā ķīniešu (Honkonga) |
| `default` | Sistēmas izvēle, kas ir japāņu formas |

Divas lietas saglabā savas formas neatkarīgi no tā, ko iestatāt: teksts, ko tīmekļa lapa vai dokuments atzīmē ar savu valodu, un visa darbvirsma, kamēr tās valoda ir kāda no šīm trim.

Terminālim, kurā tiek rādīts ķīniešu teksts, izmantojiet Maple Mono CN. Tas pats zīmē Haņ rakstzīmes — katru tieši divu šūnu platumā — tādā pašā stilā kā tā latīņu burtus un ikonas. Omarchy, kas instalēta vienkāršotajā ķīniešu valodā, sāk ar to, un valodas maiņa vēlāk fontu nemaina.

Maple Mono CN Haņ rakstzīmes vienmēr zīmē kontinentālās Ķīnas formās. Tāpēc visur, kur tas ir jūsu monospace fonts, monospace Haņ teksts izskatās pēc tā, un to nemaina ne iepriekš minētais formu iestatījums, ne lapas pašas valodas atzīme. Tie ietekmē tikai pārējos fontus.
