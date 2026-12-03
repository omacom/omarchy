# शीर्ष पट्टी

आपकी स्क्रीन के शीर्ष पर लगी पट्टी Omarchy बार है। यह कोई ऊपर से जोड़ी गई status bar नहीं है, बल्कि Omarchy shell का हिस्सा है, वही एकल, लंबे समय तक चलने वाली Quickshell प्रक्रिया जो menu, notifications, OSD popups और lock screen भी बनाती है। इसी कारण यह बाकी सब चीज़ों के साथ बिल्कुल सटीक theme होती है और इसी कारण कोई panel किसी नए app को spawn करने के बजाय तुरंत खुल जाता है।

यह desktop का वह एकमात्र हिस्सा भी है जो हमेशा स्क्रीन पर रहता है, इसलिए यह जानना सार्थक है कि वे सभी छोटे-छोटे glyphs क्या करते हैं।

## डिफ़ॉल्ट रूप से इस पर क्या होता है

बार के तीन खंड हैं। बाईं ओर Omarchy logo (menu launcher) और workspace indicators बैठे हैं। केंद्र में आपको status indicators, clock, Elsewhen (एक world clock), weather और एक Omarchy update badge मिलता है। दाईं ओर: system tray, keyboard layout (जब एक से अधिक layout या input method configured हो), agents, bluetooth, network, audio, display और power।

इनमें से कुछ तभी दिखाई देते हैं जब उनके पास कहने के लिए कुछ हो। keyboard layout तभी दिखाई देता है जब आपने एक से अधिक layout या input method configured किया हो। update badge तभी दिखाई देता है जब कोई Omarchy update प्रतीक्षारत हो।

## इधर-उधर क्लिक करना

लगभग हर विजेट बाएँ, दाएँ और मध्य क्लिक पर कुछ करता है, और कई scroll करने पर भी प्रतिक्रिया देते हैं। यही वह हिस्सा है जो लोगों से छूट जाता है — दायाँ और मध्य बटन ही वह जगह है जहाँ बहुत सी अच्छी चीज़ें छिपी हैं।

| विजेट | बायाँ | दायाँ | मध्य / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | नया terminal | — |
| Workspaces | उस workspace को इस monitor पर focus करें | — | Scroll: अगला/पिछला workspace |
| Clock | Calendar popup | label format को cycle करें | मध्य: timezone picker |
| World clock | World clock panel | रीफ़्रेश करें | मध्य: रीफ़्रेश करें |
| Weather | Forecast popup | एक notification के रूप में पूरा weather | मध्य: रीफ़्रेश करें |
| Audio | Audio panel | Mute करें | मध्य: panel · scroll: volume |
| Microphone | mic को mute करें | — | मध्य: audio panel · scroll: input volume |
| Network | Network panel | — | — |
| Bluetooth | Bluetooth panel | radio को toggle करें | — |
| Display | Display panel | — | Scroll: brightness |
| Power | Power panel | battery percentage को toggle करें | — |
| Media | Play/pause | Cover-art popup | मध्य: अगला · scroll: पिछला/अगला |
| Agents | Agents panel | अपना agent launch करें | मध्य: usage रीफ़्रेश करें |
| Tray | drawer को प्रकट करने के लिए hover करें | प्रबंधित करने के लिए chevron पर दायाँ क्लिक करें | — |
| Omarchy update | update चलाएँ | — | — |

उस तालिका की हर चीज़ आपकी बार पर शुरू से मौजूद नहीं है। media विजेट (MPRIS now-playing, एक scrolling track और artist के साथ) और microphone विजेट दोनों ही built in हैं लेकिन डिफ़ॉल्ट रूप से बंद हैं — यदि आप उन्हें चाहते हैं तो उन्हें जोड़ लें, जैसा नीचे बताया गया है।

## पैनल

किसी बार icon पर क्लिक करने से एक panel खुलता है, जो tooltip के बजाय sliders, lists और keyboard navigation वाला एक उचित popup होता है। प्रत्येक के पास एक hotkey भी है, इसलिए आपको कभी किसी 16-pixel glyph पर निशाना साधना नहीं पड़ता:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | दाएँ खंड में nth panel को toggle करें |

पैनल केवल जानकारी पढ़कर सुनाने के लिए नहीं हैं। वे वह जगह हैं जहाँ आप वास्तव में वह काम करते हैं:

