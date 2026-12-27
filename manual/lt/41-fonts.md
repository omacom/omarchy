# Šriftai

Omarchy viskam naudoja vieną vienodo pločio šriftą: terminalui, viršutinei juostai ir viskam kitam, kam tokio reikia. Iš karto po įdiegimo tai yra JetBrainsMono Nerd Font, išskyrus diegimą supaprastinta kinų kalba, kuris pradedamas su Maple Mono CN (žr. toliau).

![Neovim, rodantis Ruby kodą su JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Pakeiskite jį Omarchy meniu (`Super + Space`) skiltyje _Išvaizda > Šriftas_.

Kitus populiarius programavimo šriftus įdiekite per _Išvaizda > Šriftas > Įdiegti_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ir Maple Mono CN pasiekiami vienu spustelėjimu. Jie pateikiami Nerd Font versijomis, kurios prideda piktogramų glifus, kuriais remiasi viršutinė juosta ir terminalas. Įdiegus vieną iš jų, visa sistema taip pat perjungiama prie jo, o bet kada galite grįžti atgal skiltyje _Išvaizda > Šriftas_.

## Kinų, japonų ir korėjiečių

Kinų, japonų ir korėjiečių kalbos turi daug bendrų rašmenų, bet kai kuriuos jų piešia skirtingai, todėl tas pats rašmuo vienam skaitytojui atrodo tinkamas, o kitam — svetimas. Pasirinkus vieną iš šių kalbų skiltyje _Sąranka > Regionas > Kalba_ arba jos įvesties metodą, atitinkamos formos nustatomos už jus.

Kad pasirinktumėte patys, terminale paleiskite `omarchy font cjk` su vienu iš šių argumentų:

| Argumentas | Formos |
| --- | --- |
| `jp` | Japonų |
| `kr` | Korėjiečių |
| `sc` | Supaprastinta kinų |
| `tc` | Tradicinė kinų (Taivanas) |
| `hk` | Tradicinė kinų (Honkongas) |
| `default` | Sistemos pasirinkimas, tai yra japonų formos |

Du dalykai išlaiko savo formas, kad ir ką nustatytumėte: tekstas, kurį tinklalapis ar dokumentas pažymi savo kalba, ir visas darbalaukis, kol jo kalba yra viena iš šių trijų.

Terminalui, kuriame rodoma kinų kalba, naudokite Maple Mono CN. Jis pats piešia Han rašmenis, kiekvieną tiksliai dviejų langelių pločio, tuo pačiu stiliumi kaip jo lotyniškas raides ir piktogramas. Omarchy, įdiegta supaprastinta kinų kalba, pradedama su juo, o vėliau pakeitus kalbą šriftas nepasikeičia.

Maple Mono CN Han rašmenis visada piešia žemyninės Kinijos formomis. Taigi, kur tik jis yra jūsų vienodo pločio šriftas, vienodo pločio Han tekstas atrodo jo būdu, ir to nepakeičia nei pirmiau nurodytas formų nustatymas, nei paties puslapio kalbos žyma. Jos veikia tik kitus šriftus.
