# अपना खुद का Theme बनाना

Theme `~/.config/omarchy/themes` में एक फ़ोल्डर है। इसका दिल रंगों की एक फ़ाइल है, `colors.toml`, जिसे Omarchy हर उस app के लिए matching configs में बदल देता है जिसे वो theme करता है। जब तक आपका theme उस फ़ोल्डर के अंदर है, वो theme selection menu में शामिल रहता है।

इसे बनाने के तीन तरीके हैं:

- **Agent के साथ।** Agents panel में _Vibe Studios > Theme_ चुनें, app launcher से Theme Studio खोलें, या `omarchy studio theme` चलाएं, और कोई look, कोई mood या कोई जगह बताएं। Theme Studio theme को desktop के रूप में बनाता है जबकि आपका agent उस पर काम करता है। उसे windows, menu और panels, और सिर्फ़ wallpaper के बीच switch करें, कोई भी color या wallpaper खुद बदलें, और जब पसंद आ जाए तो _Apply theme_ दबाएं। _Full theme_ चुनें ताकि आपको वो सब कुछ मिले जो एक theme में हो सकता है: light और dark, window corners, gaps और borders, animations, see-through terminals, menus, cursors और logos। _Add to this theme_ वो जोड़ता है जो theme में नहीं है, ताकि एक simple theme बाद में बढ़ सके।
- **हाथ से।** किसी मौजूदा theme को base के रूप में copy करें (`/usr/share/omarchy/themes` में देखें), फिर अपनी खुशी के हिसाब से tweak करें।
- **Aether के साथ।** शामिल Aether application आपको colors के साथ खेलने और backgrounds खोजने के लिए एक प्यारे GUI का इस्तेमाल करके नया theme बनाने देता है। उसे apps grid से `Super + Alt + Space` पर शुरू करें।

### colors.toml क्या theme करता है

मुख्य फ़ाइल जिसे आपको tweak करना है वो `colors.toml` है। यह उस color set को define करता है जिसका इस्तेमाल इनके लिए configurations generate करने में होता है:

- पूरा Omarchy shell (top bar, menu, notifications, OSD और lock screen) और Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) और btop
- Chrome और अन्य Chromium browsers
- Neovim, Helix, VSCode और Obsidian
- Qt apps, app icons, input method और screen-share picker
- Keyboard backlight
- कई AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

अगर आप light mode theme बना रहे हैं, तो अपने `colors.toml` के सबसे ऊपर `mode = "light"` set करें। फिर वो अपने आप सभी apps के लिए light mode के साथ paired हो जाएगा। (अपने theme के root में `light.mode` नाम की खाली फ़ाइल डालना भी काम करता है।)

### Boot और login screens

Boot पर drive password मांगने वाली screen और login screen Omarchy logo को आपके theme के `accent` color में उसके `background` पर बनाती हैं, जिसमें password field उसके `foreground` में होता है और ग़लत password के लिए `red` होता है। उनके लिए कुछ अतिरिक्त ship करने की ज़रूरत नहीं है, लेकिन एक theme ऐसा कर सकता है: `splash/unlock.png` logo की जगह ले लेता है, और `splash/shutdown.png` shutdown screen के icon की जगह लेता है। 320 by 200 pixels तक की छोटी images को pixel art माना जाता है और पूरे steps में बड़ा किया जाता है; बड़ी images full resolution पर smoothly render होती हैं (unlock के लिए 1920 by 1200 तक और shutdown के लिए 960 by 540 तक)। किसी एक को चलाने के लिए, उसके अगले frames उसके बगल में `unlock-2.png`, `unlock-3.png` आदि के रूप में जोड़ें (या `shutdown-2.png`), एक ही size के 16 तक: unlock picture तब चलता है जब drive unlock होता है, और shutdown picture तब तक चलता है जब तक machine बंद न हो जाए। `colors.toml` के बगल में रखा `unlock.png` या `preview-unlock.png` इस्तेमाल नहीं होता। Apple Silicon Macs पर, drive password screen theme चाहे जो भी हो, Omarchy का default look ही बनाए रखती है।

