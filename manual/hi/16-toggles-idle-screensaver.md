# टॉगल, Idle और Screensaver

बहुत कुछ जो आप रोज़ बदलते हैं, वह असल में कोई setting नहीं है। वह एक mode है जिसे आप एक घंटे के लिए चालू करते हैं और फिर बंद कर देते हैं: देर तक काम करते समय night light, प्रस्तुति देते समय do not disturb, कुछ देखते समय जागते रहना। Omarchy इन्हें toggle कहता है, और ये सभी एक ही तरह से काम करते हैं: एक hotkey, एक menu entry और एक command, तीनों एक ही switch को चलाते हैं।

यह अध्याय यह भी बताता है कि जब आप दूर हटते हैं तो क्या होता है: screensaver, idle lock और lock screen।

### Toggle menu

`Super + Ctrl + O` सीधे _Trigger > Toggle_ खोलता है, या आप Omarchy menu (`Super + Space`) से होते हुए वहाँ पहुँच सकते हैं। Desktop कैसा दिखता है, इससे जुड़े switch इसके पास ही _Appearance_ के अंतर्गत बैठते हैं।

Terminal से, यही switch `omarchy toggle <thing>` हैं। पूरा समूह देखने के लिए अपने आप में `omarchy toggle` चलाएँ।

| टॉगल | Hotkey | Command |
| ------ | ------ | ------- |
| नाइट लाइट | — | `omarchy toggle nightlight` |
| सूचनाएँ शांत करें | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| जागते रहें (कोई idle lock नहीं) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Crash capture | — | `omarchy toggle crash-capture` |
| Screensaver | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) theme sync | — | `omarchy toggle theme sync` |
| Top bar | `Super + Shift + Space` | `omarchy toggle bar` |
| Full screen desktop (कोई bar नहीं, कोई gap नहीं) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, blur और shadows | — | `omarchy toggle animations` |
| Touchpad | `Touchpad Toggle` key | `omarchy device touchpad` |
| Touchscreen | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Touchpad, touchscreen और hybrid GPU switch Toggle के बजाय _Trigger > Hardware_ (`Super + Ctrl + H`) के अंतर्गत रहते हैं, क्योंकि वे तभी दिखते हैं जब आपके पास वास्तव में वह hardware हो। जिस touchpad या touchscreen को आप बंद करते हैं, वह restart के बाद भी बंद रहता है।

_Appearance_ में top bar (_Menu Bar_ के अंतर्गत) और animations हैं, साथ ही कुछ ऐसी चीज़ें भी हैं जो `omarchy toggle` command नहीं हैं लेकिन उसी तरह व्यवहार करती हैं: top bar में battery percentage, default workspace layout, और _Windows_ के अंतर्गत window gaps (`Super + Shift + Backspace`) और 1-window square aspect (`Super + Ctrl + Backspace`)।

जब desktop के पास चित्र बनाने के लिए कोई GPU नहीं होता और उसे इसके बजाय CPU पर चित्र बनाना पड़ता है, जैसे उन Mac पर जिनका GPU अभी समर्थित नहीं है, अधिकांश virtual machines में, या जब कोई graphics driver load होने में विफल रहता है, तो Omarchy उस session के लिए animations, blur और shadows बंद कर देता है और एक notification से आपको एक बार यह बता देता है। _Appearance > Animations On_ उन्हें वापस ले आता है, और Omarchy इसे बाद के sessions के लिए भी याद रखता है।

किसी script से toggle की जाँच करने के लिए `omarchy toggle enabled` का उपयोग करें, जो अपने exit code से जवाब देता है:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

अधिकांश toggle `~/.local/state/omarchy/toggles/` के अंतर्गत एक flag file होते हैं। Flags का नाम off अवस्था के अनुसार रखा जाता है (`screensaver-off`, `suspend-off`, `bar-off`), इसलिए उनकी मौजूदगी का मतलब है कि feature अक्षम है।

### Top bar में indicators

