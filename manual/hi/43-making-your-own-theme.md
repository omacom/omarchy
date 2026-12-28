# अपनी खुद की थीम बनाना

थीम `~/.config/omarchy/themes` में मौजूद एक फ़ोल्डर होती है। इसका दिल रंगों वाली एक फ़ाइल, `colors.toml`, होती है, जिसे Omarchy हर उस app के लिए मेल खाते configs में बदल देता है जिसे वह थीम करता है। जब तक आपकी थीम उस फ़ोल्डर के अंदर है, वह थीम चयन menu में शामिल रहती है।

इसे बनाने के तीन तरीके हैं:

- **किसी agent के साथ।** agents panel में _Vibe Studios > Theme_ चुनें, app launcher से Theme Studio खोलें, या `omarchy studio theme` चलाएँ, और किसी look, mood या जगह का वर्णन करें। जब आपका agent उस पर काम करता है, Theme Studio थीम को desktop के रूप में बनाता है। menu और panels देखने के लिए desktop पर click करें, और केवल wallpaper देखने के लिए फिर से click करें, कोई भी रंग या wallpaper खुद बदलें, और जब वह आपको पसंद आ जाए तो _Apply theme_ दबाएँ। वह थीम पाने के लिए _A full theme_ पर टिक करें जिसमें वह सब कुछ हो जो किसी थीम में हो सकता है: light और dark, window के कोने, gaps और borders, animations, पारदर्शी terminals, menus, cursors और logos। _In this theme_ दिखाता है कि किसी थीम में क्या है और जो नहीं है उसे जोड़ देता है, ताकि एक साधारण थीम बाद में बढ़ सके।
- **हाथ से।** मौजूदा थीमों में से किसी एक को base के रूप में copy करें (`/usr/share/omarchy/themes` में देखें), फिर अपनी खुशी के अनुसार उसमें फेरबदल करें।
- **Aether के साथ।** शामिल Aether application आपको रंगों के साथ खेलने और backgrounds खोजने के लिए एक सुंदर GUI का उपयोग करके नई थीम बनाने देता है। इसे `Super + Alt + Space` पर apps grid से शुरू करें।

### `colors.toml` क्या-क्या थीम करता है

जिस मुख्य फ़ाइल में आपको फेरबदल करना है वह `colors.toml` है। यह वह color set परिभाषित करती है जिसका उपयोग इनके लिए configurations बनाने में होता है:

- पूरा Omarchy shell (top bar, menu, notifications, OSD और lock screen) और Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) और btop
- Chrome और अन्य Chromium browsers
- Neovim, Helix, VSCode और Obsidian
- Qt apps, app icons, input method और screen-share picker
- keyboard backlight
- कई AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Light मोड

यदि आप light mode थीम बना रहे हैं, तो अपनी `colors.toml` के सबसे ऊपर `mode = "light"` सेट करें। फिर वह सभी apps के लिए अपने-आप light mode के साथ जुड़ जाएगी। (अपनी थीम की root में `light.mode` नाम की एक खाली फ़ाइल डालना भी काम करता है।)

### Boot और login screens

Boot पर drive password माँगने वाली screen और login screen, Omarchy logo को आपकी थीम के `background` पर उसके `accent` रंग में बनाती हैं, जिसमें password field उसके `foreground` में और गलत password के लिए `red` होता है। उनके लिए कुछ अतिरिक्त भेजने की जरूरत नहीं है, लेकिन थीम ऐसा कर सकती है: `splash/unlock.png` logo की जगह ले लेती है, और `splash/shutdown.png` shutdown screen के icon की। उन्हें अधिकतम 320 गुणा 200 pixels और 16 रंगों के pixel art के रूप में बनाएँ। बड़ी images को उस आकार तक छोटा कर दिया जाता है। `colors.toml` के बगल में मौजूद `unlock.png` या `preview-unlock.png` का उपयोग नहीं होता। Apple Silicon Macs पर, drive password screen थीम चाहे जो भी हो Omarchy के default look को ही रखती है।

