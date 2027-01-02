# Fonturi

Omarchy folosește un singur font monospațiat pentru tot: terminalul, bara de sus și orice altceva cere unul. Din fabrică, acesta este JetBrainsMono Nerd Font, cu excepția unei instalări în chineză simplificată, care pornește cu Maple Mono CN (vezi mai jos).

![Neovim afișând cod Ruby în JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Îl schimbi din _Aspect > Font_ în meniul Omarchy (`Super + Space`).

Lista include și alte fonturi populare pentru programare: Cascadia Mono (ca CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (ca BitstromWera), Iosevka și Maple Mono CN. Alege unul pe care nu îl ai încă, iar Omarchy îl descarcă înainte să treacă la el. Vin în versiunile lor Nerd Font, care adaugă glifele cu pictograme pe care se bazează bara de sus și terminalul.

## Chineză, japoneză și coreeană

Chineza, japoneza și coreeana au multe caractere comune, dar pe unele le desenează diferit, așa că același caracter îi pare corect unui cititor și străin altuia. Dacă alegi una dintre aceste limbi din _Configurare > Regiune > Limbă_ sau metoda ei de introducere, formele potrivite se setează pentru tine.

Ca să le alegi singur, rulează `omarchy font cjk` într-un terminal cu unul dintre acestea:

| Argument | Forme |
| --- | --- |
| `jp` | Japoneză |
| `kr` | Coreeană |
| `sc` | Chineză simplificată |
| `tc` | Chineză tradițională (Taiwan) |
| `hk` | Chineză tradițională (Hong Kong) |
| `default` | Alegerea sistemului, care înseamnă formele japoneze |

Două lucruri își păstrează propriile forme indiferent ce setezi: textul pe care o pagină web sau un document îl marchează cu propria limbă și întregul desktop cât timp limba lui este una dintre aceste trei.

Pentru un terminal care afișează chineză, folosește Maple Mono CN. Își desenează singur caracterele Han, fiecare lat de exact două celule, în același stil ca literele latine și pictogramele sale. Omarchy instalat în chineză simplificată pornește cu el, iar schimbarea limbii ulterior nu schimbă fontul.

Maple Mono CN desenează întotdeauna caracterele Han în formele din China continentală. Așa că oriunde este fontul tău monospațiat, textul Han monospațiat arată în felul lui, iar nici setarea formelor de mai sus, nici eticheta de limbă proprie a unei pagini nu schimbă asta. Acelea ajung doar la celelalte fonturi.
