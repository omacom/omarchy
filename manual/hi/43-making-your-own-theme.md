# अपनी खुद की थीम बनाना

थीम `~/.config/omarchy/themes` में एक फ़ोल्डर होती है। इसका दिल रंगों की एक फ़ाइल है, `colors.toml`, जिसे Omarchy उन सभी apps के लिए मेल खाते configs में बदल देता है जिन्हें वह थीम करता है। जब तक आपकी थीम उस फ़ोल्डर के अंदर है, वह थीम चुनने के menu में शामिल रहती है।

इसे बनाने के तीन तरीके हैं:

- **किसी agent के साथ।** agents panel में _Vibe Studios > Theme_ चुनें, app launcher से Theme Studio खोलें, या `omarchy studio theme` चलाएँ, और कोई लुक, कोई मूड, या कोई जगह बताएँ। जब आपका agent थीम पर काम करता है, तब Theme Studio उसे desktop के रूप में बनाकर दिखाता है। menu और panels देखने के लिए desktop पर click करें, और केवल wallpaper देखने के लिए फिर से click करें, कोई भी रंग या wallpaper खुद बदलें, और जब वह पसंद आ जाए तो _Apply theme_ दबाएँ। _A full theme_ पर टिक करें ताकि ऐसी थीम मिले जिसमें वह सब कुछ हो जो किसी थीम में हो सकता है: light और dark, window के कोने, gaps और borders, animations, पारदर्शी terminals, menus, cursors, और logos। _In this theme_ दिखाता है कि किसी थीम में क्या है और जो कमी है उसे जोड़ता है, ताकि एक साधारण थीम बाद में बढ़ सके।
- **हाथ से।** किसी मौजूदा थीम को base बनाकर copy करें ( `/usr/share/omarchy/themes` में देखें), फिर मनचाहे ढंग से उसे बदलें।
- **Aether के साथ।** शामिल Aether application आपको रंगों के साथ खेलने और backgrounds खोजने के लिए एक सुंदर GUI का उपयोग करके नई थीम बनाने देता है। इसे apps grid से `Super + Alt + Space` पर शुरू करें।

### `colors.toml` किन चीज़ों को थीम करता है

जिस मुख्य फ़ाइल को आपको बदलना है वह `colors.toml` है। यह उस रंग समूह को तय करती है जिसका उपयोग इनके लिए configurations बनाने में होता है:

- पूरा Omarchy shell (top bar, menu, notifications, OSD, और lock screen) और Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) और btop
- Chrome और अन्य Chromium browsers
- Neovim, Helix, VSCode, और Obsidian
- Qt apps, app icons, input method, और screen-share picker
- keyboard backlight
- कई AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### लाइट मोड

यदि आप light mode थीम बना रहे हैं, तो अपनी `colors.toml` के सबसे ऊपर `mode = "light"` सेट करें। फिर वह सभी apps के लिए अपने आप light mode के साथ जुड़ जाएगी। (अपनी थीम की root में `light.mode` नाम की खाली फ़ाइल डालना भी काम करता है।)

### बूट और लॉगिन स्क्रीन

boot पर drive का password माँगने वाली स्क्रीन, और login screen, Omarchy logo को आपकी थीम के `background` पर उसके `accent` रंग में बनाती हैं, जिसमें password फ़ील्ड उसके `foreground` में और गलत password के लिए `red` होता है। उनके लिए कुछ अतिरिक्त भेजने की ज़रूरत नहीं है, लेकिन कोई थीम ऐसा कर सकती है: `splash/unlock.png` logo की जगह ले लेती है, और `splash/shutdown.png` shutdown screen के icon की जगह ले लेती है। 320 बाय 200 pixels तक की छोटी images को pixel art माना जाता है और पूरे चरणों में बड़ा किया जाता है; बड़ी images पूरी resolution पर स्मूथ रूप से render होती हैं (unlock के लिए 1920 बाय 1200 तक और shutdown के लिए 960 बाय 540 तक)। किसी एक को चलता हुआ बनाने के लिए, उसके अगले frames को उसके बगल में `unlock-2.png`, `unlock-3.png` आदि के रूप में जोड़ें (या `shutdown-2.png`), एक ही आकार के अधिकतम 16 तक: unlock तस्वीर तब चलती है जब drive unlock होता है, और shutdown तस्वीर तब तक चलती है जब तक machine बंद नहीं हो जाती। `colors.toml` के बगल में रखी `unlock.png` या `preview-unlock.png` का उपयोग नहीं होता। Apple Silicon Macs पर, drive password स्क्रीन थीम चाहे जो भी हो Omarchy का default लुक ही रखती है।

