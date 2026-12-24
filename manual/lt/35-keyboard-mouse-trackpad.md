# Klaviatūra, pelė, jutiklinis kilimėlis

Klaviatūros išdėstymai ir įvesties kalbos pasirenkami Omarchy meniu (`Super + Space`), skiltyje _Setup > Keyboard_. Viskas, kas smulkiau, pavyzdžiui, klavišų kartojimo greitis, žymeklio jautrumas, natūralus slinkimas ir jutiklinio kilimėlio gestai, nustatoma skiltyje _Setup > Input_, kuri atveria jūsų įvesties nustatymus jūsų redaktoriuje. Viskas, ką ten nustatysite, pakeičia Omarchy numatytuosius nustatymus.

## Klaviatūros išdėstymai

Pasirinkite išdėstymus, kuriais rašote, pavyzdžiui, anglų ir prancūzų, skiltyje _Setup > Keyboard > Layouts_. Pasirinkimai yra tie patys, kuriuos siūlė diegimo programa. Turėdami daugiau nei vieną, spauskite `Super + I`, kad pereitumėte per juos cikliškai, ir `Super + Shift + I`, kad grįžtumėte atgal, arba naudokite klaviatūros indikatorių, kuris atsiranda viršutinės juostos dešinėje.

## Klaviatūros, pelės ir jutiklinio kilimėlio derinimas

