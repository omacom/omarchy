# टॉगल, आइडल और Screensaver

दिन-प्रतिदिन आप जो बहुत कुछ बदलते हैं, वह असल में कोई setting नहीं होती। वह एक mode होता है जिसे आप एक घंटे के लिए चालू करते हैं और फिर से बंद कर देते हैं: देर तक काम करते समय night light, प्रस्तुति देते समय do not disturb, कुछ देखते समय जागते रहना। Omarchy इन्हें toggles कहता है, और ये सभी एक ही तरह से काम करते हैं: एक hotkey, एक menu entry, और एक command, सभी एक ही switch को दबाते हैं।

इस अध्याय में यह भी शामिल है कि जब आप दूर चले जाते हैं तो क्या होता है: screensaver, idle lock, और lock screen।

### टॉगल menu

`Super + Ctrl + O` सीधे _Trigger > Toggle_ खोलता है, या आप Omarchy menu (`Super + Space`) से वहाँ जा सकते हैं। डेस्कटॉप कैसा दिखता है इससे जुड़े switches इसके बगल में, _Appearance_ के अंतर्गत बैठते हैं।

Terminal से, वही switches `omarchy toggle <thing>` हैं। पूरा समूह देखने के लिए अपने आप में `omarchy toggle` चलाएँ।

| टॉगल | Hotkey | Command |
| ------ | ------ | ------- |
| नाइट लाइट | — | `omarchy toggle nightlight` |
| Notifications चुप करें | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| जागते रहें (कोई idle lock नहीं) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Crash capture | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) theme sync | — | `omarchy toggle theme sync` |
| Top bar | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen डेस्कटॉप (कोई bar नहीं, कोई gaps नहीं) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, blur और shadows | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Touchpad, touchscreen, और hybrid GPU switches Toggle के अंतर्गत नहीं, बल्कि _Trigger > Hardware_ (`Super + Ctrl + H`) के अंतर्गत रहते हैं, क्योंकि वे तभी दिखाई देते हैं जब आपके पास वास्तव में वह hardware हो। आप जिस touchpad या touchscreen को बंद करते हैं वह restart के बाद भी बंद रहता है।

_Appearance_ में top bar (_Menu Bar_ के अंतर्गत) और animations रहते हैं, साथ ही कुछ ऐसी चीज़ें भी जो `omarchy toggle` commands नहीं हैं लेकिन उसी तरह व्यवहार करती हैं: top bar में battery percentage, default workspace layout, और _Windows_ के अंतर्गत, window gaps (`Super + Shift + Backspace`) और 1-window square aspect (`Super + Ctrl + Backspace`)।

जब डेस्कटॉप के पास draw करने के लिए कोई GPU नहीं होता और उसे इसके बजाय CPU पर draw करना पड़ता है, जैसे उन Macs पर जिनका GPU अभी supported नहीं है, अधिकांश virtual machines में, या जब कोई graphics driver load होने में विफल रहता है, तो Omarchy उस session के लिए animations, blur और shadows बंद कर देता है और एक notification के साथ आपको एक बार बता देता है। _Appearance > Animations On_ इन्हें वापस लाता है, और Omarchy बाद के sessions के लिए भी यह याद रखता है।

किसी script से किसी toggle को जाँचने के लिए, `omarchy toggle enabled` का उपयोग करें, जो अपने exit code के साथ जवाब देता है:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

अधिकांश toggles `~/.local/state/omarchy/toggles/` के अंतर्गत एक flag file होते हैं। Flags का नाम off state के लिए रखा गया है (`screensaver-off`, `suspend-off`, `bar-off`), इसलिए उनकी मौजूदगी का मतलब है कि feature disabled है।

### Top bar में indicators

