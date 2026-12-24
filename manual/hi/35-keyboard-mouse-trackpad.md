# कीबोर्ड, माउस, ट्रैकपैड

कीबोर्ड लेआउट और इनपुट भाषाएँ Omarchy मेनू (`Super + Space`) से, _Setup > Keyboard_ के अंतर्गत चुनी जाती हैं। उससे बारीक चीज़ें, जैसे की रिपीट की गति, पॉइंटर की संवेदनशीलता, नैचुरल स्क्रॉलिंग और ट्रैकपैड जेस्चर, _Setup > Input_ के अंतर्गत सेट होती हैं, जो आपकी इनपुट सेटिंग्स को आपके एडिटर में खोलता है। वहाँ आप जो भी सेट करेंगे, वह Omarchy के डिफ़ॉल्ट की जगह ले लेगा।

## कीबोर्ड लेआउट

आप जिन लेआउट के साथ टाइप करते हैं, जैसे English और French, उन्हें _Setup > Keyboard > Keyboard Inputs_ के अंतर्गत चुनें। ये विकल्प वही हैं जो इंस्टॉलर ने पेश किए थे। एक से ज़्यादा होने पर, उनमें चक्र लगाने के लिए `Super + I` दबाएँ और वापस जाने के लिए `Super + Shift + I` दबाएँ, या टॉप बार के दाईं ओर दिखने वाले कीबोर्ड इंडिकेटर का इस्तेमाल करें।

## कीबोर्ड, माउस और ट्रैकपैड को ट्यून करना

Hyprland आपको अपने सभी इनपुट को बहुत विस्तार से कॉन्फ़िगर करने देता है। आप कीबोर्ड रिपीट को सुपरसोनिक रफ़्तार वाला बना सकते हैं या ट्रैकपैड को नैचुरल स्क्रॉलिंग का इस्तेमाल करने पर लगा सकते हैं। _Setup > Input_ के अंतर्गत क्या डालना है, इसका एक उदाहरण यहाँ है:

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