Hyprland leidžia labai detaliai sukonfigūruoti visas jūsų įvestis. Galite pakeisti klavišų kartojimą, kad jis būtų viršgarsinio greičio, arba priversti jutiklinį kilimėlį naudoti natūralų slinkimą. Štai pavyzdys, ką įrašyti skiltyje _Setup > Input_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Hyprland wiki galite [matyti visas įvesties parinktis](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Komponavimo klavišas

CapsLock veikia kaip įprastas Caps Lock, o `Shift + CapsLock` yra komponavimo klavišas – klavišas, kuriuo pradedami [greitieji jaustukai](10-hotkeys.md#quick-emojis) ir [kiti užbaigimai](10-hotkeys.md#quick-completions). Jei norėtumėte, kad komponavimo klavišas būtų kitur, pakeiskite `omarchy:shift_caps_compose` parametro `kb_options` reikšmėje. Pavyzdžiui, taip komponavimo klavišas perkeliamas į Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt naudojimas kaip Super

Kai kuriose klaviatūrose nepatogu naudoti Windows arba Cmd klavišą kaip Super. Galite jį sukeisti su Alt naudodami šį pakeitimą:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkciniai klavišai

Viršutinė nešiojamojo kompiuterio klaviatūros eilė pagal numatytuosius nustatymus siunčia medijos klavišus (garsumą, ryškumą ir taip toliau), o laikant `Fn` gaunami F1-F12. `Fn + Esc` užfiksuoja tai priešingu būdu, kol vėl jį paspausite.

Dauguma klaviatūrų pačios atsimena tą užraktą. ASUS nešiojamieji kompiuteriai ir Apple stiliaus klaviatūros palieka tai Linux, kuri kiekvieno paleidimo metu juos paleidžia ant medijos klavišų. Kad vietoj to jie būtų paleidžiami ant F1-F12, paleiskite `omarchy device keyboard toprow fnkeys` (o norėdami grįžti – `omarchy device keyboard toprow mediakeys`). Kai kuriuose nešiojamuosiuose kompiuteriuose tai įsigalioja po perkrovimo. Apple Silicon Mac kompiuteriai išlaiko savo nustatymą.

## Jutiklinio kilimėlio gestai

Braukite jutikliniu kilimėliu, kad judėtumėte darbalaukyje:

| Gestas | Veiksmas |
| --- | --- |
| Trys pirštai į kairę / į dešinę | Ankstesnė / kita darbo sritis, įskaitant tuščias |
| Trys pirštai aukštyn | Perjungti AI konsolę |
| Trys pirštai žemyn | Atidaryti Omarchy meniu |
| Keturi pirštai į kairę / į dešinę | Perkelti aktyvų langą į ankstesnę / kitą darbo sritį |
| Keturi pirštai žemyn | Perjungti viso ekrano režimą |

Norėdami pakeisti vieną, atšaukite jį skiltyje _Setup > Input_ prieš pridėdami savo [jutiklinio kilimėlio gestą](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), nes Hyprland nepriims dviejų gestų su tais pačiais pirštais ir ta pačia kryptimi:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Norėdami išjungti visus Omarchy gestus, nustatykite `omarchy_default_gestures = false` netoli `~/.config/hypr/hyprland.lua` viršaus, prieš įkeliant Omarchy numatytuosius nustatymus.

Dell XPS nešiojamuosiuose kompiuteriuose su haptiniu jutikliniu kilimėliu taip pat galite nustatyti paspaudimo stiprumą į žemą, vidutinį arba aukštą skiltyje _Trigger > Hardware > Touchpad Haptics_.

## Rašymas kinų, japonų ir korėjiečių kalbomis

Šios kalbos rašomos per įvesties metodą: įprasta klaviatūra rašote garsus arba brūkšnius, o įvesties metodas juos paverčia ženklais. Omarchy sukonfigūruoja jį už jus ir kiekvienai kalbai suteikia tuos pačius perjungimo sparčiuosius klavišus.

### Nustatymas

Diegdami pasirinkite japonų, korėjiečių, kinų (supaprastintą, Pinyin), Taivano (Zhuyin) arba Honkongo (Cangjie), kai diegimo programa paklaus apie jūsų klaviatūrą. Omarchy automatiškai sukonfigūruoja klaviatūrą ir atitinkamą įvesties metodą, įskaitant ir neprisijungus atliekamą pirmojo paleidimo nustatymą.

| Diegimo programos pasirinkimas | Įvesties metodas |
| --- | --- |
| Japonų | Mozc |
| Japonų (JAV klaviatūra) | Mozc su JAV klaviatūros išdėstymu |
| Korėjiečių | Standartinis dviejų rinkinių Hangul |
| Kinų (supaprastinta, Pinyin) | Pinyin |
| Taivanas (Zhuyin) | Chewing, jo standartine Zhuyin tvarka |
| Honkongas (Cangjie) | Cangjie, su Honkongo ženklų formomis |

Po įdiegimo pridėkite arba pašalinkite įvesties metodus skiltyje _Setup > Keyboard > Input Methods_. Kaip ir _Layouts_, parinkiklis atsidaro Omarchy meniu viduje, o jūsų dabartiniai pasirinkimai pažymėti varnelėmis. Spustelėkite arba paspauskite `Enter`, kad perjungtumėte pasirinkimą, ir kiekvienas pakeitimas pritaikomas iš karto. Atšaukus įvesties metodo pasirinkimą, jis pašalinamas iš ciklo jo nepašalinant iš sistemos, o klaviatūros išdėstymas lieka prieinamas.

Įvesties kalbos pasirinkimas nekeičia darbalaukio kalbos. Ir atvirkščiai – pasirinkus japonų, korėjiečių arba kinų kalbą skiltyje _Setup > Region > Language_, pridedamas jos įvesties metodas, jei dar jokio neturite.

### Perjungimas rašant

Rašymas prasideda lotyniškuoju režimu.

| Klavišas | Ką jis daro |
| --- | --- |
| `Super + I` | Pereina cikliškai prie kito įvesties metodo arba klaviatūros išdėstymo |
| `Super + Shift + I` | Grįžta cikliškai atgal, taigi turėdami tris sukonfigūruotus galite judėti tarp dviejų kaimynų |
| Bakstelėkite `Shift` atskirai | Išeina iš tokio įvesties metodo kaip Pinyin į lotyniškas raides ir vėl grįžta kitu bakstelėjimu, kaip veikia Sogou, Microsoft Pinyin ir macOS. `Shift` kartu su raide vis tiek įrašo didžiąją raidę. |
| 全角/半角 (japonų klaviatūros) | Perjungia japonų įvestį |
| 変換 / 無変換 (japonų klaviatūros) | Įjungia / išjungia japonų įvestį |
| 한/영 (korėjiečių) | Įjungia ir išjungia Hangul |
| 한자 (korėjiečių) | Konvertuoja į Hanja |

Su korėjiečių kalba 한/영 ir 한자 veikia nesvarbu, ar jūsų klaviatūra turi tam skirtus klavišus, ar siunčia joms Right Alt ir Right Ctrl, kaip daro daugelis nešiojamųjų kompiuterių. Taigi Right Alt ir Right Ctrl ten nėra paprasti modifikavimo klavišai, o diktavimas vietoj to perjungiamas su `Alt + Space`.

Klaviatūros indikatorius atsiranda viršutinės juostos dešinėje, kai turite daugiau nei vieną klaviatūros išdėstymą arba įvesties metodą. Spustelėkite jį, kad perjungtumėte įvesties kalbas; japonų kalba hiraganai rodo あ. Jei taip pat turite kelis klaviatūros išdėstymus, dešiniuoju pelės klavišu spustelėkite indikatorių, kad juos pereitumėte cikliškai.

Norėdami pasirinkti tarp japonų ženklų variantų, perjunkite į japonų kalbą, įrašykite žodį, pavyzdžiui, `nihongo`, tada du kartus paspauskite `Space`. Paspauskite `Enter`, kad patvirtintumėte savo pasirinkimą.

### Verta žinoti

- Hangul, Zhuyin ir Cangjie klavišai lieka savo standartinėse pozicijose net tada, kai lotyniškas raides rašote su Dvorak, Colemak arba AZERTY. Jei jūsų nelieka todėl, kad Hangul arba Chewing pridėjote senesnėje Omarchy versijoje, atšaukite ir vėl pasirinkite jį skiltyje _Setup > Keyboard > Input Methods_, kad jo klavišai ten persikeltų. Omarchy palieka ramybėje variklį, su kuriuo jau rašote.
- `Ctrl + Space` lieka prieinamas Tmux ir Herdr, o `Shift + CapsLock` lieka komponavimo klavišas.
- `Super + I` veikia kartu su visais Fcitx perjungimo klavišais, kuriuos jau naudojate, o jūsų pasirinktiniai perjungimo klavišai išsaugomi. Spartųjį klavišą galite pakeisti skiltyje _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ir Array yra tame pačiame pakete kaip Cangjie ir atsiranda _Input Methods_ parinkiklyje.
- Įvesties metodai ir komponavimo klavišas abu veikia [Fcitx5](https://fcitx-im.org/) paslaugoje, kuri jau veikia kiekvienoje sesijoje. Alternatyviems variklio išdėstymams arba klavišams įdiekite jo nustatymų įrankį su `omarchy pkg add fcitx5-configtool` ir paleiskite jį iš terminalo.

### Iš terminalo

`omarchy setup keyboard` ir `omarchy setup input` atveria tuos pačius parinkiklius kaip ir meniu. Norėdami vieną kalbą pridėti tiesiogiai, naudokite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` arba `cangjie5`.
