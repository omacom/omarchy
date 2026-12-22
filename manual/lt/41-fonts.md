# Šriftai

Omarchy viskam naudoja vieną vienodo pločio šriftą: terminalui, viršutinei juostai ir viskam kitam, kam jo reikia. Iš karto po įdiegimo tai yra JetBrainsMono Nerd Font, išskyrus diegimą supaprastinta kinų kalba, kuris pradedamas su Maple Mono CN (žr. toliau).

![Neovim su Ruby kodu, rodomu JetBrainsMono Nerd Font šriftu](images/fonts-jetbrainsmono.webp)

Pakeiskite jį Omarchy meniu (`Super + Space`) skiltyje _Išvaizda > Šriftas_.

Kitus populiarius programavimo šriftus įdiekite per _Įdiegti > Stilius > Šriftas_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ir Maple Mono CN — visi pasiekiami vienu spustelėjimu. Jie pateikiami Nerd Font versijomis, kurios prideda piktogramų glifus, kuriais remiasi viršutinė juosta ir terminalas. Įdiegus vieną iš jų, visa sistema perjungiama į jį, o bet kada galite sugrįžti atgal per _Išvaizda > Šriftas_.

## Kinų, japonų ir korėjiečių kalbos

Kinų, japonų ir korėjiečių kalbos turi daug bendrų rašmenų, tačiau kai kuriuos jų piešia skirtingai, todėl tas pats rašmuo vienam skaitytojui atrodo teisingai, o kitam — svetimai. Pasirinkus vieną iš šių kalbų per _Sąranka > Regionas > Kalba_ arba jos įvesties metodą, atitinkamos formos nustatomos už jus.

Norėdami pasirinkti patys, terminale paleiskite `omarchy font cjk` su vienu iš šių argumentų:

| Argumentas | Formos |
| --- | --- |
| `jp` | Japonų |
| `kr` | Korėjiečių |
| `sc` | Supaprastintos kinų |
| `tc` | Tradicinės kinų (Taivanas) |
| `hk` | Tradicinės kinų (Honkongas) |
| `default` | Sistemos pasirinkimas, tai yra japonų formos |

Du dalykai išlaiko savo formas, kad ir ką nustatytumėte: tekstas, kurį tinklalapis ar dokumentas pažymi savo kalba, ir visas darbalaukis, kol jo kalba yra viena iš šių trijų.

Terminalui, kuris rodo kinų kalbą, naudokite Maple Mono CN. Jis pats piešia Han rašmenis, kiekvieną tiksliai dviejų langelių pločio, tuo pačiu stiliumi kaip savo lotyniškas raides ir piktogramas. Supaprastinta kinų kalba įdiegta Omarchy pradedama su juo, o vėliau pakeitus kalbą šriftas nepasikeičia.

Maple Mono CN Han rašmenis visada piešia žemyninės Kinijos formomis. Taigi, kur tik jis yra jūsų vienodo pločio šriftas, vienodo pločio Han tekstas atrodo jo būdu, ir to nepakeičia nei pirmiau nurodytas formų nustatymas, nei paties puslapio kalbos žyma. Jos pasiekia tik kitus šriftus.
