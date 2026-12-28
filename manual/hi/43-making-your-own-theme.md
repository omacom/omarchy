# अपनी खुद की Theme बनाना

Theme `~/.config/omarchy/themes` में एक फ़ोल्डर होता है। इसका दिल रंगों की एक फ़ाइल, `colors.toml`, होता है, जिसे Omarchy हर उस ऐप के लिए मिलते-जुलते configs में बदल देता है जिसे वह theme करता है। जब तक आपकी theme उस फ़ोल्डर के अंदर है, वह theme चयन मेनू में शामिल रहती है।

इसे बनाने के तीन तरीके हैं:

- **किसी agent के साथ।** agents पैनल में _Vibe Studios > Theme_ चुनें, ऐप लॉन्चर से Theme Studio खोलें, या `omarchy studio theme` चलाएँ, और किसी लुक, किसी मूड, या किसी जगह का वर्णन करें। आपका agent जब उस पर काम करता है, Theme Studio theme को desktop की तरह बनाता है। मेनू और पैनल देखने के लिए desktop पर क्लिक करें, और सिर्फ़ wallpaper देखने के लिए फिर से क्लिक करें, कोई भी रंग या wallpaper खुद बदलें, और जब वह पसंद आ जाए तो _Apply theme_ दबाएँ। ऐसी theme पाने के लिए _A full theme_ पर टिक करें जिसमें वह सब कुछ हो जो एक theme में हो सकता है: light और dark, विंडो के कोने, gaps और borders, animations, पारदर्शी terminals, मेनू, cursors, और logos। _In this theme_ दिखाता है कि theme में क्या है और जो कमी है उसे जोड़ता है, ताकि एक साधारण theme बाद में बढ़ सके।
- **हाथ से।** मौजूदा themes में से किसी एक को आधार के रूप में कॉपी करें (`/usr/share/omarchy/themes` में देखें), फिर अपनी खुशी के हिसाब से उसमें बदलाव करें।
- **Aether के साथ।** शामिल Aether ऐप्लिकेशन आपको रंगों के साथ खेलने और backgrounds खोजने के लिए एक सुंदर GUI का इस्तेमाल करके एक नई theme बनाने देता है। इसे `Super + Alt + Space` पर ऐप्स ग्रिड से शुरू करें।

### `colors.toml` क्या theme करता है

जिस मुख्य फ़ाइल में आपको बदलाव करना है वह `colors.toml` है। यह उस रंग सेट को परिभाषित करती है जिसका इस्तेमाल इनके लिए configurations बनाने में होता है:

