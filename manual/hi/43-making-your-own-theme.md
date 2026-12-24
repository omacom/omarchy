# अपनी खुद की थीम बनाना

थीम `~/.config/omarchy/themes` में रखा एक फ़ोल्डर होती है। इसका दिल रंगों वाली एक फ़ाइल, `colors.toml`, होती है, जिसे Omarchy हर उस app के लिए matching configs में बदल देता है जिसे वह थीम करता है। जब तक आपकी थीम उस फ़ोल्डर के अंदर है, वह थीम चुनने वाले menu में शामिल रहती है।

इसे बनाने के तीन तरीके हैं:

- **किसी agent के साथ।** agents panel में _Make something cool > Theme_ चुनें, app launcher से Theme Studio खोलें, या `omarchy studio theme` चलाएँ, और कोई look, कोई mood, या कोई जगह बताएँ। जब आपका agent उस पर काम करता है, Theme Studio थीम को एक desktop की तरह बनाकर दिखाता है। windows के बिना wallpaper देखने के लिए desktop पर click करें, कोई भी रंग या wallpaper खुद बदलें, और जब वह आपको पसंद आ जाए तो _Apply theme_ दबाएँ।
- **हाथ से।** किसी मौजूदा थीम को base बनाकर copy करें ( `/usr/share/omarchy/themes` में देखें), फिर अपनी खुशी के हिसाब से उसे बदलते रहें।
- **Aether के साथ।** शामिल Aether application आपको रंगों के साथ खेलने और backgrounds खोजने के लिए एक खूबसूरत GUI का इस्तेमाल करके नई थीम बनाने देता है। इसे `Super + Alt + Space` पर apps grid से शुरू करें।

### `colors.toml` किस-किसको थीम करती है

जिस मुख्य फ़ाइल को आपको बदलना है वह `colors.toml` है। यह उस रंग set को define करती है जिसका इस्तेमाल इनके लिए configurations बनाने में होता है:

- पूरा Omarchy shell (top bar, menu, notifications, OSD, और lock screen) और Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) और btop
- Chrome और दूसरे Chromium browsers
- Neovim, Helix, VSCode, और Obsidian
- Qt apps, app icons, input method, और screen-share picker
- keyboard backlight
- कई AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

अगर आप light mode थीम बना रहे हैं, तो अपनी `colors.toml` के सबसे ऊपर `mode = "light"` set करें। फिर वह सभी apps के लिए अपने आप light mode के साथ pair हो जाएगी। (अपनी थीम की root में `light.mode` नाम की एक खाली फ़ाइल डालना भी काम करता है।)

### Boot और login screens

boot पर drive का password माँगने वाली screen, और login screen, आपकी थीम के `background` पर उसके `accent` रंग में Omarchy logo बनाती हैं, जिसमें password field उसके `foreground` में होता है और गलत password के लिए `red` होता है। उनके लिए आपको कुछ extra ship करने की ज़रूरत नहीं है, और थीम की `unlock.png` या `preview-unlock.png` इस्तेमाल नहीं होती। Apple Silicon Macs पर, drive password screen थीम चाहे जो भी हो, Omarchy का default look ही बनाए रखती है।

### उन apps को थीम करना जिन्हें Omarchy cover नहीं करता

अगर आप कोई ऐसा app इस्तेमाल करते हैं जो ऊपर वाली list में नहीं है, तो आप एक template के साथ Omarchy को खुद उसे थीम करना सिखा सकते हैं। `~/.config/omarchy/themed/` में उस config के नाम पर एक फ़ाइल डालें जो वह बनाती है, साथ में `.tpl` extension लगाएँ, और config को `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` से लेकर `{{ color15 }}` तक, और palette के बाकी हिस्सों को placeholders के रूप में लिखें। हर बार जब आप थीम बदलते हैं, फ़ाइल उस थीम के रंगों के साथ फिर से बन जाती है।

