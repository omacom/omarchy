# Fonti

Omarchy visam izmanto vienu vienplatuma fontu: terminālim, augšējai joslai un visam pārējam, kam tāds nepieciešams. Pēc noklusējuma tas ir JetBrainsMono Nerd Font, izņemot instalāciju vienkāršotajā ķīniešu valodā, kas sāk ar Maple Mono CN (skatīt zemāk).

![Neovim, kurā redzams Ruby kods ar JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Maini to sadaļā _Izskats > Fonts_ Omarchy izvēlnē (`Super + Space`).

Instalē citus populārus programmēšanas fontus sadaļā _Izskats > Fonts > Instalēt_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka un Maple Mono CN ir pieejami ar vienu klikšķi. Tie pieejami savās Nerd Font versijās, kas pievieno ikonu glifus, uz kuriem paļaujas augšējā josla un terminālis. Kāda no tiem instalēšana arī pārslēdz visu sistēmu uz to, un tu jebkurā laikā vari pārslēgties atpakaļ sadaļā _Izskats > Fonts_.

## Ķīniešu, japāņu un korejiešu valoda

Ķīniešu, japāņu un korejiešu valodām ir daudz kopīgu rakstzīmju, bet dažas no tām tās zīmē atšķirīgi, tāpēc viena un tā pati rakstzīme vienam lasītājam izskatās pareizi, bet citam — sveši. Izvēloties kādu no šīm valodām sadaļā _Iestatīšana > Reģions > Valoda_ vai tās ievades metodi, atbilstošās formas tiks iestatītas tavā vietā.

Lai izvēlētos tās pats, terminālī palaid `omarchy font cjk` ar vienu no šiem argumentiem:

| Arguments | Formas |
| --- | --- |
| `jp` | Japāņu |
| `kr` | Korejiešu |
| `sc` | Vienkāršotā ķīniešu |
| `tc` | Tradicionālā ķīniešu (Taivāna) |
| `hk` | Tradicionālā ķīniešu (Honkonga) |
| `default` | Sistēmas izvēle, kas ir japāņu formas |

Divi gadījumi saglabā savas formas neatkarīgi no tā, ko iestati: teksts, ko tīmekļa lapa vai dokuments atzīmē ar savu valodu, un visa darbvirsma, kamēr tās valoda ir viena no šīm trim.

Terminālim, kas rāda ķīniešu valodu, izmanto Maple Mono CN. Tas pats zīmē Han rakstzīmes, katru tieši divu šūnu platumā, tādā pašā stilā kā tā latīņu burtus un ikonas. Omarchy, kas instalēta vienkāršotajā ķīniešu valodā, sāk ar to, un valodas maiņa vēlāk fontu nemaina.

Maple Mono CN Han rakstzīmes vienmēr zīmē kontinentālās Ķīnas formās. Tāpēc visur, kur tas ir tavs vienplatuma fonts, vienplatuma Han teksts izskatās pēc tā, un to nemaina ne iepriekš minētais formu iestatījums, ne lapas pašas valodas atzīme. Tie ietekmē tikai pārējos fontus.