### Startup ध्वनि

थीम login करने पर ध्वनि के साथ आपका स्वागत कर सकती है। अपनी थीम की root में लगभग दो seconds की `startup.mp3`, `startup.ogg` या `startup.wav` जोड़ें; ढाई seconds से आगे की हर चीज़ काट दी जाएगी। Startup ध्वनियाँ तब तक बंद रहती हैं जब तक आप उन्हें _Appearance > Sounds > Startup_ के अंतर्गत चालू नहीं करते, जो वर्तमान थीम की ध्वनि भी बजाता है ताकि आप उसे सुन सकें। इसे फिर से सुनने के लिए, `omarchy theme startup sound play` चलाएँ।

### Icons, cursors, एक screensaver और fonts

थीम रंगों से आगे बढ़कर इनमें से प्रत्येक की अपनी चीजें भी ला सकती है। वे तब दिखती हैं जब आपकी थीम चालू होती है, और लोगों ने खुद जो चुना था वह अगली थीम के साथ वापस आ जाता है:

- `icons/` में app icons होते हैं, जिन्हें [icon set](39-themes.md) की तरह व्यवस्थित किया जाता है।
- `cursors/` में mouse cursors होते हैं, जिन्हें cursor set की तरह व्यवस्थित किया जाता है।
- `screensaver/` में एक `screensaver.mp4` होता है जो loop होता है, या graphics card द्वारा बनाए जाने के लिए एक `screensaver.frag` shader होता है।
- `fonts/` में bar, menus और notifications के लिए fonts होते हैं। `family`, font का नाम, और `file`, फ़ोल्डर में उसकी फ़ाइल, किसी एक को चुनते हैं: `colors.toml` वाली थीम के लिए `shell.toml` में `[font]` के अंतर्गत, या `theme.toml` वाली थीम के लिए `[shell.font]` के अंतर्गत, जो पूरी थीम रखती है और `colors.toml` की जगह लेती है। terminal लोगों द्वारा चुने गए font को ही रखता है, जब तक कि `theme.toml` में `[terminal]` के अंतर्गत कोई `font` न हो।

### उन apps को थीम करना जिन्हें Omarchy कवर नहीं करता

यदि आप ऐसे app का उपयोग करते हैं जो ऊपर दी गई list में नहीं है, तो आप template के साथ Omarchy को उसे खुद थीम करना सिखा सकते हैं। `~/.config/omarchy/themed/` में एक फ़ाइल डालें जिसका नाम वह config हो जिसे वह बनाता है, साथ में `.tpl` extension, और config को `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` से लेकर `{{ color15 }}` तक और palette के बाकी हिस्सों को placeholders के रूप में लिखें। हर बार जब आप थीम बदलते हैं, फ़ाइल उस थीम के रंगों के साथ फिर से बन जाती है।

उस फ़ोल्डर में copy करने के लिए एक पूरी तरह commented `alacritty.toml.tpl.sample` मौजूद है। इसमें हर वह variable सूचीबद्ध है जिसका आप उपयोग कर सकते हैं, साथ में उन apps के लिए `_strip` और `_rgb` modifiers भी हैं जो अपने रंगों को `#` के बिना या decimal RGB के रूप में चाहते हैं। आपके templates को Omarchy के अपने templates पर प्राथमिकता मिलती है, इसलिए आप इसका उपयोग यह बदलने के लिए भी कर सकते हैं कि built-in app को कैसे थीम किया जाता है।

### अपनी थीम वितरित करना

अपनी थीम share करने के लिए, उसे GitHub जैसे किसी public git server पर रखें। फिर लोग उस URL के साथ Omarchy menu (`Super + Space`) में _Appearance > Theme > Install_ का उपयोग करके उसे install कर सकते हैं।