### Startup sound

Theme login करने पर किसी sound के साथ आपका स्वागत कर सकता है। अपने theme के root में लगभग दो seconds का `startup.mp3`, `startup.ogg` या `startup.wav` जोड़ें; ढाई seconds से आगे का कोई भी हिस्सा काट दिया जाता है। Startup sounds तब तक बंद रहते हैं जब तक आप उन्हें _Appearance > Sounds > Startup_ के तहत चालू न करें, जो current theme की sound भी बजाता है ताकि आप उसे सुन सकें। उसे फिर से सुनने के लिए, `omarchy theme startup sound play` चलाएं।

### Icons, cursors, एक screensaver और fonts

Theme colors से आगे बढ़कर इनमें से हर चीज़ के अपने versions भी ला सकता है। वे तब तक दिखते हैं जब तक आपका theme चालू है, और लोगों ने खुद जो चुना था वो अगले theme के साथ वापस आ जाता है:

- `icons/` में app icons होते हैं, जो [icon set](39-themes.md) की तरह रखे जाते हैं। Omarchy के पास पहले से मौजूद किसी set का इस्तेमाल करने के लिए, इसके बजाय उसे `theme.toml` में नाम दें: `[icons]` के तहत `name = "Cutout"`। दोनों होने पर, आपके icons उस set के ऊपर जाते हैं।
- `cursors/` में mouse cursors होते हैं, जो cursor set की तरह रखे जाते हैं।
- `screensaver/` में एक `screensaver.mp4` होता है जो loop होता है, या एक `screensaver.frag` shader होता है जिसे graphics card बनाता है।
- `fonts/` में bar, menus और notifications के लिए fonts होते हैं। `family`, font का नाम, और `file`, फ़ोल्डर में उसकी फ़ाइल, एक को चुनते हैं: `colors.toml` वाले theme के लिए `shell.toml` में `[font]` के तहत, या `theme.toml` वाले theme के लिए `[shell.font]` के तहत, जो पूरे theme को रखता है और `colors.toml` की जगह लेता है। Terminal लोगों द्वारा चुना गया font ही रखता है, जब तक कि `theme.toml` में `[terminal]` के तहत कोई `font` न हो।

### उन apps को theme करना जिन्हें Omarchy cover नहीं करता

अगर आप कोई ऐसा app इस्तेमाल करते हैं जो ऊपर दी गई list में नहीं है, तो आप template के साथ Omarchy को खुद उसे theme करना सिखा सकते हैं। `~/.config/omarchy/themed/` में एक फ़ाइल डालें जिसका नाम उसके द्वारा generate किए जाने वाले config के नाम पर हो और उसमें `.tpl` extension हो, और config को `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` से लेकर `{{ color15 }}` तक, और palette के बाकी हिस्सों को placeholders के रूप में लिखकर बनाएं। हर बार जब आप themes switch करते हैं, फ़ाइल उस theme के colors के साथ फिर से generate हो जाती है।

उस फ़ोल्डर में पूरी तरह commented `alacritty.toml.tpl.sample` है जिससे आप copy कर सकते हैं। इसमें हर वो variable सूचीबद्ध है जिसका आप इस्तेमाल कर सकते हैं, साथ ही उन apps के लिए `_strip` और `_rgb` modifiers भी हैं जो अपने colors को `#` के बिना या decimal RGB के रूप में चाहते हैं। आपके templates को Omarchy के अपने templates से ज़्यादा priority मिलती है, इसलिए आप इसका इस्तेमाल किसी built-in app के theme होने के तरीके को override करने के लिए भी कर सकते हैं।

### अपना theme distribute करना

अपना theme share करने के लिए, उसे GitHub जैसे किसी public git server पर रखें। फिर लोग Omarchy menu (`Super + Space`) में _Appearance > Theme > Install_ का इस्तेमाल करके उस URL के साथ उसे install कर सकते हैं।