### स्टार्टअप साउंड

कोई थीम login करने पर ध्वनि से आपका स्वागत कर सकती है। अपनी थीम की root में लगभग दो सेकंड की `startup.mp3`, `startup.ogg` या `startup.wav` जोड़ें; ढाई सेकंड से आगे का हिस्सा काट दिया जाता है। Startup sounds तब तक बंद रहती हैं जब तक आप उन्हें _Appearance > Sounds > Startup_ के तहत चालू नहीं करते, जो वर्तमान थीम की ध्वनि भी बजाता है ताकि आप उसे सुन सकें। इसे फिर से सुनने के लिए, `omarchy theme startup sound play` चलाएँ।

### आइकन, कर्सर, एक स्क्रीनसेवर और फ़ॉन्ट

कोई थीम रंगों से आगे जाकर इनमें से प्रत्येक की अपनी चीज़ ला सकती है। वे तब दिखाई देती हैं जब आपकी थीम चालू होती है, और लोगों ने खुद जो चुना था वह अगली थीम के साथ वापस आ जाता है:

- `icons/` में app icons होते हैं, जो [किसी icon set](39-themes.md) की तरह व्यवस्थित होते हैं। Omarchy के पास पहले से मौजूद किसी set का उपयोग करने के लिए, इसके बजाय उसका नाम `theme.toml` में दें: `[icons]` के तहत `name = "Cutout"`।
- `cursors/` में mouse cursors होते हैं, जो किसी cursor set की तरह व्यवस्थित होते हैं।
- `screensaver/` में एक `screensaver.mp4` होता है जो loop होता है, या graphics card द्वारा बनाए जाने के लिए एक `screensaver.frag` shader होता है।
- `fonts/` में bar, menus और notifications के लिए fonts होते हैं। `family`, font का नाम, और `file`, फ़ोल्डर में उसकी फ़ाइल, किसी एक को चुनते हैं: `colors.toml` वाली थीम के लिए `shell.toml` में `[font]` के तहत, या `theme.toml` वाली थीम के लिए `[shell.font]` के तहत, जो पूरी थीम रखती है और `colors.toml` की जगह ले लेती है। terminal लोगों द्वारा चुना गया font ही रखता है, जब तक कि किसी `theme.toml` में `[terminal]` के तहत कोई `font` न हो।

### उन apps को थीम करना जिन्हें Omarchy कवर नहीं करता

यदि आप ऐसे app का उपयोग करते हैं जो ऊपर की सूची में नहीं है, तो आप template के साथ Omarchy को खुद उसे थीम करना सिखा सकते हैं। `~/.config/omarchy/themed/` में एक फ़ाइल डालें जिसका नाम उसके द्वारा बनाए जाने वाले config के नाम पर हो और उसमें `.tpl` extension हो, और config को placeholders के रूप में `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` से लेकर `{{ color15 }}` तक, और palette के बाकी हिस्सों के साथ लिखें। हर बार जब आप थीम बदलते हैं, फ़ाइल उस थीम के रंगों के साथ फिर से बन जाती है।

उस फ़ोल्डर में copy करने के लिए पूरी तरह commented `alacritty.toml.tpl.sample` मौजूद है। इसमें हर वह variable सूचीबद्ध है जिसका आप उपयोग कर सकते हैं, साथ ही उन apps के लिए `_strip` और `_rgb` modifiers भी हैं जो अपने रंग बिना `#` के या decimal RGB के रूप में चाहते हैं। आपके templates को Omarchy के अपने templates से ज़्यादा प्राथमिकता मिलती है, इसलिए आप इसका उपयोग यह बदलने के लिए भी कर सकते हैं कि किसी built-in app को कैसे थीम किया जाए।

### अपनी थीम बाँटना

