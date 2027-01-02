# Šriftai

Omarchy viskam naudoja vieną fiksuoto pločio šriftą: terminalui, viršutinei juostai ir viskam kitam, kam tokio reikia. Iš karto po įdiegimo tai yra JetBrainsMono Nerd Font, išskyrus diegimą supaprastinta kinų kalba, kuris prasideda nuo Maple Mono CN (žr. toliau).

![Neovim, rodantis Ruby kodą JetBrainsMono Nerd Font šriftu](images/fonts-jetbrainsmono.webp)

Pakeiskite jį Omarchy meniu (`Super + Space`) skiltyje _Išvaizda > Šriftas_.

Sąraše taip pat yra kitų populiarių programavimo šriftų: Cascadia Mono (kaip CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (kaip BitstromWera), Iosevka ir Maple Mono CN. Pasirinkite tokį, kurio dar neturite, ir Omarchy jį atsisiųs prieš perjungdama į jį. Jie pateikiami Nerd Font versijomis, kurios prideda piktogramų glifus, kuriais remiasi viršutinė juosta ir terminalas.

## Kinų, japonų ir korėjiečių kalbos

Kinų, japonų ir korėjiečių kalbos turi daug bendrų rašmenų, bet kai kuriuos iš jų piešia skirtingai, todėl tas pats rašmuo vienam skaitytojui atrodo tinkamas, o kitam – svetimas. Pasirinkus vieną iš šių kalbų skiltyje _Sąranka > Regionas > Kalba_ arba jos įvesties metodą, atitinkamos formos nustatomos už jus.

Norėdami pasirinkti patys, terminale paleiskite `omarchy font cjk` su vienu iš šių:

| Argumentas | Formos |
| --- | --- |
| `jp` | Japonų |
| `kr` | Korėjiečių |
| `sc` | Supaprastinta kinų |
| `tc` | Tradicinė kinų (Taivanas) |
| `hk` | Tradicinė kinų (Honkongas) |
| `default` | Sistemos pasirinkimas, tai yra japonų formos |

Du dalykai išlaiko savo formas, kad ir ką nustatytumėte: tekstas, kurį tinklalapis ar dokumentas pažymi savo kalba, ir visas darbalaukis, kol jo kalba yra viena iš šių trijų.

Terminalui, kuris rodo kinų kalbą, naudokite Maple Mono CN. Jis pats piešia Han rašmenis, kiekvieną tiksliai dviejų langelių pločio, tuo pačiu stiliumi kaip ir jo lotyniškas raides bei piktogramas. Omarchy, įdiegta supaprastinta kinų kalba, prasideda nuo jo, o kalbos pakeitimas vėliau šrifto nepakeičia.

Maple Mono CN visada piešia Han rašmenis žemyninės Kinijos formomis. Taigi visur, kur jis yra jūsų fiksuoto pločio šriftas, fiksuoto pločio Han tekstas atrodo jo būdu, ir to nepakeičia nei pirmiau nurodytas formų nustatymas, nei paties puslapio kalbos žyma. Jos veikia tik kitus šriftus.