Repo का नाम `omarchy-[themename]-theme` रखें, और installation के बाद theme selection menu में theme सही तरीके से सिर्फ़ `[themename]` के रूप में दिखेगा। वो `[themename]` theme का directory name बन जाता है, इसलिए इसके लिए नियम हैं:

- इसकी शुरुआत किसी letter, digit या underscore से होनी चाहिए।
- बाकी हिस्से में letters, digits, `.`, `_`, `+` और `-` हो सकते हैं।
- Capitals आपके लिए lowercase कर दिए जाते हैं।
- बाकी कुछ भी, जैसे space, quote या non-English character, install के समय मना कर दिया जाता है।

इसलिए `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` और `omarchy-c++-theme` सभी ठीक से install हो जाते हैं।

आप [omarchy-site repo](https://github.com/omacom-io/omarchy-site) को pull request भेजकर अपने theme को [extra themes page](https://omarchy.org/themes/) में जुड़वा सकते हैं।

### Installed theme में क्या हो सकता है

किसी के theme को install करने से आपके desktop का look बदलना चाहिए, कभी भी वो नहीं जो वो चलाता है। इसलिए Omarchy दोनों तरह के themes के साथ अलग-अलग व्यवहार करता है:

- **`~/.config/omarchy/themes` में खुद आपके द्वारा लिखा गया theme** उसमें जो चाहे रख सकता है। यह आपकी machine और आपकी फ़ाइल है, और Omarchy इसका सारा हिस्सा apply करता है।
- **`omarchy theme install` के साथ किसी और के repo से install किया गया theme** वो सब कुछ रखता है जो color है, और उन मुट्ठी भर फ़ाइलों को खो देता है जो आपकी machine पर code चलातीं।

Installed theme से क्या हटाया जाता है, और क्यों:

| File | इसे क्यों हटाया जाता है |
| --- | --- |
| कोई भी `.lua` फ़ाइल | Theme की `hyprland.lua` वो Lua है जिसे आपका compositor login पर चलाता है |
| Terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal config उस program का नाम बताता है जिसे आपका terminal शुरू करता है |
| `vscode.json` | यह install किए जाने वाले VSCode extension का नाम बताता है |

जब तक theme में `theme.toml` न हो, बाकी सब कुछ ठीक वैसा ही काम करता है जैसा theme author ने लिखा था: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds, previews, और कोई भी icons, cursors, screensaver और fonts सभी रखे जाते हैं। सिर्फ़ जो हटाया गया था वही आपकी machine पर `colors.toml` से फिर से generate होता है। इसलिए अगर आप theme distribute कर रहे हैं, तो उसे उन फ़ाइलों के इर्द-गिर्द न बनाएं। इसके बजाय वही looks `theme.toml` में रखें, और वे हर उस व्यक्ति के लिए काम करेंगे जो उसे install करता है।

Omarchy दोनों तरहों को इससे अलग पहचानता है कि theme के अंदर उसका अपना git repo है या नहीं, जो वही है जो `omarchy theme install` clone करते समय पीछे छोड़ देता है।

## पूरे theme के लिए एक फ़ाइल

`theme.toml` सब कुछ रख सकता है: colors, terminals कितने see-through हैं, windows का layout, gaps, corners, shadows, animations, titlebars और picture frames, bar, menu और panels, mouse cursors, और About में logo। यह bar, dock और desktop पर icons को arrange भी कर सकता है, और जब आप किसी दूसरे theme पर switch करते हैं तो आपके अपने वापस आ जाते हैं। फिर सिर्फ़ pictures उसके बगल में रहती हैं, और पुरानी फ़ाइलों को ignore कर दिया जाता है। यह theme के light और dark version को भी रख सकता है:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

`omarchy theme mode light` और `omarchy theme mode dark` के साथ उनके बीच switch करें। [हर setting यहाँ सूचीबद्ध है](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)।