उस फ़ोल्डर में पूरी तरह commented `alacritty.toml.tpl.sample` है जिसे copy करके शुरुआत कर सकते हैं। इसमें हर वह variable listed है जिसका आप इस्तेमाल कर सकते हैं, साथ में उन apps के लिए `_strip` और `_rgb` modifiers भी हैं जो अपने रंगों को `#` के बिना या decimal RGB के रूप में चाहते हैं। आपके templates को Omarchy के अपने templates से ज़्यादा priority मिलती है, इसलिए आप इसका इस्तेमाल किसी built-in app के थीम होने के तरीके को override करने के लिए भी कर सकते हैं।

### अपनी थीम distribute करना

अपनी थीम share करने के लिए, उसे GitHub जैसे किसी public git server पर डालें। फिर लोग उस URL के साथ Omarchy menu (`Super + Space`) में _Install > Style > Theme_ का इस्तेमाल करके उसे install कर सकते हैं।

repo का नाम `omarchy-[themename]-theme` रखें, और installation के बाद थीम theme selection menu में सही तरीके से सिर्फ़ `[themename]` के रूप में दिखाई देगी। वह `[themename]` थीम का directory नाम बन जाता है, इसलिए इसके लिए नियम हैं:

- इसकी शुरुआत एक letter, एक digit, या एक underscore से होनी चाहिए।
- बाकी हिस्से में letters, digits, `.`, `_`, `+`, और `-` हो सकते हैं।
- Capitals आपके लिए lowercase कर दिए जाते हैं।
- इसके अलावा कुछ भी, जैसे space, quote, या non-English character, install के समय refuse कर दिया जाता है।

इसलिए `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, और `omarchy-c++-theme` सभी ठीक से install हो जाते हैं।

आप [the omarchy-site repo](https://github.com/omacom-io/omarchy-site) को एक pull request भेजकर अपनी थीम को [अतिरिक्त themes वाले page](https://omarchy.org/themes/) पर जुड़वा सकते हैं।

### एक installed थीम में क्या-क्या हो सकता है

किसी की थीम install करने से आपका desktop कैसा दिखता है यह बदलना चाहिए, कभी यह नहीं कि वह क्या चलाता है। इसलिए Omarchy दोनों तरह की थीमों के साथ अलग-अलग व्यवहार करता है:

- `~/.config/omarchy/themes` में **खुद आपके द्वारा लिखी गई थीम** में जो चाहें वह हो सकता है। यह आपकी machine है और आपकी फ़ाइल है, और Omarchy उसका सब कुछ apply करता है।
- `omarchy theme install` के साथ **किसी और के repo से install की गई थीम** वह सब कुछ बनाए रखती है जो रंग है, और उन मुट्ठी भर फ़ाइलों को खो देती है जो आपकी machine पर code चलातीं।

installed थीम से क्या हटाया जाता है, और क्यों:

| फ़ाइल | इसे क्यों हटाया जाता है |
| --- | --- |
| कोई भी `.lua` फ़ाइल | थीम की `hyprland.lua` वह Lua है जिसे आपका compositor login पर चलाता है |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config उस program का नाम बताता है जिसे आपका terminal शुरू करता है |
| `vscode.json` | यह install करने के लिए एक VSCode extension का नाम बताता है |

बाकी सब कुछ ठीक वैसे ही काम करता रहता है जैसा थीम author ने लिखा था: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds और previews सभी बने रहते हैं। सिर्फ़ जो हटाया गया था वही आपकी machine पर `colors.toml` से फिर से बनाया जाता है। इसलिए अगर आप कोई थीम distribute कर रहे हैं, तो उसे उन फ़ाइलों के इर्द-गिर्द न बनाएँ।

Omarchy दोनों तरह की थीमों में फ़र्क इस बात से करता है कि थीम के अंदर उसका अपना git repo है या नहीं, जो `omarchy theme install` clone करने पर पीछे छोड़ देता है।