जब कोई mode चालू होता है, तो आपको top bar के बीच में clock के पास एक छोटा glyph मिलता है। Mode को वापस बंद करने के लिए उस पर click करें। प्रत्येक का क्या अर्थ है और उन्हें हमेशा दिखाई देने वाला कैसे रखें, इसके लिए [इंडिकेटर](09-the-top-bar.md#indicators) देखें।

### Night light

Night light screen को 4000K तक गर्म करता है, और इसे फिर से toggle करने पर यह वापस 6500K पर आ जाता है। इसे toggle menu (`Super + Ctrl + O`) से या `omarchy toggle nightlight` से बदलें। यह hyprsunset नामक program द्वारा संचालित होता है, जिसे toggle यदि पहले से नहीं चल रहा हो तो आपके लिए शुरू कर देता है।

डिफ़ॉल्ट रूप से, screen तब तक अछूता रहता है जब तक आप गर्माहट नहीं माँगते। यदि आप इसे clock के अनुसार बदलना पसंद करते हैं, तो _Setup > Config > Hyprsunset_ खोलें और profile को time profile से बदल दें:

```
profile {
    time = 20:00
    temperature = 4000
}
```

फिर `~/.config/hypr/autostart.lua` में `o.launch_on_start("hyprsunset")` जोड़कर login पर hyprsunset शुरू करें। Toggle द्वारा उपयोग किया जाने वाला 4000K/6500K जोड़ा निश्चित है, इसलिए यदि आप कोई अलग temperature चाहते हैं तो _Setup > Config > Hyprsunset_ ही वह जगह है जहाँ आपको जाना है।

### Do not disturb

`Super + Ctrl + Alt + ,` सूचनाओं को शांत कर देता है, और जब यह चालू होता है तो कटी हुई घंटी वाला indicator top bar में बैठा रहता है। कुछ भी खोता नहीं है: शांत की गई सूचनाएँ रोककर रखी जाती हैं, और `Super + Shift + Alt + ,` पिछली कुछ सूचनाओं को वापस screen पर रख देता है। क्या चीज़ फिर भी पहुँच जाती है, इसके लिए [सूचनाएँ शांत करना](12-notices.md#silencing-notifications) देखें।

### Idle

जब आप machine का उपयोग करना बंद कर देते हैं, तो screensaver ढाई मिनट के बाद शुरू होता है और screen पाँच मिनट के बाद lock हो जाती है। समय `~/.config/omarchy/shell.json` में एक top-level `idle` block है:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

दोनों संख्याएँ उन सेकंडों में हैं जो आपके idle होने के क्षण से गिने जाते हैं, एक-दूसरे से नहीं। इसलिए defaults के साथ, lock screen पाँच मिनट पर नियंत्रण ले लेती है, चाहे screensaver चला हो या नहीं। File को save करें और shell तुरंत नए समय अपना लेता है।

यदि आप lock deadline से पहले screensaver को हटा देते हैं, तो यह activity मानी जाती है और लंबित lock रद्द हो जाता है। अपनी machine पर एक नज़र डालने के कारण आप lock out नहीं होते।

Idle पर lock करना पूरी तरह रोकने के लिए, `Super + Ctrl + I` (या `omarchy toggle idle`) stay awake को चालू कर देता है, और top bar में coffee cup indicator दिखाई देता है। किसी लंबी प्रस्तुति या किसी ऐसे build से पहले जिसे आप देखना चाहते हैं, यही दबाना है। सामान्य स्थिति पर वापस जाने के लिए इसे फिर से दबाएँ। यदि आपको किसी script से इसकी आवश्यकता हो तो `omarchy toggle idle status` वर्तमान स्थिति को JSON के रूप में print करता है।

यह lock और screensaver के बारे में है, power के बारे में नहीं। Suspend और hibernation की अपनी व्यवस्था [सिस्टम स्लीप](37-system-sleep.md) में है।

### Screensaver

Omarchy का screensaver बेतरतीब text effects से गुज़रती ASCII art है, प्रत्येक monitor के लिए एक instance। कोई भी key, click, scroll या mouse movement इसे बंद कर देता है।

आप इसे _System > Screensaver_ से माँग पर शुरू कर सकते हैं (`Super + Esc` System menu खोलता है), जो इसे तब भी जबरदस्ती ऊपर ले आता है जब आपने idle screensaver बंद कर रखा हो। डिफ़ॉल्ट रूप से इसका अपना कोई hotkey नहीं है।

यदि आप काम से सीधे locked अवस्था में जाना पसंद करते हैं, तो `omarchy toggle screensaver` वही है जो idle वाले को बंद करता है।

यह जो logo बनाता है, वह बदलना आपके हाथ में है, _Appearance > Branding > Screensaver_ के अंतर्गत। एक png या svg upload करें और Omarchy इसे ASCII में बदल देता है। [ब्रांडिंग](42-branding.md) देखें।

उस एक को Terminal Effects कहा जाता है, और वह डिफ़ॉल्ट है, लेकिन वह एकमात्र नहीं है। अपनी theme के रंगों में, प्रकाश की ओर तैरती पारदर्शी jellyfish के लिए _Appearance > Screensaver_ के अंतर्गत _Medusa_ चुनें। किसी एक को चुनने पर वह तुरंत दिखाई देता है।

सूची के नीचे _Install_ एक git repository से एक जोड़ता है (`omarchy screensaver install <url>`), और जब आपके पास अपने कुछ screensaver हो जाते हैं तो _Update_ और _Remove_ दिखाई देते हैं। या अपने agent से शुरू से एक बनवाएँ: उड़ते toasters, एक starfield, या जो कुछ भी आपको स्नेहरूप में याद हो, वह माँगें, और omarchy-make-screensaver skill वहाँ से इसे आगे ले जाता है। किसी और का बनाया screensaver आपकी machine पर चलने वाला code है, किसी [प्लगइन](46-shell-plugins.md) की तरह, इसलिए उन लोगों से install करें जिन पर आप भरोसा करते हैं। ऐसी machine पर जिसके पास चित्र बनाने के लिए कोई GPU नहीं है, जैसे अधिकांश virtual machines, Omarchy आपने जो भी चुना हो उसके बजाय Terminal Effects दिखाता है।

### Lock screen

`Super + Ctrl + L` machine को lock करता है। यह Omarchy shell से lock screen चलाता है, display को खाली करता है, आपके keyboard layout को पहले वाले पर reset करता है ताकि आप गलत वर्णमाला में अपना password न टाइप करें, और, यदि आप इसे चला रहे हैं, तो बाहर निकलते समय 1Password को lock कर देता है।

Lock screen एक password लेता है, और एक बार setup कर लेने के बाद यह fingerprint भी लेगा। यह, और प्रमाणित करने के अन्य तरीके, [hardware authentication](38-hardware-authentication.md) में दिए गए हैं।

`omarchy lock screen layout` चुनता है कि यह कैसा दिखता है: अकेले password field के लिए `field`, इसके ऊपर एक बड़ी clock के लिए `clock`, कोने में एक छोटी clock के लिए `corner`, या उसी screen के लिए `splash` जो आपकी drive को unlock करती है। `omarchy lock screen blur off` wallpaper को तेज़ छोड़ देता है, और `omarchy-shell lock preview` lock किए बिना परिणाम दिखाता है। कुछ themes अपनी lock screen लाती हैं, और जब आप अगली theme पर जाते हैं तो आपकी वाली वापस आ जाती है।