- **Audio** के पास एक master volume slider, एक output-device picker और एक per-app mixer है, इसलिए आप बाकी सब कुछ छुए बिना उस एक browser tab की आवाज़ कम कर सकते हैं।
- **Network** Wi-Fi के लिए scan करता है, signal strength दिखाता है, connect करता है और आपको एक DNS provider चुनने देता है।
- **Bluetooth** आपके devices को connect/disconnect और battery levels के साथ सूचीबद्ध करता है।
- **Power** battery stats दिखाता है, पिछले 24 घंटों के battery level और power पर बिताए समय को chart करता है (किसी घंटे पर hover करके देखें कि उसने क्या उपयोग किया) आपके screen-on time के साथ-साथ, battery को बचाने के लिए charging सीमित करता है, power profiles बदलता है (यह battery और AC के लिए अलग-अलग पसंद याद रखता है), और कुछ system info print करता है।
- **Display** में एक brightness slider, text size, monitor scaling presets हैं और — जब आपके पास एक से अधिक स्क्रीन हो — per-monitor controls हैं। अधिक गहराई से जानने के लिए [monitors](33-monitors.md) देखें।
- **Clock** ISO week numbers और month stepping के साथ एक month grid खोलता है।
- **World clock** प्रत्येक शहर के लिए एक पंक्ति रखता है, उसके weather के साथ और यह बताते हुए कि उसका दिन कैसा चल रहा है। Search समय क्षेत्रों के साथ-साथ कस्बों को भी ढूँढता है, इसलिए Fort Lauderdale, Fort Lauderdale ही है, New York नहीं। यदि शीर्ष पर मौजूद पंक्ति गलत शहर का नाम देती है, तो उस पर क्लिक करें और बताएँ कि आप कहाँ हैं; किसी अन्य time zone की जगह चुनें और system clock भी वहीं चला जाएगा, जो यात्रा के समय काम आता है। किसी शहर पर hover करें और person बटन पर क्लिक करके बताएँ कि वहाँ कौन रहता है — सादा नाम, या उनके चेहरे साथ लाने के लिए `@` GitHub handles।

प्रत्येक panel mouse के साथ-साथ keyboard भी लेता है: arrows चलते हैं, Return सक्रिय करता है, Tab पड़ोसी panel पर जाता है, और Escape बंद करता है।

`Super + Ctrl + 1-9` दाएँ खंड में panels को बाएँ से दाएँ गिनता है, tray को छोड़कर क्योंकि उसका अपना कोई panel नहीं है। इसलिए संख्या उस icon से मेल खाती है जिसकी ओर आप इशारा करेंगे।

### Tailscale और Dropbox

बार पर दो और विजेट तभी दिखाई देते हैं जब आप **Install → Service** से मिलती-जुलती सेवा install कर लें, और दोनों के बारे में जानना सार्थक है क्योंकि वे status बताने से कहीं अधिक करते हैं।

**Tailscale** panel tailnet को connect और disconnect करता है, accounts के बीच बदलता है, और एक exit node चुनता है (आपकी अपनी machines और Mullvad regions दोनों उस सूची में दिखाई देते हैं)। यह आपकी machines को browse भी करता है — और किसी एक को चुने होने पर, `s` उसके पास Taildrop के माध्यम से फ़ाइलें भेजता है, जो आपके phone या किसी अन्य laptop पर फ़ाइल ले जाने का सबसे तेज़ तरीका है। `c` machine का IP copy करता है, `n` उसका नाम, और `d` उसका पूरा DNS नाम। प्रत्येक machine पंक्ति पर एक send बटन भी है, यदि आप क्लिक करना पसंद करते हैं। terminal से वही काम `omarchy tailscale send <machine> [file...]` है।

**Dropbox** panel login संभालता है, दिखाता है कि आपने कितना storage उपयोग किया है, और हाल में synced फ़ाइलों को सूचीबद्ध करता है।

किसी भी सेवा को हटाने से उसका विजेट बार से वापस हट जाता है।

## संकेतक

केंद्र में मौजूद छोटा समूह indicators विजेट है। ये उन modes के लिए status glyphs हैं जो आपने चालू किए हैं: do not disturb, night light, एक कतार में लगा [reminder](09-reminders.md), एक सक्रिय screen recording, और stay awake, साथ ही चेतावनियाँ जब passwordless sudo चालू हो या कोई remote session से जुड़ा हो। ये mode सक्रिय होने पर जगमगा उठते हैं और अन्यथा रास्ते से दूर रहते हैं — उन पर झलक देखने के लिए ठीक उनके बगल में hover करें, जहाँ निष्क्रिय वाले बैठते होंगे। किसी संकेतक पर क्लिक करने से वह mode toggle हो जाता है। एक और केवल status के लिए है: एक remote session लाल रंग से जगमगाता है जब कोई gliff के माध्यम से इस machine से जुड़ा हो।

यदि आप चाहते हैं कि वे हमेशा दिखाई दें, तो विजेट पर `alwaysShow` को `true` पर set करें। और यदि आप केवल उनमें से कुछ की ही परवाह करते हैं, तो जो आप चाहते हैं उन्हें `items` में सूचीबद्ध करें: `["Dnd", "Reminder", "NightLight"]`। आपके पास एक से अधिक indicators विजेट हो सकते हैं, इसलिए विभिन्न खंड विभिन्न subsets दिखा सकते हैं।

## बार को पुनर्व्यवस्थित करना

बार स्वयं को configure करती है। चीज़ों को इधर-उधर ले जाने के लिए आपको कोई config फ़ाइल खोलनी नहीं पड़ती।

