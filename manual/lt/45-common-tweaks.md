# Dažniausi pakeitimai

Tai maži pakeitimai, kuriuos žmonės dažniausiai daro Omarchy išvaizdai. Kur yra konfigūracijos failai ir kaip jie veikia, žr. [konfigūracijos failus](44-dotfiles.md).

Kartais sistemos atnaujinimas turi atkurti konfigūraciją į pradinę būseną. Jei taip nutinka, jūsų pakeitimai nedingsta, bet yra įdedami į `.bak.<timestamp>` failą šalia originalo.

Jei ką nors sugadinsite, atskirą konfigūraciją galite atkurti per _Update > Config_ Omarchy meniu (`Super + Space`). Jei _tikrai_ viską sugadinsite, žr. [atkūrimą į numatytąsias reikšmes](44-dotfiles.md#resetting-to-the-defaults).

### Visada rodyti visas dėklo piktogramas

Pagal numatytuosius nustatymus dėklo piktogramos, tokios kaip Dropbox, 1Password ar Steam, yra paslėptos už dėklo išskleidimo rodyklės viršutinėje juostoje, kuri jas parodo, kai ant jos užvedate žymeklį. Jei norite, kad jos visą laiką būtų matomos, dešiniuoju pelės mygtuku spustelėkite išskleidimo rodyklę, kad atidarytumėte dėklo piktogramų tvarkyklę, tada prisekite piktogramas, kurias norite nuolat matyti. Taip pat galite paslėpti tas, kurių niekada nenorite matyti.

### Suapvalinti langų kampai

Numatytoji Omarchy išvaizda yra su stačiais kampais, bet jei norite ją šiek tiek sušvelninti, Omarchy meniu pasirinkite _Appearance > Windows > Corners > Rounded_ arba paleiskite `omarchy hyprland corners rounded`. _Theme_ grąžina prie to, ką naudoja tema.

Norėdami pasirinkti savo spindulį, likite ties _Theme_ (`omarchy hyprland corners theme`), nes Rounded ir Sharp įkeliami po jūsų konfigūracijos ir ją perrašo. Tada nuimkite komentaro žymes nuo suapvalinimo nustatymo faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Langų tarpų šalinimas

Nešiojamųjų kompiuterių ekranuose kai kurie žmonės mieliau negaišta nė vieno pikselio langų tarpams (ar net viršutinei juostai, kurią galite išjungti paspaudę `Super + Shift + Space`). Išjunkite visus tarpus ir kraštines per _Appearance > Windows > Gaps Off_ Omarchy meniu arba paspaudę `Super + Shift + Backspace`. Jie lieka išjungti, kol vėl jų neįjungsite.

### Kad būtų lengviau įžiūrėti

Omarchy turi keletą nustatymų tiems atvejams, kai ekraną sunku įskaityti arba jis per daug apkrautas:

- **Priartinkite visą ekraną.** `Super + Ctrl + Z` priartina ten, kur yra žymeklis, o vaizdas seka žymeklį, kai jį judinate. Paspauskite dar kartą, kad priartintumėte dar labiau, ir `Super + Ctrl + Alt + Z`, kad vėl visiškai atitolintumėte.
- **Didesnis tekstas visur.** Viršutinėje juostoje esančiame ekrano skydelyje yra teksto dydžio nustatymas, kuris keičia teksto mastelį Omarchy meniu ir skydeliuose, programose ir terminaluose, nepadidindamas nieko kito. Iš terminalo tai padaro `omarchy display text size 16`, o `omarchy display text size reset` grąžina ankstesnį nustatymą.
- **Padidinkite viską.** `Super + /` per vieną žingsnį padidina ekrano mastelį, o `Super + Alt + /` jį sumažina. Žr. [monitorius](34-monitors.md).
- **Jokio judėjimo.** _Appearance > Animations Off_ Omarchy meniu išjungia animacijas, suliejimą ir šešėlius.
- **Nepermatomi langai.** _Appearance > Windows > Opacity > Opaque_ nebeleidžia niekam persišviesti už to, ką skaitote.
- **Diktavimas vietoj rašymo.** Laikykite nuspaudę `Right Alt` ir kalbėkite. Žr. [diktavimą](15-text-extraction-dictation.md).

Omarchy neturi ekrano skaitytuvo, ekraninės klaviatūros ar kibiųjų klavišų.
