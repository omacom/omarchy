# Caratteri

Omarchy usa JetBrainsMono Nerd Font come carattere sia del terminale che di sistema per impostazione predefinita, tranne su un'installazione per la Cina continentale (la regione `cn`), che parte con Maple Mono CN (vedi sotto).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Puoi cambiarlo dal menu _Aspetto > Carattere_ nel menu di Omarchy (`Super + Space`). Questo imposta il carattere monospaziato ovunque: nel terminale, nella barra e in qualsiasi altra cosa lo richieda.

Puoi installare altri popolari caratteri per la programmazione tramite _Installa > Stile > Carattere_ nel menu di Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN sono tutti a un clic di distanza, nelle loro versioni Nerd Font così che i glifi nella barra e nel terminale continuino a funzionare. Installarne uno imposta anche l'intero sistema su di esso, e puoi tornare indietro in qualsiasi momento in _Aspetto > Carattere_.

## Cinese, giapponese e coreano

Cinese, giapponese e coreano condividono molti caratteri ma ne disegnano alcuni in modo diverso, quindi lo stesso carattere sembra giusto a un lettore ed estraneo a un altro. Scegliere una di queste lingue in _Configurazione > Regione > Lingua_, o il suo metodo di inserimento, imposta le forme corrispondenti. Per sceglierle tu stesso, esegui `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), o `hk` (Hong Kong) in un terminale; `omarchy font cjk default` torna alla scelta del sistema, che sono le forme giapponesi. Il testo che una pagina web o un documento contrassegna con la propria lingua, e l'intero desktop mentre è in una di queste lingue, mantiene le forme di quella lingua.

Per un terminale che mostra il cinese, Maple Mono CN disegna da sé i caratteri Han, ciascuno largo esattamente due celle, nello stesso stile delle sue lettere latine e icone. Un'installazione per la Cina continentale parte con esso. Poiché disegna gli Han da sé, nelle forme della Cina continentale, l'impostazione delle forme qui sopra, e la lingua con cui una pagina o un documento etichetta il suo testo, raggiungono solo i caratteri di riserva: ovunque Maple Mono è il carattere monospaziato, gli Han nel testo monospaziato sono disegnati a modo suo.
