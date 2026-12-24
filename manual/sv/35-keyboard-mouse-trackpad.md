# Tangentbord, mus, styrplatta

Tangentbordslayouter och inmatningsspråk väljs från Omarchy-menyn (`Super + Space`), under _Setup > Keyboard_. Allt finare, som tangentupprepningshastighet, pekarkänslighet, naturlig rullning och styrplattegester, ställs in under _Setup > Input_, som öppnar dina inmatningsinställningar i din editor. Allt du ställer in där ersätter Omarchys standardinställningar.

## Tangentbordslayouter

Välj de layouter du skriver med, till exempel engelska och franska, under _Setup > Keyboard > Keyboard Inputs_. Valen är samma som installationsprogrammet erbjöd. Med fler än en trycker du på `Super + I` för att bläddra igenom dem och `Super + Shift + I` för att gå bakåt, eller använder tangentbordsindikatorn som visas till höger i den övre panelen.

## Finjustera tangentbord, mus och styrplatta

Hyprland låter dig konfigurera alla dina inmatningsenheter i stor detalj. Du kan ändra tangentupprepningen så att den blir supersoniskt snabb eller få styrplattan att använda naturlig rullning. Här är ett exempel på vad du kan lägga under _Setup > Input_:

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

Du kan [se alla inmatningsalternativ](https://wiki.hypr.land/Configuring/Basics/Variables/#input) i Hyprland-wikin.

### Compose-tangenten

CapsLock fungerar som en vanlig Caps Lock, och `Shift + CapsLock` är compose-tangenten, tangenten som startar [snabba emojier](10-hotkeys.md#quick-emojis) och [andra kompletteringar](10-hotkeys.md#quick-completions). Om du hellre vill ha compose-tangenten någon annanstans ersätter du `omarchy:shift_caps_compose` i `kb_options`. Det här flyttar till exempel compose-tangenten till Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Använda Alt som Super

På vissa tangentbord är det inte smidigt att använda Windows- eller Cmd-tangenten som Super. Du kan byta ut den mot Alt med den här ändringen:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Funktionstangenter

Den övre raden på ett laptoptangentbord skickar mediatangenterna (volym, ljusstyrka och så vidare) som standard, och att hålla `Fn` nedtryckt ger F1-F12. `Fn + Esc` låser det tvärtom tills du trycker på det igen.

De flesta tangentbord kommer själva ihåg det låset. ASUS-laptops och tangentbord i Apple-stil överlåter det till Linux, som startar dem på mediatangenterna vid varje uppstart. För att de i stället ska starta på F1-F12 kör du `omarchy device keyboard toprow fnkeys` (och `omarchy device keyboard toprow mediakeys` för att gå tillbaka). På vissa laptops träder det i kraft efter en omstart. Apple Silicon-Macar behåller sin egen inställning.

## Styrplattegester

Svep på styrplattan för att röra dig runt skrivbordet:

| Gest | Åtgärd |
| --- | --- |
| Tre fingrar åt vänster / höger | Föregående / nästa arbetsyta, inklusive tomma |
| Tre fingrar uppåt | Växla AI-konsolen |
| Tre fingrar nedåt | Öppna Omarchy-menyn |
| Fyra fingrar åt vänster / höger | Flytta det aktiva fönstret till föregående / nästa arbetsyta |
| Fyra fingrar nedåt | Växla helskärm |

För att ändra en avaktiverar du den under _Setup > Input_ innan du lägger till din egen [styrplattegest](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), eftersom Hyprland inte accepterar två gester med samma fingrar och riktning:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

För att stänga av alla Omarchys gester ställer du in `omarchy_default_gestures = false` nära början av `~/.config/hypr/hyprland.lua`, innan Omarchys standardinställningar läses in.

På Dell XPS-laptops med en haptisk styrplatta kan du också ställa in klickstyrkan till låg, medel eller hög under _Trigger > Hardware > Touchpad Haptics_.

## Skriva på kinesiska, japanska och koreanska

De här språken skrivs via en inmatningsmetod: du skriver ljud eller streck på ett vanligt tangentbord, och inmatningsmetoden omvandlar dem till tecken. Omarchy konfigurerar en åt dig och ger varje språk samma snabbkommandon för växling.

### Konfigurera det

Vid installationen väljer du Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) eller Hong Kong (Cangjie) när installationsprogrammet frågar efter ditt tangentbord. Omarchy konfigurerar tangentbordet och den matchande inmatningsmetoden automatiskt, även under offlinekonfigurationen vid första uppstarten.

| Val i installationsprogrammet | Inmatningsmetod |
| --- | --- |
| Japanska | Mozc |
| Japanska (US-tangentbord) | Mozc med en US-tangentbordslayout |
| Koreanska | Hangul i standardutförande med två uppsättningar |
| Kinesiska (förenklad, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, i sitt standardarrangemang för Zhuyin |
| Hongkong (Cangjie) | Cangjie, med teckenformer från Hongkong |

Efter installationen lägger du till eller tar bort inmatningsmetoder under _Setup > Keyboard > Input Methods_. Precis som _Keyboard Inputs_ öppnas väljaren inuti Omarchy-menyn med dina nuvarande val markerade. Klicka eller tryck på `Enter` för att växla ett val, och varje ändring gäller omedelbart. Att avmarkera en inmatningsmetod tar bort den från cykeln utan att avinstallera den, och tangentbordslayouten finns kvar.

Att välja ett inmatningsspråk ändrar inte skrivbordsspråket. Tvärtom lägger ett val av japanska, koreanska eller kinesiska under _Setup > Region > Language_ till dess inmatningsmetod när du ännu inte har någon.

### Växla medan du skriver

Skrivandet börjar i latinskt läge.

| Tangent | Vad den gör |
| --- | --- |
| `Super + I` | Bläddrar till nästa inmatningsmetod eller tangentbordslayout |
| `Super + Shift + I` | Bläddrar bakåt, så att du med tre konfigurerade kan röra dig mellan två grannar |
| Tryck på `Shift` för sig själv | Kliver ut ur en inmatningsmetod som Pinyin till latinska bokstäver, och tillbaka igen vid nästa tryck, på samma sätt som Sogou, Microsoft Pinyin och macOS fungerar. `Shift` plus en bokstav skriver fortfarande en versal. |
| 全角/半角 (japanska tangentbord) | Växlar japansk inmatning |
| 変換 / 無変換 (japanska tangentbord) | Slår japansk inmatning på / av |
| 한/영 (koreanska) | Slår Hangul på och av |
| 한자 (koreanska) | Konverterar till Hanja |

Med koreanska fungerar 한/영 och 한자 oavsett om ditt tangentbord har särskilda tangenter eller skickar Right Alt och Right Ctrl för dem, som många laptops gör. Därför är Right Alt och Right Ctrl inte vanliga modifierartangenter där, och diktering växlas i stället med `Alt + Space`.

Tangentbordsindikatorn visas till höger i den övre panelen när du har fler än en tangentbordslayout eller inmatningsmetod. Klicka på den för att växla inmatningsspråk; japanska visar あ för hiragana. Om du också har flera tangentbordslayouter högerklickar du på indikatorn för att bläddra igenom dem.

För att välja mellan japanska teckenalternativ växlar du till japanska, skriver ett ord som `nihongo` och trycker sedan på `Space` två gånger. Tryck på `Enter` för att acceptera ditt val.

### Bra att veta

- Hangul-, Zhuyin- och Cangjie-tangenterna stannar kvar på sina standardpositioner även när du skriver latinska bokstäver med Dvorak, Colemak eller AZERTY. Om dina inte gör det, eftersom du lade till Hangul eller Chewing på en äldre version av Omarchy, avmarkerar du den och markerar den igen under _Setup > Keyboard > Input Methods_ för att flytta dess tangenter dit. Omarchy lämnar en motor som du redan skriver med i fred.
- `Ctrl + Space` finns kvar för Tmux och Herdr, och `Shift + CapsLock` förblir compose-tangenten.
- `Super + I` fungerar tillsammans med alla Fcitx-växlingstangenter du redan använder, och dina egna växlingstangenter bevaras. Du kan åsidosätta snabbkommandot under _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy och Array ingår i samma paket som Cangjie och visas i väljaren _Input Methods_.
- Både inmatningsmetoder och compose-tangenten körs på tjänsten [Fcitx5](https://fcitx-im.org/) som redan körs i varje session. För alternativa motorlayouter eller tangenter installerar du dess inställningsverktyg med `omarchy pkg add fcitx5-configtool` och startar det från en terminal.

### Från terminalen

`omarchy setup keyboard` och `omarchy setup input` öppnar samma väljare som menyn. För att lägga till ett språk direkt använder du `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` eller `cangjie5`.