बार के केंद्र के आसपास कोई खाली हिस्सा पकड़ें और उसे स्क्रीन के किसी अन्य किनारे की ओर खींचें, और बार वहाँ चली जाती है — बायाँ, दायाँ, ऊपर या नीचे, सब काम करता है, और हर विजेट अपने को अनुकूलित कर लेता है (vertical bars compact icon-only रूपों में बदल जाती हैं)। एक click-and-hold वही drag शुरू करता है। बार background को clear से glassy से opaque तक cycle करने के लिए उसी खाली जगह पर double-left-click करें। और किसी भी विजेट को उसके क्रम को बदलने के लिए या उसे किसी अन्य खंड में फेंकने के लिए खींचें; अन्य विजेट जहाँ वह उतरेगा वहाँ जगह बनाने के लिए अलग-अलग खिसक जाते हैं।

बार का मध्य एक box है: जो कुछ भी उसमें है वह एक समूह के रूप में केंद्रित रहता है, और उसके किसी भी ओर के विजेट उसके किनारों से लटके रहते हैं। जब आप किसी विजेट को खींचते हैं तो box एक outline के रूप में दिखाई देता है, या जब वह खाली हो तो बार के पार एक रेखा के रूप में, और आप उसमें या उसके बगल में छोड़ सकते हैं। जब कोई drop box में उतरने वाला होता है, तो box उस विजेट को अपने अंदर लेने के लिए बढ़ जाता है।

कोई विजेट जिसे आप आसपास तो रखना चाहते हैं लेकिन हमेशा दृष्टि में नहीं, वह tray के drawer में जा सकता है: उसे tray पर खींचें, और drawer उसे लेने के लिए खुल जाता है। वह वहाँ app icons के बाद बैठता है, जब भी drawer आता है तब दिखाई देता है, और जब उसका panel खुला हो तो अपने drawer को खुला रखता है। उसे वापस बार पर खींचकर बाहर निकालें और उसे वापस रख दें।

यदि आप menu से चुनना पसंद करते हैं, तो **Appearance → Menu Bar** के पास position है, और **Bar Background** चुनता है कि बार कैसे बनाई जाती है: **Opaque Bar**, **Glassy Bar** (पारदर्शी, उसके पीछे जो है वह धुंधला किया हुआ), या **Clear Bar**।

इन्हीं चीज़ों के commands भी हैं, जो आप [dotfiles](31-dotfiles.md) setup के लिए चाहेंगे:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

किसी विजेट को पूरी तरह जोड़ने या हटाने के लिए, plugin commands का उपयोग करें। `omarchy plugin list` प्रत्येक विजेट को, जिसे shell जानता है, उसके id के साथ print करता है, और फिर:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## बार को छिपाना

`Super + Shift + Space` shell को मारे बिना बार को बंद और वापस चालू toggle करता है — panels और hotkeys काम करते रहते हैं, आपको बस pixels वापस मिल जाते हैं। यह menu में **Appearance → Menu Bar → Hide Bar** के अंतर्गत भी है।

## कॉन्फ़िग फ़ाइल

यह सब `~/.config/omarchy/shell.json` में, `bar` key के अंतर्गत संग्रहीत है। यहाँ एक संक्षिप्त संस्करण है:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

प्रत्येक विजेट पाँच layout arrays में से एक में एक प्रविष्टि है, और उसकी settings उसी प्रविष्टि पर inline बैठती हैं — कोई अलग settings फ़ाइल नहीं है और कोई `config` sub-object नहीं है। Clock के `format`, `formatAlt` (जिस पर right-click cycle करता है), और `verticalFormat` सभी वहीं `{ "id": "omarchy.clock" }` पर रहते हैं।

`center` बार के मध्य में मौजूद box है: उसमें जो कुछ भी है वह स्क्रीन पर एक समूह के रूप में केंद्रित होता है। `centerBegin` और `centerEnd` box के दोनों ओर लटके रहते हैं, इसी तरह weather और update badge के आते-जाते रहने पर भी clock बिल्कुल केंद्र में बना रहता है। `center` में एक से अधिक विजेट रखें और वे एक साथ केंद्रित होते हैं; इसे खाली छोड़ दें और `centerBegin` और `centerEnd` बार के मध्य में मिल जाते हैं।

एक नियम जिसे आत्मसात करना सार्थक है: **एक बार जब आपके पास अपना `shell.json` हो जाता है, तो वही प्रामाणिक होता है**। जब तक आप कुछ भी customize नहीं करते, shell Omarchy की default फ़ाइल पढ़ता है। जिस क्षण आप कोई विजेट खींचते हैं, `omarchy bar` चलाते हैं, या फ़ाइल को स्वयं edit करते हैं, आप उसके स्वामी हो जाते हैं — कोई deep merge नहीं होती, इसलिए भविष्य की Omarchy releases में नए default विजेट आपकी बार पर स्वचालित रूप से दिखाई नहीं देंगे। जब भी आप एक साफ़ शुरुआत चाहते हैं, `omarchy bar defaults` shipped layout को वापस रख देता है।

यही फ़ाइल आपकी idle timings को भी शीर्ष स्तर पर, `bar` key के बाहर रखती है: `idle.screensaver` और `idle.lock`, दोनों आपके idle हो जाने के बाद से सेकंडों में। इसलिए default screensaver 150 सेकंड पर शुरू होता है और lock 300 पर।