जब कोई mode चालू होता है, तो आपको घड़ी के बगल में top bar के मध्य में एक छोटा glyph मिलता है। Mode को फिर से बंद करने के लिए उस पर click करें। प्रत्येक का क्या मतलब है और उन्हें हमेशा दिखते कैसे रखा जाए, इसके लिए [संकेतक](09-the-top-bar.md#indicators) देखें।

### नाइट लाइट

Night light screen को 4000K तक गर्म करती है, और इसे फिर से toggle करने पर यह वापस 6500K पर आ जाती है। इसे toggle menu (`Super + Ctrl + O`) से या `omarchy toggle nightlight` के साथ बदलें। यह hyprsunset नामक एक program द्वारा चलाया जाता है, जिसे toggle आपके लिए शुरू कर देता है यदि वह पहले से नहीं चल रहा हो।

डिफ़ॉल्ट रूप से, screen तब तक अछूती रहती है जब तक आप गर्माहट नहीं माँगते। यदि आप इसके बजाय चाहते हैं कि यह घड़ी के अनुसार switch हो, तो _Setup > Config > Hyprsunset_ खोलें और profile को एक time profile से बदल दें:

```
profile {
    time = 20:00
    temperature = 4000
}
```

फिर `~/.config/hypr/autostart.lua` में `o.launch_on_start("hyprsunset")` जोड़कर login पर hyprsunset शुरू करें। Toggle द्वारा उपयोग किया जाने वाला 4000K/6500K जोड़ा निश्चित है, इसलिए यदि आप अलग temperature चाहते हैं तो _Setup > Config > Hyprsunset_ ही वह जगह है जहाँ आप जाएँगे।

### Do not disturb

`Super + Ctrl + Alt + ,` notifications को चुप कर देता है, और जब यह चालू होता है तो top bar में कटी हुई घंटी वाला indicator बैठा रहता है। कुछ भी खोता नहीं है: चुप की गई notifications को रोककर रखा जाता है, और `Super + Shift + Alt + ,` पिछली कुछ को वापस screen पर रख देता है। क्या फिर भी पार हो जाता है, इसके लिए [notifications को चुप करना](12-notices.md#silencing-notifications) देखें।

### आइडल

जब आप machine का उपयोग करना बंद कर देते हैं, तो screensaver ढाई minute के बाद शुरू होता है और screen पाँच minute के बाद lock हो जाती है। Timings `~/.config/omarchy/shell.json` में एक top-level `idle` block हैं:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

दोनों संख्याएँ उस क्षण से गिनी गई seconds हैं जब आप idle हुए थे, एक-दूसरे से नहीं। इसलिए defaults के साथ, lock screen पाँच minute पर अधिकार ले लेती है, चाहे screensaver चला हो या नहीं। File को save करें और shell तुरंत नए timings अपना लेता है।

यदि आप lock deadline से पहले screensaver को खारिज कर देते हैं, तो यह activity के रूप में गिना जाता है और लंबित lock रद्द हो जाता है। अपनी machine की ओर झलक देखने के कारण आप lock out नहीं होते।

Idle पर locking पूरी तरह बंद करने के लिए, `Super + Ctrl + I` (या `omarchy toggle idle`) stay awake को चालू कर देता है, और top bar में coffee cup indicator दिखाई देता है। लंबी presentation या उस build से पहले जिसे आप देखना चाहते हैं, यही दबाना चाहिए। Normal पर वापस जाने के लिए इसे फिर दबाएँ। `omarchy toggle idle status` वर्तमान state को JSON के रूप में print करता है यदि आपको किसी script से इसकी ज़रूरत हो।

यह locking और screensaver के बारे में है, power के बारे में नहीं। Suspend और hibernation का अपना setup [system sleep](37-system-sleep.md) में है।

### Screensaver

Omarchy का screensaver random text effects से गुज़रती हुई ASCII art है, प्रत्येक monitor के लिए एक instance। कोई भी key, click, scroll या mouse movement इसे बंद कर देता है।

आप इसे _System > Screensaver_ से demand पर शुरू कर सकते हैं (`Super + Esc` System menu खोलता है), जो इसे ज़बरदस्ती ऊपर लाता है भले ही आपने idle screensaver बंद कर दिया हो। डिफ़ॉल्ट रूप से इसकी अपनी कोई hotkey नहीं है।

`omarchy toggle screensaver` ही idle वाले को बंद करता है, यदि आप काम करने से सीधे locked होने पर जाना पसंद करते हैं।

यह जो logo draw करता है वह आपके बदलने के लिए है, _Appearance > Branding > Screensaver_ के अंतर्गत। एक png या svg upload करें और Omarchy इसे ASCII में बदल देता है। [branding](42-branding.md) देखें।

उसे Terminal Effects कहा जाता है, और वह default है, लेकिन वह एकमात्र नहीं है। अपनी theme के रंगों में, प्रकाश की ओर तैरती हुई पारभासी jellyfish के लिए _Appearance > Screensaver_ के अंतर्गत _Medusa_ चुनें। किसी एक को चुनते ही वह तुरंत दिखाई देता है।

सूची के नीचे _Install_ एक git repository से एक जोड़ता है (`omarchy screensaver install <url>`), और एक बार जब आपके पास अपने कुछ हो जाते हैं तो _Update_ और _Remove_ दिखाई देते हैं। या अपने agent से एक बिल्कुल शुरुआत से बनवाएँ: flying toasters, एक starfield, या जो कुछ भी आपको स्ने‌हपूर्वक याद हो, माँगें, और omarchy-make-screensaver skill वहाँ से आगे ले जाता है। किसी और का बनाया screensaver आपकी machine पर चलने वाला code है, एक [plugin](46-shell-plugins.md) की तरह, इसलिए उन्हीं लोगों से install करें जिन पर आप भरोसा करते हैं। Draw करने के लिए GPU न रखने वाली machine पर, जैसे अधिकांश virtual machines में, Omarchy आपने जो भी चुना हो Terminal Effects दिखाता है।

### Lock screen

`Super + Ctrl + L` machine को lock करता है। यह Omarchy shell से lock screen चलाता है, display को blank कर देता है, आपके keyboard layout को पहले वाले पर reset कर देता है ताकि आप गलत alphabet में अपना password न type करें, और, यदि आपने इसे चला रखा है, तो बाहर निकलते समय 1Password को lock कर देता है।

Lock screen एक password लेता है, और एक बार जब आप एक fingerprint setup कर लेते हैं तो वह उसे भी लेगा। वह, और authenticate करने के अन्य तरीके, [hardware authentication](38-hardware-authentication.md) में शामिल हैं।
