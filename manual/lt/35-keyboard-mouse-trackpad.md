# Klaviatūra, pelė, jutiklinis kilimėlis

Klaviatūros išdėstymai ir įvesties kalbos pasirenkami iš Omarchy meniu (`Super + Space`), skiltyje _Setup > Keyboard_. Visa, kas smulkiau, pavyzdžiui, klavišų kartojimo greitis, žymeklio jautrumas, natūralus slinkimas ir jutiklinio kilimėlio gestai, nustatoma skiltyje _Setup > Input_, kuri atveria jūsų įvesties nustatymus jūsų redaktoriuje. Viskas, ką ten nustatysite, pakeičia Omarchy numatytuosius nustatymus.

## Klaviatūros išdėstymai

Išdėstymus, kuriais rašote, pavyzdžiui, anglų ir prancūzų, pasirinkite skiltyje _Setup > Keyboard > Keyboard Inputs_. Pasirinkimai yra tie patys, kuriuos siūlė diegimo programa. Kai turite daugiau nei vieną, spauskite `Super + I`, kad pereitumėte per juos cikliškai, ir `Super + Shift + I`, kad grįžtumėte atgal, arba naudokite klaviatūros indikatorių, rodomą viršutinės juostos dešinėje.

## Klaviatūros, pelės ir jutiklinio kilimėlio derinimas

Hyprland leidžia labai detaliai konfigūruoti visus jūsų įvesties įrenginius. Galite pakeisti klavišų kartojimą į viršgarsinį greitį arba nustatyti jutikliniam kilimėliui natūralų slinkimą. Štai pavyzdys, ką įrašyti skiltyje _Setup > Input_:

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