आप Hyprland विकी पर [सभी इनपुट विकल्प देख सकते हैं](https://wiki.hypr.land/Configuring/Basics/Variables/#input)।

### Compose कुंजी

CapsLock सामान्य Caps Lock की तरह काम करता है, और `Shift + CapsLock` compose कुंजी है, वह कुंजी जो [त्वरित इमोजी](10-hotkeys.md#quick-emojis) और [अन्य पूर्णताएँ](10-hotkeys.md#quick-completions) शुरू करती है। अगर आप compose कुंजी को कहीं और रखना चाहते हैं, तो `kb_options` में `omarchy:shift_caps_compose` को बदल दें। उदाहरण के लिए, यह compose कुंजी को Right Alt पर ले जाता है:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt को Super के रूप में इस्तेमाल करना

कुछ कीबोर्ड पर, Windows या Cmd कुंजी को Super के रूप में इस्तेमाल करना सुविधाजनक नहीं होता। आप इस बदलाव से उसे Alt के साथ बदल सकते हैं:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### फ़ंक्शन कुंजियाँ

लैपटॉप कीबोर्ड की सबसे ऊपर वाली पंक्ति डिफ़ॉल्ट रूप से मीडिया कुंजियाँ (वॉल्यूम, ब्राइटनेस वगैरह) भेजती है, और `Fn` दबाए रखने से F1-F12 मिलते हैं। `Fn + Esc` इसे उल्टा लॉक कर देता है, जब तक आप इसे फिर न दबाएँ।

ज़्यादातर कीबोर्ड उस लॉक को खुद याद रखते हैं। ASUS लैपटॉप और Apple-शैली के कीबोर्ड इसे Linux पर छोड़ देते हैं, जो हर बूट पर उन्हें मीडिया कुंजियों पर शुरू करता है। उन्हें इसके बजाय F1-F12 पर शुरू कराने के लिए, `omarchy device keyboard toprow fnkeys` चलाएँ (और वापस जाने के लिए `omarchy device keyboard toprow mediakeys`)। कुछ लैपटॉप पर यह रीबूट के बाद प्रभावी होता है। Apple Silicon Mac अपनी सेटिंग खुद रखते हैं।

## ट्रैकपैड जेस्चर

डेस्कटॉप पर घूमने के लिए ट्रैकपैड पर स्वाइप करें:

| जेस्चर | क्रिया |
| --- | --- |
| तीन उंगलियाँ बाएँ / दाएँ | पिछला / अगला वर्कस्पेस, खाली वालों समेत |
| तीन उंगलियाँ ऊपर | AI कंसोल टॉगल करें |
| तीन उंगलियाँ नीचे | Omarchy मेनू खोलें |
| चार उंगलियाँ बाएँ / दाएँ | सक्रिय विंडो को पिछले / अगले वर्कस्पेस पर ले जाएँ |
| चार उंगलियाँ नीचे | फ़ुलस्क्रीन टॉगल करें |

किसी एक को बदलने के लिए, अपना खुद का [टचपैड जेस्चर](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) जोड़ने से पहले उसे _Setup > Input_ के अंतर्गत अनसेट करें, क्योंकि Hyprland एक ही उंगलियों और दिशा पर दो जेस्चर नहीं लेगा:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy के सभी जेस्चर बंद करने के लिए, Omarchy के डिफ़ॉल्ट लोड होने से पहले, `~/.config/hypr/hyprland.lua` के शीर्ष के पास `omarchy_default_gestures = false` सेट करें।

हैप्टिक टचपैड वाले Dell XPS लैपटॉप पर, आप _Trigger > Hardware > Touchpad Haptics_ के अंतर्गत क्लिक की ताक़त को low, mid या high पर भी सेट कर सकते हैं।

## चीनी, जापानी और कोरियाई में टाइप करना

ये भाषाएँ एक इनपुट मेथड के ज़रिए टाइप की जाती हैं: आप सामान्य कीबोर्ड पर ध्वनियाँ या स्ट्रोक टाइप करते हैं, और इनपुट मेथड उन्हें अक्षरों में बदल देता है। Omarchy आपके लिए एक सेट अप करता है और हर भाषा को एक ही स्विचिंग हॉटकी देता है।

### इसे सेट अप करना

इंस्टॉल के समय, जब इंस्टॉलर आपके कीबोर्ड के बारे में पूछे, तो Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) या Hong Kong (Cangjie) चुनें। Omarchy कीबोर्ड और उससे मेल खाते इनपुट मेथड को अपने आप कॉन्फ़िगर कर देता है, ऑफ़लाइन फ़र्स्ट-बूट सेटअप के दौरान भी।

| इंस्टॉलर का विकल्प | इनपुट मेथड |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | US कीबोर्ड लेआउट के साथ Mozc |
| Korean | मानक two-set Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, अपनी मानक Zhuyin व्यवस्था में |
| Hong Kong (Cangjie) | Cangjie, Hong Kong अक्षर रूपों के साथ |

इंस्टॉल के बाद, _Setup > Keyboard > Input Methods_ के अंतर्गत इनपुट मेथड जोड़ें या हटाएँ। _Keyboard Inputs_ की तरह, पिकर Omarchy मेनू के अंदर खुलता है और आपके मौजूदा चयन चेक किए हुए दिखते हैं। किसी विकल्प को टॉगल करने के लिए क्लिक करें या `Enter` दबाएँ, और हर बदलाव तुरंत लागू हो जाता है। किसी इनपुट मेथड को अचयनित करने से वह उसे अनइंस्टॉल किए बिना चक्र से हट जाता है, और कीबोर्ड लेआउट उपलब्ध रहता है।

इनपुट भाषा चुनने से डेस्कटॉप की भाषा नहीं बदलती। इसके उलट, _Setup > Region > Language_ के अंतर्गत Japanese, Korean या Chinese चुनने से, जब आपके पास अभी कोई इनपुट मेथड न हो, तो उसका इनपुट मेथड जुड़ जाता है।

### टाइप करते समय स्विच करना

टाइपिंग Latin मोड में शुरू होती है।

| कुंजी | यह क्या करती है |
| --- | --- |
| `Super + I` | अगले इनपुट मेथड या कीबोर्ड लेआउट पर चक्र लगाता है |
| `Super + Shift + I` | पीछे की ओर चक्र लगाता है, इसलिए तीन कॉन्फ़िगर होने पर आप दो पड़ोसियों के बीच आ-जा सकते हैं |
| अकेले `Shift` टैप करें | Pinyin जैसे इनपुट मेथड से बाहर निकलकर Latin अक्षरों में ले जाता है, और अगले टैप पर फिर वापस, ठीक वैसे जैसे Sogou, Microsoft Pinyin और macOS काम करते हैं। `Shift` और कोई अक्षर मिलकर अब भी बड़ा अक्षर टाइप करते हैं। |
| 全角/半角 (Japanese keyboards) | जापानी इनपुट टॉगल करता है |
| 変換 / 無変換 (Japanese keyboards) | जापानी इनपुट चालू / बंद करता है |
| 한/영 (Korean) | Hangul चालू और बंद करता है |
| 한자 (Korean) | Hanja में बदलता है |

Korean के साथ, 한/영 और 한자 तब भी काम करते हैं चाहे आपके कीबोर्ड में समर्पित कुंजियाँ हों या वह उनके लिए Right Alt और Right Ctrl भेजता हो, जैसा कई लैपटॉप करते हैं। इसलिए वहाँ Right Alt और Right Ctrl साधारण मॉडिफ़ायर नहीं हैं, और डिक्टेशन इसके बजाय `Alt + Space` से टॉगल होता है।

कीबोर्ड इंडिकेटर टॉप बार के दाईं ओर तब दिखता है जब आपके पास एक से ज़्यादा कीबोर्ड लेआउट या इनपुट मेथड हों। इनपुट भाषाएँ बदलने के लिए उस पर क्लिक करें; Japanese hiragana के लिए あ दिखाता है। अगर आपके पास कई कीबोर्ड लेआउट भी हैं, तो उनमें चक्र लगाने के लिए इंडिकेटर पर राइट-क्लिक करें।

जापानी अक्षर विकल्पों में से चुनने के लिए, Japanese पर स्विच करें, `nihongo` जैसा कोई शब्द टाइप करें, फिर दो बार `Space` दबाएँ। अपनी पसंद स्वीकार करने के लिए `Enter` दबाएँ।

### जानना अच्छा है

- Hangul, Zhuyin और Cangjie कुंजियाँ अपनी मानक स्थितियों में रहती हैं, तब भी जब आप Dvorak, Colemak या AZERTY के साथ Latin अक्षर टाइप करते हैं। अगर आपकी न रहती हों, क्योंकि आपने Omarchy के किसी पुराने संस्करण पर Hangul या Chewing जोड़ा था, तो उसकी कुंजियों को वहाँ ले जाने के लिए उसे _Setup > Keyboard > Input Methods_ के अंतर्गत अचयनित करके फिर से चुनें। Omarchy उस इंजन को अकेला छोड़ देता है जिसके साथ आप पहले से टाइप करते हैं।
- `Ctrl + Space` Tmux और Herdr के लिए उपलब्ध रहता है, और `Shift + CapsLock` compose कुंजी बनी रहती है।
- `Super + I` आपके पहले से इस्तेमाल की जा रही किसी भी Fcitx स्विचिंग कुंजी के साथ-साथ काम करता है, और आपकी कस्टम स्विचिंग कुंजियाँ सुरक्षित रहती हैं। आप हॉटकी को _Setup > Keyboard > Keybindings_ के अंतर्गत ओवरराइड कर सकते हैं।
- Quick, Boshiamy और Array Cangjie के साथ एक ही पैकेज में आते हैं और _Input Methods_ पिकर में दिखते हैं।
- इनपुट मेथड और compose कुंजी दोनों हर सेशन में पहले से चल रही [Fcitx5](https://fcitx-im.org/) सेवा पर चलते हैं। वैकल्पिक इंजन लेआउट या कुंजियों के लिए, उसका सेटिंग्स टूल `omarchy pkg add fcitx5-configtool` से इंस्टॉल करें और उसे टर्मिनल से लॉन्च करें।

### टर्मिनल से

`omarchy setup keyboard` और `omarchy setup input` मेनू वाले ही पिकर खोलते हैं। किसी एक भाषा को सीधे जोड़ने के लिए, `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` या `cangjie5` का इस्तेमाल करें।
