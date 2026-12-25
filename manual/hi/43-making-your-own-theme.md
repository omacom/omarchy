# अपनी खुद की थीम बनाना

थीम `~/.config/omarchy/themes` में रखा एक फ़ोल्डर होती है। इसका दिल रंगों की एक फ़ाइल, `colors.toml`, होती है, जिसे Omarchy हर उस ऐप के लिए मेल खाते कॉन्फ़िग में बदल देता है जिसे वह थीम देता है। जब तक आपकी थीम उस फ़ोल्डर के अंदर है, वह थीम चयन मेनू में शामिल रहती है।

इसे बनाने के तीन तरीके हैं:

- **किसी agent के साथ।** agents पैनल में _कुछ शानदार बनाएँ > Theme_ चुनें, app launcher से Theme Studio खोलें, या `omarchy studio theme` चलाएँ, और किसी लुक, किसी मूड या किसी जगह का वर्णन करें। जब आपका agent उस पर काम करता है, Theme Studio थीम को एक desktop के रूप में बनाता है। windows के बिना wallpaper देखने के लिए desktop पर क्लिक करें, कोई भी रंग या wallpaper खुद बदलें, और जब वह आपको पसंद आ जाए तो _Apply theme_ दबाएँ।
- **हाथ से।** मौजूदा थीमों में से किसी एक को आधार के रूप में कॉपी करें (`/usr/share/omarchy/themes` में देखें), फिर अपनी खुशी के हिसाब से उसमें बदलाव करें।
- **Aether के साथ।** शामिल Aether application आपको रंगों के साथ खेलने और backgrounds खोजने के लिए एक सुंदर GUI का उपयोग करके नई थीम बनाने देता है। इसे `Super + Alt + Space` पर apps grid से शुरू करें।

### colors.toml क्या थीम करता है

जिस मुख्य फ़ाइल में आपको बदलाव करना है वह `colors.toml` है। यह उस रंग-सेट को परिभाषित करती है जिसका उपयोग इनके लिए कॉन्फ़िगरेशन बनाने में किया जाता है:

- पूरा Omarchy shell (top bar, menu, notifications, OSD और lock screen) और Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) और btop
- Chrome और अन्य Chromium browsers
- Neovim, Helix, VSCode और Obsidian
- Qt apps, app icons, input method और screen-share picker
- keyboard backlight
- कई AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### लाइट मोड

यदि आप light mode थीम बना रहे हैं, तो अपनी `colors.toml` के सबसे ऊपर `mode = "light"` सेट करें। फिर वह सभी ऐप्स के लिए अपने-आप light mode के साथ जोड़ दी जाएगी। (अपनी थीम की root में `light.mode` नाम की खाली फ़ाइल डालना भी काम करता है।)

### Boot और login screens

boot पर drive password माँगने वाली screen और login screen, Omarchy logo को आपकी थीम के `background` पर उसके `accent` रंग में बनाती हैं, जिसमें password field उसके `foreground` में और गलत password के लिए `red` होता है। इनके लिए अलग से कुछ भी भेजने की ज़रूरत नहीं है, और थीम की `unlock.png` या `preview-unlock.png` का उपयोग नहीं किया जाता। Apple Silicon Macs पर, drive password screen थीम चाहे जो भी हो, Omarchy के default लुक को ही बनाए रखती है।

### उन ऐप्स को थीम देना जिन्हें Omarchy कवर नहीं करता

यदि आप ऐसे ऐप का उपयोग करते हैं जो ऊपर दी गई सूची में नहीं है, तो आप template के साथ Omarchy को उसे थीम देना खुद सिखा सकते हैं। `~/.config/omarchy/themed/` में उस config के नाम पर एक फ़ाइल डालें, जिसे वह बनाती है, साथ में `.tpl` extension लगाकर, और config को `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` से लेकर `{{ color15 }}` तक, और palette के बाकी हिस्सों को placeholders के रूप में लिखें। हर बार जब आप थीम बदलते हैं, फ़ाइल उस थीम के रंगों के साथ फिर से बन जाती है।

