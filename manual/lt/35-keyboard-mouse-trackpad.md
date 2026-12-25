# Klaviatūra, pelė, jutiklinis kilimėlis

Klaviatūros išdėstymai ir įvesties kalbos pasirenkami iš Omarchy meniu (`Super + Space`), skiltyje _Setup > Keyboard_. Viskas, kas smulkiau, pavyzdžiui, klavišų kartojimo greitis, žymeklio jautrumas, natūralus slinkimas ir jutiklinio kilimėlio gestai, nustatoma skiltyje _Setup > Hardware > Input_, kuri atveria jūsų įvesties nustatymus jūsų redaktoriuje. Viskas, ką ten nustatysite, pakeičia Omarchy numatytuosius nustatymus.

## Klaviatūros išdėstymai

Skiltyje _Setup > Keyboard > Layouts_ pasirinkite išdėstymus, kuriais rašote, pavyzdžiui, anglų ir prancūzų. Pasirinkimai yra tie patys, kuriuos siūlė diegimo programa. Turėdami daugiau nei vieną, spauskite `Super + I`, kad pereitumėte per juos į priekį, ir `Super + Shift + I`, kad grįžtumėte atgal, arba naudokite klaviatūros indikatorių, rodomą viršutinės juostos dešinėje.

## Klaviatūros, pelės ir jutiklinio kilimėlio derinimas

Hyprland leidžia labai detaliai konfigūruoti visus jūsų įvesties įrenginius. Galite pakeisti klaviatūros kartojimą, kad jis būtų neįtikėtinai greitas, arba priversti jutiklinį kilimėlį naudoti natūralų slinkimą. Štai pavyzdys, ką įrašyti skiltyje _Setup > Hardware > Input_:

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