Repo का नाम `omarchy-[themename]-theme` रखें, और installation के बाद थीम चयन menu में थीम ठीक केवल `[themename]` के रूप में दिखती है। वह `[themename]` थीम का directory नाम बन जाता है, इसलिए उसके लिए नियम हैं:

- यह एक letter, digit या underscore से शुरू होना चाहिए।
- बाकी हिस्से में letters, digits, `.`, `_`, `+` और `-` हो सकते हैं।
- Capitals को आपके लिए lowercase में बदल दिया जाता है।
- बाकी कुछ भी, जैसे space, quote या non-English character, install के समय अस्वीकार कर दिया जाता है।

इसलिए `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` और `omarchy-c++-theme` सभी ठीक से install हो जाते हैं।

आप [omarchy-site repo](https://github.com/omacom-io/omarchy-site) को pull request भेजकर अपनी थीम को [अतिरिक्त थीम पेज](https://omarchy.org/themes/) पर जुड़वा सकते हैं।

### install की गई थीम में क्या-क्या हो सकता है

किसी दूसरे की थीम install करने से आपका desktop दिखने में बदलना चाहिए, कभी भी इसमें नहीं कि वह क्या चलाता है। इसलिए Omarchy दो तरह की थीमों के साथ अलग-अलग व्यवहार करता है:

- `~/.config/omarchy/themes` में **खुद आपके द्वारा लिखी गई थीम** में जो भी आप चाहें हो सकता है। यह आपकी machine और आपकी फ़ाइल है, और Omarchy इसका सब कुछ लागू करता है।
- **किसी दूसरे के repo से `omarchy theme install` द्वारा install की गई थीम** वह सब कुछ रखती है जो रंग है, और उन मुट्ठी भर फ़ाइलों को खो देती है जो आपकी machine पर code चलाएँगी।

install की गई थीम से क्या हटाया जाता है, और क्यों:

| फ़ाइल | इसे क्यों हटाया जाता है |
| --- | --- |
| कोई भी `.lua` फ़ाइल | थीम की `hyprland.lua` वह Lua है जिसे आपका compositor login पर चलाता है |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config उस program का नाम बताता है जिसे आपका terminal शुरू करता है |
| `vscode.json` | यह install करने के लिए एक VSCode extension का नाम बताता है |

जब तक थीम में `theme.toml` नहीं है, बाकी सब कुछ ठीक वैसे ही काम करता है जैसे थीम लेखक ने लिखा था: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds, previews और कोई भी icons, cursors, screensaver और fonts सभी रखे जाते हैं। जो हटाया गया था केवल वही आपकी machine पर `colors.toml` से फिर से बनाया जाता है। इसलिए यदि आप थीम वितरित कर रहे हैं, तो उसे उन फ़ाइलों के आसपास न बनाएँ। इसके बजाय वही look `theme.toml` में डालें, और वह उसे install करने वाले हर व्यक्ति के लिए काम करेगा।

Omarchy दोनों तरह की थीमों को इससे अलग पहचानता है कि थीम के अंदर उसका अपना git repo है या नहीं, जो `omarchy theme install` clone करने पर पीछे छोड़ देता है।

## पूरे थीम के लिए एक फ़ाइल

`theme.toml` में सब कुछ हो सकता है: रंग, terminals कितने पारदर्शी हैं, windows का layout, gaps, कोने, shadows, animations, titlebars और picture frames, bar, menu और panels, mouse cursors, और About में logo। यह bar, dock और desktop पर icons को भी व्यवस्थित कर सकता है, और जब आप दूसरी थीम पर स्विच करते हैं तो आपके अपने वापस आ जाते हैं। फिर केवल pictures उसके बगल में रहती हैं, और पुरानी फ़ाइलों को अनदेखा कर दिया जाता है। इसमें थीम का light और dark version भी हो सकता है:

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

इनके बीच `omarchy theme mode light` और `omarchy theme mode dark` से स्विच करें। [हर setting यहाँ सूचीबद्ध है](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)।
