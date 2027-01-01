# Caratteri

Omarchy usa un unico carattere monospaziato per tutto: il terminale, la barra superiore e qualsiasi altra cosa ne richieda uno. Di serie è JetBrainsMono Nerd Font, tranne nelle installazioni in cinese semplificato, che partono con Maple Mono CN (vedi sotto).

![Neovim che mostra codice Ruby in JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Cambialo in _Aspetto > Carattere_ nel menu di Omarchy (`Super + Space`).

L'elenco include anche altri popolari caratteri per la programmazione: Cascadia Mono (come CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (come BitstromWera), Iosevka e Maple Mono CN. Scegline uno che non hai ancora e Omarchy lo scaricherà prima di attivarlo. Arrivano nelle loro versioni Nerd Font, che aggiungono i glifi delle icone su cui fanno affidamento la barra superiore e il terminale.

## Cinese, giapponese e coreano

Cinese, giapponese e coreano condividono molti caratteri, ma alcuni li disegnano in modo diverso, perciò lo stesso carattere sembra giusto a un lettore ed estraneo a un altro. Scegliendo una di queste lingue in _Configurazione > Regione > Lingua_, oppure il suo metodo di inserimento, vengono impostate per te le forme corrispondenti.

Per sceglierle tu stesso, esegui `omarchy font cjk` in un terminale con uno di questi:

| Argomento | Forme |
| --- | --- |
| `jp` | Giapponese |
| `kr` | Coreano |
| `sc` | Cinese semplificato |
| `tc` | Cinese tradizionale (Taiwan) |
| `hk` | Cinese tradizionale (Hong Kong) |
| `default` | La scelta del sistema, ovvero le forme giapponesi |

Due cose mantengono le proprie forme qualunque cosa tu imposti: il testo che una pagina web o un documento contrassegna con la propria lingua, e l'intero desktop finché la sua lingua è una di queste tre.

Per un terminale che mostra il cinese, usa Maple Mono CN. Disegna da sé i caratteri Han, ciascuno largo esattamente due celle, nello stesso stile delle sue lettere latine e delle sue icone. Omarchy installato in cinese semplificato parte con questo carattere, e cambiare lingua in seguito non cambia il carattere.

Maple Mono CN disegna sempre i caratteri Han nelle forme della Cina continentale. Perciò, ovunque sia il tuo carattere monospaziato, il testo Han monospaziato ha il suo aspetto, e non lo cambiano né l'impostazione delle forme qui sopra né il tag di lingua proprio di una pagina. Quelli influiscono solo sugli altri caratteri.
