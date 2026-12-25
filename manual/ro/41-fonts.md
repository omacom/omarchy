# Fonturi

Omarchy folosește un singur font monospace pentru tot: terminalul, bara de sus și orice altceva care cere unul. Implicit, acesta este JetBrainsMono Nerd Font, cu excepția unei instalări în chineză simplificată, care pornește cu Maple Mono CN (vezi mai jos).

![Neovim afișând cod Ruby în JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Schimbă-l din _Aspect > Font_ în meniul Omarchy (`Super + Space`).

Instalează alte fonturi populare pentru programare prin _Aspect > Font > Instalare_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka și Maple Mono CN sunt toate la un clic distanță. Vin în versiunile lor Nerd Font, care adaugă glifele cu pictograme de care depind bara de sus și terminalul. Instalarea unuia comută, de asemenea, întregul sistem la acesta și poți reveni oricând din _Aspect > Font_.

## Chineză, japoneză și coreeană

Chineza, japoneza și coreeana împart multe caractere, dar pe unele dintre ele le desenează diferit, așa că același caracter îi pare corect unui cititor și străin altuia. Alegerea uneia dintre aceste limbi din _Configurare > Regiune > Limbă_, sau a metodei sale de introducere, setează formele potrivite pentru tine.

Ca să le alegi manual, rulează `omarchy font cjk` într-un terminal cu unul dintre următoarele:

| Argument | Forme |
| --- | --- |
| `jp` | Japoneze |
| `kr` | Coreene |
| `sc` | Chineze simplificate |
| `tc` | Chineze tradiționale (Taiwan) |
| `hk` | Chineze tradiționale (Hong Kong) |
| `default` | Alegerea sistemului, adică formele japoneze |

Două lucruri își păstrează formele proprii indiferent de ce setezi: textul pe care o pagină web sau un document îl marchează cu limba sa proprie și întregul desktop cât timp limba acestuia este una dintre aceste trei.

Pentru un terminal care afișează limba chineză, folosește Maple Mono CN. Acesta desenează singur caracterele Han, fiecare având exact două celule lățime, în același stil ca literele sale latine și pictogramele sale. Omarchy instalat în chineză simplificată pornește cu acesta, iar schimbarea ulterioară a limbii nu modifică fontul.

Maple Mono CN desenează întotdeauna caracterele Han în formele din China continentală. Prin urmare, oriunde este fontul tău monospace, textul Han monospace arată în felul său, iar acest lucru nu este schimbat nici de setarea formelor de mai sus, nici de eticheta de limbă proprie a unei pagini. Acestea afectează doar celelalte fonturi.
