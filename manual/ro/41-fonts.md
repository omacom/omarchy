# Fonturi

Omarchy folosește un singur font monospațiat pentru tot: terminalul, bara de sus și orice altceva care cere unul. Implicit, acesta este JetBrainsMono Nerd Font, cu excepția unei instalări în chineză simplificată, care pornește cu Maple Mono CN (vezi mai jos).

![Neovim afișând cod Ruby în JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Schimbă-l din _Appearance > Font_ în meniul Omarchy (`Super + Space`).

Instalează alte fonturi populare pentru programare din _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka și Maple Mono CN sunt toate la un clic distanță. Vin în versiunile lor Nerd Font, care adaugă glifele cu pictograme pe care se bazează bara de sus și terminalul. Instalarea unuia comută totodată întregul sistem la el, iar poți reveni oricând din _Appearance > Font_.

## Chineză, japoneză și coreeană

Chineza, japoneza și coreeana au multe caractere comune, dar unele dintre ele sunt desenate diferit, așa că același caracter arată corect pentru un cititor și străin pentru altul. Alegerea uneia dintre aceste limbi din _Setup > Region > Language_, sau a metodei ei de introducere, setează formele corespunzătoare pentru tine.

Ca să le alegi tu, rulează `omarchy font cjk` într-un terminal cu una dintre acestea:

| Argument | Forme |
| --- | --- |
| `jp` | Japoneză |
| `kr` | Coreeană |
| `sc` | Chineză simplificată |
| `tc` | Chineză tradițională (Taiwan) |
| `hk` | Chineză tradițională (Hong Kong) |
| `default` | Alegerea sistemului, care este formele japoneze |

Două lucruri își păstrează propriile forme indiferent ce setezi: textul pe care o pagină web sau un document îl marchează cu propria limbă și întregul desktop cât timp limba lui este una dintre aceste trei.

Pentru un terminal care afișează chineză, folosește Maple Mono CN. Desenează el însuși caracterele Han, fiecare cu lățimea exactă de două celule, în același stil ca literele sale latine și pictogramele sale. Omarchy instalat în chineză simplificată pornește cu el, iar schimbarea limbii ulterior nu schimbă fontul.

Maple Mono CN desenează întotdeauna caracterele Han în formele din China continentală. Așa că oriunde este fontul tău monospațiat, textul Han monospațiat arată în felul lui, iar nici setarea de forme de mai sus, nici eticheta de limbă a unei pagini nu schimbă asta. Acelea ajung doar la celelalte fonturi.
