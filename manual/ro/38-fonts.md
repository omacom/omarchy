# Fonturi

Omarchy folosește JetBrainsMono Nerd Font ca font atât pentru terminal, cât și pentru sistem, în mod implicit, cu excepția unei instalări pentru China continentală (regiunea `cn`), care începe cu Maple Mono CN (vezi mai jos).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Poți schimba acest lucru din meniul _Aspect > Font_ din meniul Omarchy (`Super + Space`). Asta setează fontul monospațiat peste tot: în terminal, în bară și în orice altceva îl cere.

Poți instala alte fonturi de programare populare prin _Instalare > Stil > Font_ din meniul Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka și Maple Mono CN sunt toate la un clic distanță, în versiunile lor Nerd Font, astfel încât glifele din bară și din terminal să funcționeze în continuare. Instalarea unuia comută și întregul sistem la el, iar tu poți reveni oricând din _Aspect > Font_.

## Chineză, japoneză și coreeană

Chineza, japoneza și coreeana împart multe caractere, dar pe unele le desenează diferit, așa că același caracter îi pare corect unui cititor și străin altuia. Alegerea uneia dintre aceste limbi în _Configurare > Regiune > Limbă_, sau a metodei ei de introducere, setează formele corespunzătoare. Ca să le alegi tu însuți, rulează `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) sau `hk` (Hong Kong) într-un terminal; `omarchy font cjk default` revine la alegerea sistemului, care înseamnă formele japoneze. Textul pe care o pagină web sau un document îl marchează cu propria limbă, și întregul desktop cât timp este într-una dintre aceste limbi, păstrează formele acelei limbi.

Pentru un terminal care afișează chineză, Maple Mono CN desenează singur caracterele Han, fiecare cu lățimea de exact două celule, în același stil ca literele sale latine și pictogramele. O instalare pentru China continentală începe cu el. Deoarece desenează singur caracterele Han, în formele Chinei continentale, setarea formelor de mai sus și limba cu care o pagină sau un document își etichetează textul ajung doar la fonturile de rezervă: oriunde Maple Mono este fontul monospațiat, caracterele Han din textul monospațiat sunt desenate în felul său.