उस फ़ोल्डर में पूरी तरह comments के साथ एक `alacritty.toml.tpl.sample` मौजूद है, जिससे आप कॉपी कर सकते हैं। इसमें हर वह variable सूचीबद्ध है जिसका आप उपयोग कर सकते हैं, साथ में उन ऐप्स के लिए `_strip` और `_rgb` modifiers भी हैं जो अपने रंगों को `#` के बिना या decimal RGB के रूप में चाहते हैं। आपके templates को Omarchy के अपने templates पर प्राथमिकता मिलती है, इसलिए आप इसका उपयोग यह बदलने के लिए भी कर सकते हैं कि किसी built-in ऐप को थीम कैसे दी जाती है।

### अपनी थीम वितरित करना

अपनी थीम साझा करने के लिए, उसे किसी public git server पर रखें, जैसे GitHub। फिर लोग उस URL के साथ Omarchy मेनू (`Super + Space`) में _Appearance > Theme > Install_ का उपयोग करके उसे install कर सकते हैं।

repo का नाम `omarchy-[themename]-theme` रखें, और installation के बाद थीम थीम चयन मेनू में सही ढंग से सिर्फ़ `[themename]` के रूप में दिखाई देती है। वह `[themename]` थीम की directory का नाम बन जाता है, इसलिए इसके लिए नियम हैं:

- इसकी शुरुआत किसी अक्षर, किसी अंक या underscore से होनी चाहिए।
- बाकी हिस्से में अक्षर, अंक, `.`, `_`, `+` और `-` हो सकते हैं।
- बड़े अक्षर आपके लिए छोटे अक्षरों में बदल दिए जाते हैं।
- इसके अलावा कुछ भी, जैसे space, quote या गैर-अंग्रेज़ी वर्ण, install के समय अस्वीकार कर दिया जाता है।

इसलिए `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` और `omarchy-c++-theme` सभी ठीक से install हो जाते हैं।

आप [omarchy-site repo](https://github.com/omacom-io/omarchy-site) को एक pull request भेजकर अपनी थीम को [अतिरिक्त थीम पेज](https://omarchy.org/themes/) में जुड़वा सकते हैं।

### install की गई थीम में क्या हो सकता है

किसी और की थीम install करने से आपका desktop कैसा दिखता है, यह बदलना चाहिए, वह क्या चलाता है, यह कभी नहीं। इसलिए Omarchy दोनों तरह की थीमों के साथ अलग-अलग व्यवहार करता है:

- **वह थीम जो आप खुद लिखते हैं** `~/.config/omarchy/themes` में, उसमें जो चाहें रख सकते हैं। यह आपकी machine और आपकी फ़ाइल है, और Omarchy उसका सब कुछ लागू करता है।
- **किसी और के repo से install की गई थीम** `omarchy theme install` के साथ, रंग से जुड़ी हर चीज़ को रखती है, और उन मुट्ठी भर फ़ाइलों को खो देती है जो आपकी machine पर code चलातीं।

install की गई थीम से क्या हटाया जाता है, और क्यों:

| फ़ाइल | इसे क्यों हटाया जाता है |
| --- | --- |
| कोई भी `.lua` फ़ाइल | थीम की `hyprland.lua` वह Lua है जिसे आपका compositor login पर चलाता है |
| terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | terminal config उस program का नाम बताता है जिसे आपका terminal शुरू करता है |
| `vscode.json` | यह install करने के लिए किसी VSCode extension का नाम बताता है |

बाकी सब कुछ ठीक वैसे ही काम करता है जैसा थीम लेखक ने लिखा था: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, backgrounds और previews सभी रखे जाते हैं। सिर्फ़ जो हटाया गया था, वही आपकी machine पर `colors.toml` से फिर से बनाया जाता है। इसलिए यदि आप कोई थीम वितरित कर रहे हैं, तो उसे इन फ़ाइलों के इर्द-गिर्द न बनाएँ।

Omarchy दोनों तरह की थीमों को इससे अलग पहचानता है कि थीम के अंदर उसका अपना git repo है या नहीं, जो `omarchy theme install` clone करते समय पीछे छोड़ देता है।