Visas įvesties parinktis galite [peržiūrėti](https://wiki.hypr.land/Configuring/Basics/Variables/#input) Hyprland wiki.

### Komponavimo klavišas

CapsLock veikia kaip įprastas Caps Lock, o `Shift + CapsLock` yra komponavimo klavišas — klavišas, kuris pradeda [greituosius jaustukus](10-hotkeys.md#quick-emojis) ir [kitus užbaigimus](10-hotkeys.md#quick-completions). Jei komponavimo klavišą norėtumėte kitur, pakeiskite `omarchy:shift_caps_compose` parinktyje `kb_options`. Pavyzdžiui, taip komponavimo klavišas perkeliamas į Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt naudojimas vietoje Super

Kai kuriose klaviatūrose nepatogu naudoti Windows arba Cmd klavišą kaip Super. Galite jį sukeisti su Alt atlikę šį pakeitimą:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funkciniai klavišai

Viršutinė nešiojamojo kompiuterio klaviatūros eilė pagal numatytuosius nustatymus siunčia medijos klavišus (garsumą, ryškumą ir pan.), o laikant `Fn` gaunami F1-F12. `Fn + Esc` užrakina ją atvirkščiai, kol vėl jį paspausite.

Dauguma klaviatūrų pačios atsimena tą užraktą. ASUS nešiojamieji kompiuteriai ir Apple stiliaus klaviatūros tai palieka Linux, kuri kiekvieno paleidimo metu jas paleidžia su medijos klavišais. Kad vietoj to jos būtų paleidžiamos su F1-F12, paleiskite `omarchy device keyboard toprow fnkeys` (o norėdami grįžti — `omarchy device keyboard toprow mediakeys`). Kai kuriuose nešiojamuose kompiuteriuose tai įsigalioja po perkrovimo. Apple Silicon Mac kompiuteriai išlaiko savo nustatymą.

## Jutiklinio kilimėlio gestai

Braukite per jutiklinį kilimėlį, kad judėtumėte darbalaukyje:

| Gestas | Veiksmas |
| --- | --- |
| Trimis pirštais į kairę / į dešinę | Ankstesnė / kita darbo sritis, įskaitant tuščias |
| Trimis pirštais aukštyn | Perjungti AI konsolę |
| Trimis pirštais žemyn | Atverti Omarchy meniu |
| Keturiais pirštais į kairę / į dešinę | Perkelti aktyvų langą į ankstesnę / kitą darbo sritį |
| Keturiais pirštais žemyn | Perjungti viso ekrano režimą |

Norėdami pakeisti vieną gestą, pirmiausia jį atšaukite skiltyje _Setup > Input_, prieš pridėdami savo [jutiklinio kilimėlio gestą](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), nes Hyprland nepriims dviejų gestų su tais pačiais pirštais ir ta pačia kryptimi:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Norėdami išjungti visus Omarchy gestus, nustatykite `omarchy_default_gestures = false` netoli `~/.config/hypr/hyprland.lua` pradžios, prieš įkeliant Omarchy numatytuosius nustatymus.

Dell XPS nešiojamuosiuose kompiuteriuose su haptiniu jutikliniu kilimėliu spustelėjimo stiprumą taip pat galite nustatyti į žemą, vidutinį arba aukštą skiltyje _Trigger > Hardware > Touchpad Haptics_.

## Rašymas kinų, japonų ir korėjiečių kalbomis

Šios kalbos įvedamos per įvesties metodą: įprasta klaviatūra rašote garsus arba brūkšnius, o įvesties metodas paverčia juos simboliais. Omarchy nustato jį už jus ir suteikia kiekvienai kalbai tuos pačius perjungimo sparčiuosius klavišus.

### Nustatymas

Diegdami pasirinkite japonų, korėjiečių, kinų (supaprastintą, Pinyin), Taivano (Zhuyin) arba Honkongo (Cangjie), kai diegimo programa paklaus apie jūsų klaviatūrą. Omarchy automatiškai sukonfigūruoja klaviatūrą ir atitinkamą įvesties metodą, įskaitant neprisijungus atliekamą pirmojo paleidimo sąranką.

| Diegimo programos pasirinkimas | Įvesties metodas |
| --- | --- |
| Japonų | Mozc |
| Japonų (US klaviatūra) | Mozc su US klaviatūros išdėstymu |
| Korėjiečių | Standartinis dviejų rinkinių Hangul |
| Kinų (supaprastinta, Pinyin) | Pinyin |
| Taivanas (Zhuyin) | Chewing, su standartiniu Zhuyin išdėstymu |
| Honkongas (Cangjie) | Cangjie, su Honkongo simbolių formomis |

Po diegimo įvesties metodus pridėkite arba pašalinkite skiltyje _Setup > Keyboard > Input Methods_. Kaip ir _Keyboard Inputs_, parinkiklis atveriamas Omarchy meniu, o jūsų dabartiniai pasirinkimai pažymėti varnelėmis. Spustelėkite arba spauskite `Enter`, kad perjungtumėte pasirinkimą, ir kiekvienas pakeitimas pritaikomas iš karto. Atžymėjus įvesties metodą, jis pašalinamas iš ciklo jo neišdiegiant, o klaviatūros išdėstymas lieka prieinamas.

Įvesties kalbos pasirinkimas nepakeičia darbalaukio kalbos. Ir atvirkščiai — pasirinkus japonų, korėjiečių arba kinų kalbą skiltyje _Setup > Region > Language_, pridedamas jos įvesties metodas, kai dar neturite jokio.

### Perjungimas rašant

Rašymas prasideda lotyniškuoju režimu.

| Klavišas | Ką jis daro |
| --- | --- |
| `Super + I` | Pereina cikliškai prie kito įvesties metodo arba klaviatūros išdėstymo |
| `Super + Shift + I` | Grįžta cikliškai atgal, todėl su trimis sukonfigūruotais galite judėti tarp dviejų kaimynų |
| Bakstelėjus `Shift` atskirai | Išeina iš įvesties metodo, pavyzdžiui, Pinyin, į lotyniškas raides, o bakstelėjus kitą kartą grįžta atgal — taip, kaip veikia Sogou, Microsoft Pinyin ir macOS. `Shift` kartu su raide vis tiek įveda didžiąją raidę. |
| 全角/半角 (japonų klaviatūrose) | Perjungia japonų įvestį |
| 変換 / 無変換 (japonų klaviatūrose) | Įjungia / išjungia japonų įvestį |
| 한/영 (korėjiečių) | Įjungia ir išjungia Hangul |
| 한자 (korėjiečių) | Konvertuoja į Hanja |

Korėjiečių kalboje 한/영 ir 한자 veikia nepriklausomai nuo to, ar jūsų klaviatūra turi specialius klavišus, ar jiems siunčia Right Alt ir Right Ctrl, kaip daro daugelis nešiojamųjų kompiuterių. Taigi Right Alt ir Right Ctrl ten nėra paprasti modifikavimo klavišai, o diktavimas vietoj to perjungiamas su `Alt + Space`.

Klaviatūros indikatorius rodomas viršutinės juostos dešinėje, kai tik turite daugiau nei vieną klaviatūros išdėstymą arba įvesties metodą. Spustelėkite jį, kad perjungtumėte įvesties kalbas; japonų kalbai hiragana rodoma kaip あ. Jei taip pat turite kelis klaviatūros išdėstymus, dešiniuoju pelės mygtuku spustelėkite indikatorių, kad pereitumėte per juos cikliškai.

Norėdami pasirinkti iš japonų simbolių variantų, perjunkite į japonų kalbą, įveskite žodį, pavyzdžiui, `nihongo`, tada dukart spauskite `Space`. Spauskite `Enter`, kad patvirtintumėte savo pasirinkimą.

### Verta žinoti

- Hangul, Zhuyin ir Cangjie klavišai lieka standartinėse vietose net tada, kai lotyniškas raides rašote su Dvorak, Colemak arba AZERTY. Jei jūsų klavišai ten nelieka, nes Hangul arba Chewing pridėjote senesnėje Omarchy versijoje, atžymėkite ir vėl pažymėkite jį skiltyje _Setup > Keyboard > Input Methods_, kad jo klavišai būtų perkelti ten. Omarchy palieka ramybėje variklį, su kuriuo jau rašote.
- `Ctrl + Space` lieka prieinamas Tmux ir Herdr, o `Shift + CapsLock` lieka komponavimo klavišu.
- `Super + I` veikia kartu su visais Fcitx perjungimo klavišais, kuriuos jau naudojate, o jūsų tinkinti perjungimo klavišai išsaugomi. Spartųjį klavišą galite pakeisti skiltyje _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ir Array pateikiami tame pačiame pakete kaip Cangjie ir rodomi _Input Methods_ parinkiklyje.
- Įvesties metodai ir komponavimo klavišas abu veikia per [Fcitx5](https://fcitx-im.org/) paslaugą, jau veikiančią kiekvienoje sesijoje. Norėdami alternatyvių variklio išdėstymų arba klavišų, įdiekite jo nustatymų įrankį su `omarchy pkg add fcitx5-configtool` ir paleiskite jį iš terminalo.

### Iš terminalo

`omarchy setup keyboard` ir `omarchy setup input` atveria tuos pačius parinkiklius kaip meniu. Norėdami vieną kalbą pridėti tiesiogiai, naudokite `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` arba `cangjie5`.