- पूरा Omarchy shell (टॉप बार, मेनू, notifications, OSD, और lock screen) और Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) और btop
- Chrome और अन्य Chromium browsers
- Neovim, Helix, VSCode, और Obsidian
- Qt ऐप्स, ऐप आइकन, input method, और screen-share picker
- keyboard backlight
- कई AI टूल (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

अगर आप light mode theme बना रहे हैं, तो अपनी `colors.toml` के सबसे ऊपर `mode = "light"` सेट करें। फिर वह सभी ऐप्स के लिए अपने-आप light mode के साथ जुड़ जाएगी। (अपनी theme के root में `light.mode` नाम की खाली फ़ाइल डालना भी काम करता है।)

### Boot और login screens

Boot पर drive password माँगने वाली screen, और login screen, आपकी theme के `background` पर उसके `accent` रंग में Omarchy logo बनाती हैं, जिसमें password फ़ील्ड उसके `foreground` में होता है और गलत password के लिए `red` होता है। उनके लिए कुछ अतिरिक्त भेजने की ज़रूरत नहीं है, लेकिन theme यह कर सकती है: एक `splash/unlock.png` logo की जगह ले लेती है, और एक `splash/shutdown.png` shutdown screen के आइकन की। उन्हें 320 गुणा 200 pixels तक और 16 रंगों की pixel art के रूप में बनाएँ। बड़ी वाली उसी आकार में सिकोड़ दी जाती हैं। `colors.toml` के बगल में रखी `unlock.png` या `preview-unlock.png` का इस्तेमाल नहीं होता। Apple Silicon Macs पर, drive password screen theme चाहे जो भी हो Omarchy के default लुक को ही रखती है।

### Startup sound

Theme login करने पर किसी ध्वनि से आपका स्वागत कर सकती है। अपनी theme के root में लगभग दो सेकंड की `startup.mp3`, `startup.ogg` या `startup.wav` जोड़ें; ढाई सेकंड से आगे का हिस्सा काट दिया जाता है। Startup ध्वनियाँ तब तक बंद रहती हैं जब तक आप उन्हें _Appearance > Sounds > Startup_ के तहत चालू नहीं करते, जो वर्तमान theme की ध्वनि भी बजाता है ताकि आप उसे सुन सकें। उसे फिर से सुनने के लिए, `omarchy theme startup sound play` चलाएँ।

### Icons, cursors, एक screensaver और fonts

Theme रंगों से आगे बढ़कर इनमें से हर चीज़ का अपना संस्करण ला सकती है। जब आपकी theme चालू होती है तो वे दिखते हैं, और लोगों ने खुद जो चुना था वह अगली theme के साथ वापस आ जाता है:

- `icons/` में ऐप आइकन होते हैं, [आइकन सेट](39-themes.md) की तरह व्यवस्थित।
- `cursors/` में mouse cursors होते हैं, cursor सेट की तरह व्यवस्थित।
- `screensaver/` में एक `screensaver.mp4` होता है जो loop होता है, या graphics card के लिए बनाने के लिए एक `screensaver.frag` shader होता है।
- `fonts/` में बार, मेनू और notifications के लिए fonts होते हैं। `family`, font का नाम, और `file`, फ़ोल्डर में उसकी फ़ाइल, एक को चुनते हैं: `colors.toml` वाली theme के लिए `shell.toml` में `[font]` के तहत, या `theme.toml` वाली theme के लिए `[shell.font]` के तहत, जो पूरी theme को रखता है और `colors.toml` की जगह लेता है। Terminal वह font रखता है जो लोगों ने चुना था।

### उन ऐप्स को theme करना जिन्हें Omarchy कवर नहीं करता

अगर आप ऐसे ऐप का इस्तेमाल करते हैं जो ऊपर की सूची में नहीं है, तो आप template के साथ Omarchy को खुद उसे theme करना सिखा सकते हैं। `~/.config/omarchy/themed/` में उस config के नाम पर एक फ़ाइल डालें जो वह बनाता है, साथ में `.tpl` extension, और config को `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` से लेकर `{{ color15 }}` तक, और palette के बाकी हिस्सों को placeholders के रूप में लिखें। हर बार जब आप themes बदलते हैं, फ़ाइल उस theme के रंगों के साथ फिर से बन जाती है।

उस फ़ोल्डर में कॉपी करने के लिए पूरी तरह commented `alacritty.toml.tpl.sample` है। यह हर उस variable को सूचीबद्ध करता है जिसका आप इस्तेमाल कर सकते हैं, साथ ही उन ऐप्स के लिए `_strip` और `_rgb` modifiers भी जो अपने रंगों को `#` के बिना या decimal RGB के रूप में चाहते हैं। आपके templates Omarchy के अपने templates से ज़्यादा प्राथमिकता लेते हैं, इसलिए आप इसका इस्तेमाल यह override करने के लिए भी कर सकते हैं कि कोई built-in ऐप कैसे theme होता है।

### अपनी theme वितरित करना

अपनी theme साझा करने के लिए, उसे किसी public git server पर रखें, जैसे GitHub। फिर लोग Omarchy मेनू (`Super + Space`) में _Appearance > Theme > Install_ का इस्तेमाल करके उस URL से उसे install कर सकते हैं।

Repo का नाम `omarchy-[themename]-theme` रखें, और theme installation के बाद theme चयन मेनू में सही ढंग से सिर्फ़ `[themename]` के रूप में दिखती है। वह `[themename]` theme का directory नाम बन जाता है, इसलिए उसके लिए नियम हैं:

- यह किसी letter, digit, या underscore से शुरू होना चाहिए।
- बाकी हिस्से में letters, digits, `.`, `_`, `+`, और `-` हो सकते हैं।
- Capitals आपके लिए lowercase में बदल दिए जाते हैं।
- कोई और चीज़, जैसे space, quote, या गैर-अंग्रेज़ी अक्षर, install के समय अस्वीकार कर दी जाती है।

इसलिए `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, और `omarchy-c++-theme` सभी ठीक से install हो जाते हैं।

आप [omarchy-site repo](https://github.com/omacom-io/omarchy-site) को pull request भेजकर अपनी theme को [अतिरिक्त themes पेज](https://omarchy.org/themes/) पर जुड़वा सकते हैं।

### एक installed theme में क्या हो सकता है

किसी की theme install करने से आपका desktop कैसा दिखता है, यह बदलना चाहिए, कभी भी वह नहीं जो वह चलाता है। इसलिए Omarchy दो तरह की themes के साथ अलग व्यवहार करता है:

- `~/.config/omarchy/themes` में **खुद लिखी हुई theme** में जो चाहे हो सकता है। यह आपकी machine है और आपकी फ़ाइल है, और Omarchy उसका सब कुछ लागू करता है।
- `omarchy theme install` के साथ **किसी और के repo से install की गई theme** वह सब कुछ रखती है जो रंग है, और उन मुट्ठी भर फ़ाइलों को खो देती है जो आपकी machine पर code चलाएँगी।

Installed theme से क्या हटाया जाता है, और क्यों:

| फ़ाइल | इसे क्यों हटाया जाता है |
| --- | --- |
| कोई भी `.lua` फ़ाइल | Theme की `hyprland.lua` वह Lua है जिसे आपका compositor login पर चलाता है |
| Terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Terminal config उस प्रोग्राम का नाम बताता है जिसे आपका terminal शुरू करता है |
| `vscode.json` | यह install करने के लिए किसी VSCode extension का नाम बताता है |

जब तक theme में `theme.toml` नहीं है, बाकी सब कुछ ठीक वैसे ही काम करता है जैसे theme लेखक ने लिखा था: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds, previews, और कोई भी icons, cursors, screensaver और fonts सभी रखे जाते हैं। जो हटाया गया था सिर्फ़ वही आपकी machine पर `colors.toml` से फिर से बनाया जाता है। इसलिए अगर आप theme वितरित कर रहे हैं, तो उसे उन फ़ाइलों के इर्द-गिर्द न बनाएँ। वही लुक इसके बजाय `theme.toml` में डालें, और वे हर उस व्यक्ति के लिए काम करेंगे जो उसे install करता है।

Omarchy दोनों तरह को इससे अलग पहचानता है कि theme के अंदर उसका अपना git repo है या नहीं, जो `omarchy theme install` clone करते समय पीछे छोड़ देता है।

## पूरी theme के लिए एक फ़ाइल

`theme.toml` सब कुछ रख सकता है: रंग, terminals कितने पारदर्शी हैं, windows का layout, gaps, कोने, shadows, animations, titlebars और picture frames, बार, मेनू और पैनल, mouse cursors, और About में logo। फिर सिर्फ़ तस्वीरें उसके बगल में रहती हैं, और पुरानी फ़ाइलों को अनदेखा कर दिया जाता है। यह theme का light और dark संस्करण भी रख सकता है:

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

`omarchy theme mode light` और `omarchy theme mode dark` के साथ उनके बीच बदलें। [हर सेटिंग यहाँ सूचीबद्ध है](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)।
