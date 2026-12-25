# Tangentbord, mus, styrplatta

Tangentbordslayouter och inmatningsspråk väljer du från Omarchy-menyn (`Super + Space`), under _Setup > Keyboard_. Allt mer finjusterat, som tangentupprepningshastighet, pekarkänslighet, naturlig rullning och styrplattegester, ställer du in under _Setup > Hardware > Input_, som öppnar dina inmatningsinställningar i din editor. Allt du anger där ersätter Omarchys standardvärden.

## Tangentbordslayouter

Välj de layouter du skriver med, som engelska och franska, under _Setup > Keyboard > Layouts_. Valen är samma som installationsprogrammet erbjöd. Med fler än en trycker du på `Super + I` för att växla mellan dem och `Super + Shift + I` för att gå tillbaka, eller använder tangentbordsindikatorn som visas till höger i det övre fältet.

## Finjustera tangentbord, mus och styrplatta

Hyprland låter dig konfigurera alla dina inmatningsenheter i stor detalj. Du kan göra tangentupprepningen överljudssnabbt eller få styrplattan att använda naturlig rullning. Här är ett exempel på vad du kan lägga under _Setup > Hardware > Input_:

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

Du kan [se alla inmatningsalternativ](https://wiki.hypr.land/Configuring/Basics/Variables/#input) på Hyprland-wikin.

### Compose-tangenten

CapsLock fungerar som en vanlig Caps Lock, och `Shift + CapsLock` är compose-tangenten, tangenten som startar [snabba emojier](10-hotkeys.md#quick-emojis) och [andra kompletteringar](10-hotkeys.md#quick-completions). Om du hellre vill ha compose-tangenten någon annanstans ersätter du `omarchy:shift_caps_compose` i `kb_options`. Det här exemplet flyttar till exempel compose-tangenten till Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Använda Alt som Super

På vissa tangentbord är det inte praktiskt att använda Windows- eller Cmd-tangenten som Super. Du kan byta den mot Alt med den här ändringen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktionstangenter

Den översta raden på ett tangentbord för bärbara datorer skickar som standard medietangenterna (volym, ljusstyrka och så vidare), och om du håller ned `Fn` får du F1-F12. `Fn + Esc` låser det tvärtom tills du trycker på den igen.

De flesta tangentbord kommer själva ihåg det låset. ASUS bärbara datorer och tangentbord i Apple-stil överlåter det åt Linux, som startar dem med medietangenterna vid varje uppstart. För att de i stället ska starta med F1-F12 kör du `omarchy device keyboard toprow fnkeys` (och `omarchy device keyboard toprow mediakeys` för att gå tillbaka). På vissa bärbara datorer träder det i kraft efter en omstart. Apple Silicon Macs behåller sin egen inställning.

## Styrplattegester

Svep på styrplattan för att röra dig runt på skrivbordet:

| Gest | Åtgärd |
| --- | --- |
| Tre fingrar åt vänster / höger | Föregående / nästa arbetsyta, inklusive tomma |
| Tre fingrar uppåt | Växla AI-konsolen |
| Tre fingrar nedåt | Öppna Omarchy-menyn |
| Fyra fingrar åt vänster / höger | Flytta det aktiva fönstret till föregående / nästa arbetsyta |
| Fyra fingrar nedåt | Växla helskärm |

För att ändra en av dem avaktiverar du den under _Setup > Hardware > Input_ innan du lägger till din egen [styrplattegest](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), eftersom Hyprland inte accepterar två gester med samma fingrar och riktning:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

För att stänga av alla Omarchys gester ställer du in `omarchy_default_gestures = false` nära början av `~/.config/hypr/hyprland.lua`, innan Omarchys standardvärden laddas.

På Dell XPS bärbara datorer med en haptisk styrplatta kan du också ställa in klickstyrkan på low, mid eller high under _Trigger > Hardware > Touchpad Haptics_.

## Skriva på kinesiska, japanska och koreanska

De här språken skrivs via en inmatningsmetod: du skriver ljud eller streck på ett vanligt tangentbord, och inmatningsmetoden omvandlar dem till tecken. Omarchy sätter upp en åt dig och ger varje språk samma snabbtangenter för växling.

### Sätta upp det

Vid installationen väljer du japanska, koreanska, kinesiska (förenklad, Pinyin), Taiwan (Zhuyin) eller Hong Kong (Cangjie) när installationsprogrammet frågar efter ditt tangentbord. Omarchy konfigurerar tangentbordet och den matchande inmatningsmetoden automatiskt, även under offline-installationen vid första uppstarten.

| Installationsval | Inmatningsmetod |
| --- | --- |
| Japanska | Mozc |
| Japanska (US-tangentbord) | Mozc med en US-tangentbordslayout |
| Koreanska | Standardiserad Hangul med två uppsättningar |
| Kinesiska (förenklad, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, i dess standardarrangemang för Zhuyin |
| Hong Kong (Cangjie) | Cangjie, med teckenformer från Hong Kong |

Efter installationen lägger du till eller tar bort inmatningsmetoder under _Setup > Keyboard > Input Methods_. Precis som _Layouts_ öppnas väljaren inuti Omarchy-menyn med dina nuvarande val markerade. Klicka eller tryck på `Enter` för att växla ett val, och varje ändring gäller omedelbart. Att avmarkera en inmatningsmetod tar bort den från cykeln utan att avinstallera den, och tangentbordslayouten förblir tillgänglig.

Att välja ett inmatningsspråk ändrar inte skrivbordsspråket. Omvänt lägger valet av japanska, koreanska eller kinesiska under _Setup > Region > Language_ till dess inmatningsmetod när du inte har någon ännu.

### Växla medan du skriver

Skrivandet börjar i latinskt läge.

| Tangent | Vad den gör |
| --- | --- |
| `Super + I` | Växlar till nästa inmatningsmetod eller tangentbordslayout |
| `Super + Shift + I` | Växlar tillbaka, så med tre konfigurerade kan du röra dig mellan två grannar |
| Tryck på `Shift` för sig | Kliver ur en inmatningsmetod som Pinyin till latinska bokstäver, och tillbaka igen vid nästa tryck, på samma sätt som Sogou, Microsoft Pinyin och macOS fungerar. `Shift` plus en bokstav skriver fortfarande en versal. |
| 全角/半角 (japanska tangentbord) | Växlar japansk inmatning |
| 変換 / 無変換 (japanska tangentbord) | Slår på / av japansk inmatning |
| 한/영 (koreanska) | Slår på och av Hangul |
| 한자 (koreanska) | Konverterar till Hanja |

Med koreanska fungerar 한/영 och 한자 oavsett om ditt tangentbord har dedikerade tangenter eller skickar Right Alt och Right Ctrl för dem, som många bärbara datorer gör. Så Right Alt och Right Ctrl är inte vanliga modifieringstangenter där, och diktering växlas i stället med `Alt + Space`.

Tangentbordsindikatorn visas till höger i det övre fältet när du har fler än en tangentbordslayout eller inmatningsmetod. Klicka på den för att byta inmatningsspråk; japanska visar あ för hiragana. Om du också har flera tangentbordslayouter högerklickar du på indikatorn för att växla mellan dem.

För att välja mellan japanska teckenalternativ växlar du till japanska, skriver ett ord som `nihongo` och trycker sedan på `Space` två gånger. Tryck på `Enter` för att acceptera ditt val.

### Bra att veta

- Hangul, Zhuyin och Cangjie-tangenter förblir i sina standardpositioner även när du skriver latinska bokstäver med Dvorak, Colemak eller AZERTY. Om dina inte gör det, eftersom du lade till Hangul eller Chewing på en äldre version av Omarchy, avmarkerar du och markerar den igen under _Setup > Keyboard > Input Methods_ för att flytta dess tangenter dit. Omarchy lämnar en motor som du redan skriver med i fred.
- `Ctrl + Space` förblir tillgänglig för Tmux och Herdr, och `Shift + CapsLock` förblir compose-tangenten.
- `Super + I` fungerar tillsammans med alla Fcitx-växlingstangenter du redan använder, och dina anpassade växlingstangenter bevaras. Du kan åsidosätta snabbtangenten under _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy och Array kommer i samma paket som Cangjie och visas i _Input Methods_-väljaren.
- Inmatningsmetoder och compose-tangenten körs båda på [Fcitx5](https://fcitx-im.org/)-tjänsten som redan körs i varje session. För alternativa motorlayouter eller tangenter installerar du dess inställningsverktyg med `omarchy pkg add fcitx5-configtool` och startar det från en terminal.

### Från terminalen

`omarchy setup keyboard` och `omarchy setup input` öppnar samma väljare som menyn. För att lägga till ett språk direkt använder du `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` eller `cangjie5`.
