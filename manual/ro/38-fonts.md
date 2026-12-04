# Fonturi

Omarchy folosește JetBrainsMono Nerd Font ca font atât pentru terminal, cât și pentru sistem, în mod implicit, cu excepția unei instalări în chineza simplificată, care pornește cu Maple Mono CN (vezi mai jos).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Poți schimba asta prin meniul _Aspect > Font_ din meniul Omarchy (`Super + Space`). Asta setează fontul monospace peste tot: în terminal, în bară și în orice altceva îl cere.

Poți instala alte fonturi de programare populare prin _Instalare > Stil > Font_ în meniul Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka și Maple Mono CN sunt toate la un clic distanță, în versiunile lor Nerd Font, astfel încât glifele din bară și din terminal să funcționeze în continuare. Instalarea unuia comută și întregul sistem pe el și poți reveni oricând din _Aspect > Font_.

## Chineza, japoneza și coreeana

Chineza, japoneza și coreeana împart multe caractere, dar pe unele le desenează diferit, așa că același caracter îi pare corect unui cititor și străin altuia. Alegerea uneia dintre aceste limbi în _Configurare > Regiune > Limbă_, sau a metodei sale de introducere, setează formele corespunzătoare. Pentru a le alege singur, rulează `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) sau `hk` (Hong Kong) într-un terminal; `omarchy font cjk default` revine la alegerea sistemului, care este formele japoneze. Textul pe care o pagină web sau un document îl marchează cu propria limbă și întregul desktop cât timp este în una dintre aceste limbi păstrează formele acelei limbi.

Pentru un terminal care afișează chineză, Maple Mono CN desenează singur caracterele Han, fiecare lat de exact două celule, în același stil ca literele sale latine și pictogramele sale. Omarchy instalat în chineza simplificată pornește cu el; schimbarea limbii ulterior nu schimbă fontul. Pentru că desenează singur Han, în formele din China continentală, setarea de forme de mai sus și limba cu care o pagină sau un document își marchează textul ajung doar la fonturile de rezervă: oriunde Maple Mono este fontul monospace, Han în textul monospace este desenat în felul său.
