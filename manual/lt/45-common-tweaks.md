# Dažniausi patobulinimai

Tai yra nedideli pakeitimai, kuriuos žmonės dažniausiai atlieka Omarchy. Kur yra konfigūracijos failai ir kaip jie veikia, žr. [konfigūracijos failus](44-dotfiles.md).

Kartais sistemos naujinimui tenka atkurti pradinę konfigūracijos būseną. Jei taip nutinka, jūsų pakeitimai nedingsta, bet įdedami į `.bak.<timestamp>` failą šalia originalo.

Jei ką nors sugadinsite, atskirą konfigūraciją galite atkurti per _Atnaujinimas > Konfigūracija_ Omarchy meniu (`Super + Space`). Jei _tikrai_ viską sugadinsite, žr. [numatytųjų nustatymų atkūrimą](44-dotfiles.md#resetting-to-the-defaults).

### Visada rodyti visas dėklo piktogramas

Pagal numatytuosius nustatymus dėklo piktogramos, tokios kaip Dropbox, 1Password ar Steam, paslėptos už dėklo išskleidimo rodyklės viršutinėje juostoje, kuri jas parodo, kai užvedate ant jos žymeklį. Jei norite, kad jos visą laiką būtų matomos, dešiniuoju pelės mygtuku spustelėkite išskleidimo rodyklę, kad atidarytumėte dėklo piktogramų tvarkyklę, tada prisekite piktogramas, kurias norite nuolat matyti. Taip pat galite paslėpti tas, kurių niekada nenorite matyti.

### Užapvalinti langų kampai

Numatytoji Omarchy išvaizda yra su stačiais kampais, bet jei norite ją šiek tiek sušvelninti, Omarchy meniu pasirinkite _Išvaizda > Langai > Kampai > Užapvalinti_ arba paleiskite `omarchy hyprland corners rounded`. _Tema_ grąžina tai, ką naudoja tema.

Norėdami pasirinkti savo spindulį, likite ties _Tema_ (`omarchy hyprland corners theme`), nes Užapvalinti ir Aštrūs įkeliami po jūsų konfigūracijos ir ją perrašo. Tada atkomentuokite užapvalinimą faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Pašalinti langų tarpus

Nešiojamųjų kompiuterių ekranuose kai kurie žmonės mieliau neeikvoja nė vieno pikselio langų tarpams (ar net viršutinei juostai, kurią galite išjungti paspaudę `Super + Shift + Space`). Išjunkite visus tarpus ir rėmelius per _Išvaizda > Langai > Tarpai išjungti_ Omarchy meniu arba `Super + Shift + Backspace`. Jie lieka išjungti, kol vėl jų neįjungsite.

### Kad būtų lengviau matyti

Omarchy turi keletą nustatymų tiems atvejams, kai ekraną sunku įskaityti arba jis per daug apkrautas:

- **Mastelio keitimas visame ekrane.** `Super + Ctrl + Z` priartina ten, kur yra žymeklis, o vaizdas seka žymeklį, kai jį judinate. Paspauskite dar kartą, kad priartintumėte daugiau, o `Super + Ctrl + Alt + Z` — kad visiškai grįžtumėte atgal.
- **Didesnis tekstas visur.** Viršutinėje juostoje esančiame ekrano skydelyje yra teksto dydžio nustatymas, kuris keičia teksto mastelį Omarchy meniu ir skydeliuose, programose ir terminaluose, nedidindamas nieko kito. `omarchy display text size 16` tai atlieka iš terminalo, o `omarchy display text size reset` grąžina pradinę reikšmę.
- **Didesnis viskas.** `Super + /` padidina ekrano mastelį, o `Super + Alt + /` jį sumažina. Žr. [monitorius](34-monitors.md).
- **Jokio judesio.** _Išvaizda > Animacijos išjungtos_ Omarchy meniu išjungia animacijas, suliejimą ir šešėlius.
- **Nepermatomi langai.** _Išvaizda > Langai > Neskaidrumas > Nepermatomi_ nebeleidžia niekam prasišviesti už to, ką skaitote.
- **Diktavimas vietoj rašymo.** Laikykite `Right Alt` ir kalbėkite. Žr. [diktavimą](15-text-extraction-dictation.md).

Omarchy neturi ekrano skaitytuvo, ekraninės klaviatūros ar lipniųjų klavišų.

### Kalba ir regionas

Omarchy kalba 50 kalbų, ta pačia rinkinį kaip omarchy.org, o anglų kalba yra numatytoji. Norėdami perjungti, atidarykite Omarchy meniu ir eikite į _Sąranka > Regionas > Kalba_ arba terminale paleiskite `omarchy language <code>` (`omarchy language list` parodo kodus). Meniu, darbalaukis ir Omarchy pranešimai iš karto pakeičia kalbą, o kiekviena po to atidaryta programa taip pat ją seka. Jau atidarytos programos persijungia, kai jas paleidžiate iš naujo.

![Omarchy meniu, perjungiamas tarp anglų, katalonų, graikų, lenkų ir sinhalų kalbų](images/language-menu.webp)

Norėdami išlaikyti kalbą, bet datas, laiką, skaičius, pinigus, vienetus ir popieriaus dydžius rašyti taip, kaip tai daro kitas regionas (pavyzdžiui, anglų kalba su europietiškomis datomis ir 24 valandų laikrodžiu), pasirinkite regioną skiltyje _Sąranka > Regionas > Formatai_, kur kiekvienas pasirinkimas rodo pavyzdį, arba paleiskite `omarchy region formats <code>` (`omarchy region formats list` parodo kodus). _Kaip kalba_ grąžina kalbos formatus. Kaip ir kalbos perjungimas, tai pasiekia programas, kurias atidarote po to.

Omarchy yra dviejų leidimų. Kinijos leidimas turi Omarchy Kinijos veidrodinius serverius (serverius, iš kurių atsisiunčiami naujinimai) ir programas, kurios veikia žemyninėje Kinijoje, vietoj užblokuotų, su jų sparčiaisiais klavišais. Pasaulinis leidimas yra visa kita. Diegimo programa Kinijos leidimą pasirenka pagal žemyninės Kinijos laiko juostą.

Norėdami perjungti, pasirinkite _Kinija_ arba _Pasaulinis_ skiltyje _Sąranka > Regionas > Leidimas_ arba paleiskite `omarchy region set cn` arba `omarchy region set global`. Tai iš karto prideda leidimo programas ir sparčiuosius klavišus bei atnaujina sistemą iš jo veidrodinių serverių; kūrėjų įrankiai, tokie kaip npm, pip ir Go, persijungs po kito paleidimo iš naujo.