अपनी थीम साझा करने के लिए, उसे GitHub जैसे किसी public git server पर रखें। फिर लोग उस URL के साथ Omarchy menu (`Super + Space`) में _Appearance > Theme > Install_ का उपयोग करके उसे install कर सकते हैं।

repo का नाम `omarchy-[themename]-theme` रखें, और installation के बाद थीम थीम चुनने के menu में सही ढंग से केवल `[themename]` के रूप में दिखाई देती है। वह `[themename]` थीम की directory का नाम बन जाता है, इसलिए इसके लिए नियम हैं:

- इसकी शुरुआत किसी अक्षर, अंक, या underscore से होनी चाहिए।
- बाकी हिस्से में अक्षर, अंक, `.`, `_`, `+`, और `-` हो सकते हैं।
- बड़े अक्षर आपके लिए छोटे अक्षरों में बदल दिए जाते हैं।
- इसके अलावा कुछ भी, जैसे space, quote, या कोई गैर-अंग्रेज़ी वर्ण, install के समय अस्वीकार कर दिया जाता है।

इसलिए `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, और `omarchy-c++-theme` सभी ठीक से install होते हैं।

आप [omarchy-site repo](https://github.com/omacom-io/omarchy-site) को pull request भेजकर अपनी थीम को [अतिरिक्त थीम पेज](https://omarchy.org/themes/) पर जुड़वा सकते हैं।

### एक installed थीम में क्या हो सकता है

किसी की थीम install करने से आपका desktop कैसा दिखता है यह बदलना चाहिए, यह कभी नहीं कि वह क्या चलाता है। इसलिए Omarchy दोनों तरह की थीमों के साथ अलग व्यवहार करता है:

- **`~/.config/omarchy/themes` में खुद लिखी गई थीम** में जो चाहें रख सकते हैं। यह आपकी machine और आपकी फ़ाइल है, और Omarchy इसका सब कुछ लागू करता है।
- **`omarchy theme install` के साथ किसी और के repo से installed थीम** वह सब कुछ रखती है जो रंग है, और उन मुट्ठी भर फ़ाइलों को खो देती है जो आपकी machine पर code चलातीं।

installed थीम से क्या हटाया जाता है, और क्यों:

| File | इसे क्यों हटाया जाता है |
| --- | --- |
| कोई भी `.lua` फ़ाइल | थीम की `hyprland.lua` वह Lua है जिसे आपका compositor login पर चलाता है |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config उस program का नाम बताता है जिसे आपका terminal शुरू करता है |
| `vscode.json` | यह install किए जाने वाले VSCode extension का नाम बताता है |

जब तक थीम में `theme.toml` न हो, बाकी सब कुछ ठीक उसी तरह काम करता है जैसा थीम लेखक ने लिखा था: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds, previews, और कोई भी icons, cursors, screensaver और fonts सभी रखे जाते हैं। केवल जो हटाया गया था वही आपकी machine पर `colors.toml` से फिर से बनाया जाता है। इसलिए यदि आप कोई थीम बाँट रहे हैं, तो उसे उन फ़ाइलों के इर्द-गिर्द न बनाएँ। इसके बजाय वही लुक `theme.toml` में डालें, और वे उसे install करने वाले हर व्यक्ति के लिए काम करेंगे।

Omarchy दोनों तरहों को इससे अलग पहचानता है कि थीम के अंदर उसका अपना git repo है या नहीं, जो `omarchy theme install` clone करने पर पीछे छोड़ जाता है।

## पूरी थीम के लिए एक फ़ाइल

एक `theme.toml` सब कुछ रख सकती है: रंग, terminals कितने पारदर्शी हैं, windows का layout, gaps, कोने, shadows, animations, titlebars और picture frames, bar, menu और panels, mouse cursors, और About में logo। यह bar, dock और desktop पर icons को भी व्यवस्थित कर सकती है, और जब आप दूसरी थीम पर जाते हैं तो आपकी अपनी व्यवस्था वापस आ जाती है। फिर केवल तस्वीरें उसके बगल में रहती हैं, और पुरानी फ़ाइलों को नज़रअंदाज़ कर दिया जाता है। यह थीम के light और dark संस्करण भी रख सकती है:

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

`omarchy theme mode light` और `omarchy theme mode dark` के साथ उनके बीच स्विच करें। [हर setting यहाँ सूचीबद्ध है](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)।