Hyprland wiki svetainėje galite [peržiūrėti visas įvesties parinktis](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### Komponavimo klavišas

CapsLock veikia kaip įprastas Caps Lock, o `Shift + CapsLock` yra komponavimo klavišas — klavišas, kuris pradeda [greituosius jaustukus](10-hotkeys.md#quick-emojis) ir [kitus užbaigimus](10-hotkeys.md#quick-completions). Jei norėtumėte komponavimo klavišą turėti kitur, pakeiskite `omarchy:shift_caps_compose` parinktyje `kb_options`. Pavyzdžiui, tai perkelia komponavimo klavišą į Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt naudojimas kaip Super

Kai kuriose klaviatūrose nėra patogu naudoti Windows arba Cmd klavišą kaip Super. Galite jį sukeisti su Alt naudodami šį pakeitimą:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkciniai klavišai

Viršutinė nešiojamojo kompiuterio klaviatūros eilė pagal numatytuosius nustatymus siunčia medijos klavišus (garsumą, ryškumą ir pan.), o laikant `Fn` gaunami F1-F12. `Fn + Esc` užrakina ją atvirkščiai, kol vėl jį paspausite.

Daugelis klaviatūrų pačios prisimena tą užraktą. ASUS nešiojamieji kompiuteriai ir Apple stiliaus klaviatūros palieka tai Linux, kuri kiekvieną kartą paleidžiant sistemą jas pradeda nuo medijos klavišų. Kad vietoj to jos prasidėtų nuo F1-F12, paleiskite `omarchy device keyboard toprow fnkeys` (o norėdami grįžti — `omarchy device keyboard toprow mediakeys`). Kai kuriuose nešiojamuosiuose kompiuteriuose tai įsigalioja po perkrovimo. Apple Silicon Mac kompiuteriai išlaiko savo nustatymą.

## Jutiklinio kilimėlio gestai

Braukite per jutiklinį kilimėlį, kad judėtumėte po darbalaukį:

| Gestas | Veiksmas |
| --- | --- |
| Trys pirštai į kairę / į dešinę | Ankstesnė / kita darbo sritis, įskaitant tuščias |
| Trys pirštai aukštyn | Perjungti AI konsolę |
| Trys pirštai žemyn | Atverti Omarchy meniu |
| Keturi pirštai į kairę / į dešinę | Perkelti aktyvų langą į ankstesnę / kitą darbo sritį |
| Keturi pirštai žemyn | Perjungti viso ekrano režimą |

Norėdami pakeisti vieną iš jų, atšaukite jį skiltyje _Setup > Hardware > Input_ prieš pridėdami savo [jutiklinio kilimėlio gestą](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), nes Hyprland nepriims dviejų gestų su tais pačiais pirštais ir ta pačia kryptimi:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Norėdami išjungti visus Omarchy gestus, nustatykite `omarchy_default_gestures = false` netoli `~/.config/hypr/hyprland.lua` viršaus, prieš įkeliant Omarchy numatytuosius nustatymus.

Dell XPS nešiojamuosiuose kompiuteriuose su haptiniu jutikliniu kilimėliu taip pat galite nustatyti spustelėjimo stiprumą į žemą, vidutinį arba aukštą skiltyje _Trigger > Hardware > Touchpad Haptics_.

## Rašymas kinų, japonų ir korėjiečių kalbomis

Šios kalbos rašomos naudojant įvesties metodą: įprasta klaviatūra renkate garsus arba brūkšnius, o įvesties metodas paverčia juos rašmenimis. Omarchy vieną tokį jums nustato ir visoms kalboms suteikia tuos pačius perjungimo sparčiuosius klavišus.

### Nustatymas

Diegdami pasirinkite japonų, korėjiečių, kinų (supaprastintoji, Pinyin), Taivano (Zhuyin) arba Honkongo (Cangjie), kai diegimo programa paklaus apie jūsų klaviatūrą. Omarchy automatiškai sukonfigūruoja klaviatūrą ir atitinkamą įvesties metodą, įskaitant pirmojo paleidimo nustatymą neprisijungus.

| Diegimo programos pasirinkimas | Įvesties metodas |
| --- | --- |
| Japonų | Mozc |
| Japonų (US klaviatūra) | Mozc su US klaviatūros išdėstymu |
| Korėjiečių | Standartinis dviejų rinkinių Hangul |
| Kinų (supaprastintoji, Pinyin) | Pinyin |
| Taivanas (Zhuyin) | Chewing, su standartiniu Zhuyin išdėstymu |
| Honkongas (Cangjie) | Cangjie, su Honkongo rašmenų formomis |

Po įdiegimo įvesties metodus pridėkite arba pašalinkite skiltyje _Setup > Keyboard > Input Methods_. Kaip ir _Layouts_, pasirinkimo langas atsidaro Omarchy meniu viduje, o jūsų dabartiniai pasirinkimai pažymėti varnelėmis. Spustelėkite arba spauskite `Enter`, kad perjungtumėte pasirinkimą, ir kiekvienas pakeitimas pritaikomas iš karto. Atšaukus įvesties metodo pasirinkimą, jis pašalinamas iš perjungimo ciklo jo nepašalinant iš sistemos, o klaviatūros išdėstymas lieka prieinamas.

Įvesties kalbos pasirinkimas nepakeičia darbalaukio kalbos. Ir atvirkščiai: pasirinkus japonų, korėjiečių arba kinų kalbą skiltyje _Setup > Region > Language_, pridedamas jos įvesties metodas, jei dar neturite nė vieno.

### Perjungimas rašant

Rašymas prasideda lotyniškų rašmenų režimu.

| Klavišas | Ką jis daro |
| --- | --- |
| `Super + I` | Pereina prie kito įvesties metodo arba klaviatūros išdėstymo |
| `Super + Shift + I` | Pereina atgal, todėl turėdami tris sukonfigūruotus galite judėti tarp dviejų kaimyninių |
| Bakstelėjus vieną `Shift` | Išeina iš tokio įvesties metodo kaip Pinyin į lotyniškas raides ir vėl sugrįžta kitą kartą bakstelėjus, taip, kaip veikia Sogou, Microsoft Pinyin ir macOS. `Shift` kartu su raide vis tiek įveda didžiąją raidę. |
| 全角/半角 (japoniškos klaviatūros) | Perjungia japonų įvestį |
| 変換 / 無変換 (japoniškos klaviatūros) | Įjungia / išjungia japonų įvestį |
| 한/영 (korėjiečių) | Įjungia ir išjungia Hangul |
| 한자 (korėjiečių) | Konvertuoja į Hanja |

Naudojant korėjiečių kalbą, 한/영 ir 한자 veikia nepriklausomai nuo to, ar jūsų klaviatūra turi tam skirtus klavišus, ar jiems siunčia Right Alt ir Right Ctrl, kaip daro daugelis nešiojamųjų kompiuterių. Todėl Right Alt ir Right Ctrl ten nėra paprasti modifikavimo klavišai, o diktavimas vietoj to perjungiamas su `Alt + Space`.

Klaviatūros indikatorius rodomas viršutinės juostos dešinėje, kai turite daugiau nei vieną klaviatūros išdėstymą arba įvesties metodą. Spustelėkite jį, kad perjungtumėte įvesties kalbas; japonų kalbai hiragana rodoma kaip あ. Jei taip pat turite kelis klaviatūros išdėstymus, dešiniuoju pelės mygtuku spustelėkite indikatorių, kad pereitumėte per juos.

Norėdami pasirinkti iš japonų rašmenų variantų, persijunkite į japonų kalbą, įveskite žodį, pavyzdžiui, `nihongo`, tada dukart spauskite `Space`. Spauskite `Enter`, kad patvirtintumėte pasirinkimą.

### Verta žinoti

- Hangul, Zhuyin ir Cangjie klavišai lieka standartinėse vietose net tada, kai lotyniškas raides renkate su Dvorak, Colemak arba AZERTY. Jei jūsiškiai taip nelieka, nes Hangul arba Chewing pridėjote senesnėje Omarchy versijoje, atšaukite jo pasirinkimą ir vėl jį pasirinkite skiltyje _Setup > Keyboard > Input Methods_, kad jo klavišai būtų perkelti ten. Omarchy variklio, su kuriuo jau rašote, neliečia.
- `Ctrl + Space` lieka prieinamas Tmux ir Herdr, o `Shift + CapsLock` lieka komponavimo klavišu.
- `Super + I` veikia kartu su bet kuriais Fcitx perjungimo klavišais, kuriuos jau naudojate, o jūsų pasirinktiniai perjungimo klavišai išsaugomi. Spartųjį klavišą galite pakeisti skiltyje _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ir Array yra tame pačiame pakete kaip Cangjie ir rodomi _Input Methods_ pasirinkimo lange.
- Ir įvesties metodai, ir komponavimo klavišas veikia [Fcitx5](https://fcitx-im.org/) tarnyboje, kuri jau veikia kiekvienoje sesijoje. Jei reikia alternatyvių variklio išdėstymų arba klavišų, įdiekite jo nustatymų įrankį su `omarchy pkg add fcitx5-configtool` ir paleiskite jį iš terminalo.

### Iš terminalo

`omarchy setup keyboard` ir `omarchy setup input` atveria tuos pačius pasirinkimo langus kaip ir meniu. Norėdami vieną kalbą pridėti tiesiogiai, naudokite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` arba `cangjie5`.
