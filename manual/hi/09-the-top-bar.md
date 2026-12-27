# ऊपरी पट्टी

आपकी स्क्रीन के ऊपर की पट्टी ही ऊपरी पट्टी है। यह आपके workspaces, घड़ी, और ध्वनि, नेटवर्क, बैटरी व बाकी सब की स्थिति दिखाती है, और इस पर हर icon एक panel खोलता है जहाँ आप वे चीज़ें बदलते हैं। यह desktop का वह एक हिस्सा है जो हमेशा स्क्रीन पर रहता है, इसलिए यह जानना फ़ायदेमंद है कि वे सभी छोटे-छोटे glyphs क्या करते हैं।

ऊपरी पट्टी Omarchy shell का हिस्सा है, वही एकल program जो menu, notifications, volume और brightness popups, और lock screen भी बनाता है। इसीलिए यह बाकी हर चीज़ के साथ बिल्कुल मेल खाती है और इसीलिए कोई panel किसी नए app को शुरू करने के बजाय तुरंत खुलता है।

## डिफ़ॉल्ट रूप से इस पर क्या होता है

ऊपरी पट्टी के तीन हिस्से होते हैं:

- **बाएँ:** Omarchy logo (जो Omarchy menu खोलता है) और workspace संकेतक।
- **केंद्र:** स्थिति [संकेतक](#indicators), घड़ी, Elsewhen (एक विश्व घड़ी), मौसम, और एक Omarchy update badge।
- **दाएँ:** system tray (चल रहे apps के icons), keyboard layout, agents, bluetooth, audio, network, display, और power।

![ऊपरी पट्टी का बायाँ हिस्सा: Omarchy logo और workspace संख्याएँ](images/top-bar-left.webp)
![ऊपरी पट्टी का केंद्र: स्थिति संकेतक, घड़ी, विश्व घड़ी, और मौसम](images/top-bar-center.webp)

![ऊपरी पट्टी का दायाँ हिस्सा: tray, फिर agents, bluetooth, audio, display, network, और power](images/top-bar-right.webp)

इनमें से कुछ तभी दिखाई देते हैं जब उनके पास कहने को कुछ होता है:

- keyboard layout तभी दिखाई देता है जब आपने एक से ज़्यादा layout या input method कॉन्फ़िगर किया हो।
- update badge तभी दिखाई देता है जब कोई Omarchy update प्रतीक्षा में हो।
- जब आपका webcam उपयोग में होता है, तो दाईं ओर एक camera widget दिखाई देता है, जिसमें उसकी तस्वीर के लिए gamma, contrast, और saturation होते हैं।
- जब वह microphone प्लग इन होता है, तो दाईं ओर एक Shure MV7+ widget दिखाई देता है।

## इधर-उधर क्लिक करना

लगभग हर widget बाएँ, दाएँ, और मध्य क्लिक पर कुछ करता है, और कई scrolling पर भी प्रतिक्रिया देते हैं। यही वह हिस्सा है जो लोगों से छूट जाता है: दाएँ और मध्य बटनों में ही बहुत सारी अच्छी चीज़ें छिपी होती हैं।

| Widget | बायाँ क्लिक | दायाँ क्लिक | मध्य क्लिक / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | नया terminal | — |
| Workspaces | इस monitor पर उस workspace पर जाएँ | — | Scroll: अगला/पिछला workspace |
| घड़ी | Calendar popup | label format को बदलते जाएँ | मध्य: timezone picker |
| विश्व घड़ी | World clock panel | Refresh करें | मध्य: refresh करें |
| मौसम | Forecast popup | notification के रूप में पूरा मौसम | मध्य: refresh करें |
| Audio | Audio panel | Mute करें | मध्य: panel · scroll: volume |
| Microphone | mic को mute करें | — | मध्य: audio panel · scroll: input volume |
| Network | Network panel | — | — |
| Bluetooth | Bluetooth panel | radio को toggle करें | — |
| Display | Display panel | — | Scroll: brightness |
| Power | Power panel | battery प्रतिशत को toggle करें | — |
| Media | Play/pause | Cover-art popup | मध्य: अगला · scroll: पिछला/अगला |
| Agents | Agents panel | अपना agent लॉन्च करें | मध्य: उपयोग refresh करें |
| Tray | drawer दिखाने के लिए hover करें | प्रबंधित करने के लिए chevron पर दायाँ क्लिक करें | — |
| Omarchy update | update चलाएँ | — | — |

उस तालिका में सब कुछ आपकी ऊपरी पट्टी पर शुरू से मौजूद नहीं होता। media widget (जो अभी चल रहा है, एक scrolling track और artist के साथ) और microphone widget दोनों ही अंतर्निहित हैं लेकिन डिफ़ॉल्ट रूप से बंद रहते हैं। अगर आप उन्हें चाहते हैं तो उन्हें जोड़ें, जैसा कि [पट्टी को फिर से व्यवस्थित करना](#rearranging-the-bar) के अंतर्गत बताया गया है।

## Panels

ऊपरी पट्टी पर किसी icon पर क्लिक करने से एक panel खुलता है, जो tooltip के बजाय sliders, सूचियों, और keyboard navigation वाला एक उचित popup होता है। हर एक का एक hotkey भी होता है, ताकि आपको कभी किसी 16-pixel glyph पर निशाना न लगाना पड़े:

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
| `Super + Ctrl + 1-9` | दाएँ हिस्से में nth panel को toggle करें |

Bluetooth, Audio, Display, और Power Omarchy menu में _Setup > Hardware_ के अंतर्गत भी हैं, और Wi-Fi _Setup > Network_ के अंतर्गत है, हर एक तब तक जब तक उसका icon पट्टी पर है।

Panels सिर्फ़ जानकारी दिखाने के लिए नहीं हैं। यहीं आप असल काम करते हैं:

- **Audio** में एक master volume slider, एक output-device picker, और एक per-app mixer होता है, ताकि आप बाकी सब को छुए बिना उस एक browser tab की आवाज़ कम कर सकें।
- **Network** Wi-Fi के लिए scan करता है, signal strength दिखाता है, कनेक्ट करता है, और आपको एक DNS provider चुनने देता है।
- **Bluetooth** आपके devices को connect/disconnect और battery स्तरों के साथ सूचीबद्ध करता है। किसी नए को pair करना [ध्वनि और Bluetooth](#sound-and-bluetooth) के अंतर्गत बताया गया है।
- **Power** आपकी battery का charge, आकार, और स्वास्थ्य दिखाता है, और यह भी कि पिछली sleep ने कितनी battery इस्तेमाल की। यह battery स्तर के पिछले 24 घंटों और power पर बिताए समय को chart करता है (किसी घंटे पर hover करके देखें कि उसने क्या इस्तेमाल किया) आपके screen-on समय के साथ-साथ। यह battery को बचाने के लिए charging को सीमित भी करता है (यात्रा के समय के लिए 100% तक एक बार top-up के साथ), और power profiles बदलता है (यह battery और AC के लिए अलग-अलग पसंद याद रखता है)।
- **Display** एक समय में एक display दिखाता है, उसकी brightness, text size, scale, resolution, और refresh rate के साथ। एक से ज़्यादा स्क्रीन होने पर, नीचे एक map उन सभी को उनके सापेक्ष आकारों में दिखाता है: उन्हें व्यवस्थित करने के लिए एक को दूसरे के बगल में drag करें, उसे rotate करने के लिए उस पर right-click करें, या पूरे setup को Extend और Mirror के बीच बदलें। अधिक जानकारी के लिए [monitors](34-monitors.md) देखें।
- **Clock** ISO week संख्याओं और month stepping के साथ एक month grid खोलता है।
- **World clock** हर शहर के लिए एक पंक्ति रखता है, उसके मौसम और उसके दिन की प्रगति के साथ। Search कस्बों के साथ-साथ time zones को भी ढूँढता है, इसलिए Fort Lauderdale, Fort Lauderdale ही है, New York नहीं। अगर ऊपर की पंक्ति गलत शहर का नाम बताती है, तो उस पर क्लिक करें और बताएँ कि आप कहाँ हैं। किसी अन्य time zone पर कहीं चुनें और system clock भी वहाँ चला जाता है, जो यात्रा के समय काम आता है। किसी शहर पर hover करें और वहाँ कौन रहता है यह बताने के लिए person बटन पर क्लिक करें: सादे नाम, या `@` GitHub handles ताकि उनके चेहरे भी साथ आ जाएँ।

हर panel mouse के साथ-साथ keyboard भी लेता है: arrows चलते हैं, `Return` सक्रिय करता है, `Tab` पड़ोसी panel पर जाता है, और `Esc` बंद करता है।

`Super + Ctrl + 1-9` दाएँ हिस्से में panels को बाएँ से दाएँ गिनता है, tray को छोड़कर क्योंकि उसका अपना कोई panel नहीं है। इसलिए संख्या उसी icon से मेल खाती है जिसकी ओर आप इशारा करेंगे।

### Tailscale और Dropbox

दो और widgets ऊपरी पट्टी पर तभी दिखाई देते हैं जब आप _Install > Service_ से मेल खाती service इंस्टॉल करते हैं, और दोनों सिर्फ़ स्थिति बताने से ज़्यादा करते हैं। services के बारे में स्वयं जानने के लिए [व्यावसायिक apps और services](22-commercial-apps-services.md) देखें।

**Tailscale** panel आपके tailnet (वह निजी network जो Tailscale आपकी machines का बनाता है) को connect और disconnect करता है, accounts के बीच बदलता है, और एक exit node चुनता है, एक machine जिससे आपका internet traffic बाहर निकलता है (आपकी अपनी machines और Mullvad regions दोनों उस सूची में दिखाई देते हैं)।

यह आपकी machines को browse भी करता है। एक चयनित होने पर, `s` Taildrop, Tailscale के file transfer, के ज़रिए उसे files भेजता है, जो किसी file को आपके phone या किसी अन्य laptop पर ले जाने का सबसे तेज़ तरीका है। `c` machine का IP copy करता है, `n` उसका नाम, और `d` उसका पूरा DNS नाम। अगर आप क्लिक करना पसंद करते हैं, तो हर machine पंक्ति पर एक send बटन भी है। terminal से वही काम `omarchy tailscale send <machine> [file...]` है। अधिक जानकारी के लिए [networking](36-networking.md) देखें।

**Dropbox** panel login संभालता है, दिखाता है कि आपने कितना storage इस्तेमाल किया है, और हाल ही में sync हुई files को सूचीबद्ध करता है।

किसी भी service को हटाने से उसका widget ऊपरी पट्टी से वापस हट जाता है।

## ध्वनि और Bluetooth

दो panels आप जो सुनते हैं और जो आपको सुनता है उसके बारे में सब कुछ कवर करते हैं: `Super + Ctrl + A` पर Audio और `Super + Ctrl + B` पर Bluetooth। दोनों ऊपरी पट्टी में अपने icons से भी खुलते हैं।

### Bluetooth headphones, speakers, mice, और keyboards को जोड़ना

1. device को pairing mode में डालें। यह आमतौर पर उसके power या Bluetooth बटन को तब तक लंबे समय तक दबाना होता है जब तक कोई light झपकने न लगे।
2. `Super + Ctrl + B` से Bluetooth panel खोलें। खुलते ही यह scan करता है। अगर Bluetooth बंद है, तो पहले panel में उसे चालू करें।
3. _AVAILABLE_ के अंतर्गत device ढूँढें और _Pair_ दबाएँ।

बस इतना ही। device ऊपर _CONNECTED_ में चला जाता है, और तब से जब भी वह पास में चालू होता है तो अपने आप फिर से कनेक्ट हो जाता है। जब वह दूर होता है तो वह panel में _PAIRED_ के अंतर्गत रहता है, जहाँ आप उसे हाथ से _Connect_ कर सकते हैं, _Disconnect_ कर सकते हैं, या फिर से शुरू करने के लिए _Forget_ कर सकते हैं।

अगर headphones कनेक्ट होने के बाद भी ध्वनि laptop से आती रहती है, तो Audio panel में उन्हें output के रूप में चुनें।

### ध्वनि कहाँ से आएगी और कहाँ जाएगी, यह चुनना

Audio panel के तीन हिस्से होते हैं:

- _OUTPUT_ में volume होता है, और हर वह जगह जहाँ ध्वनि जा सकती है: laptop speakers, headphones, HDMI के ज़रिए एक monitor, एक Bluetooth speaker। सब कुछ वहाँ भेजने के लिए किसी एक पर क्लिक करें, जिसमें वह भी शामिल है जो पहले से चल रहा है। noise cancelling वाले AirPods यहाँ अपनी battery और तीन listening modes भी दिखाते हैं: _Noiseless_ दुनिया को बाहर रोक देता है, _Adaptive_ उसके अनुसार समायोजित होता है, और _Transparent_ उसे अंदर आने देता है।
- _INPUT_ microphones के लिए वही काम करता है।
- _SOURCES_ हर उस app को सूचीबद्ध करता है जो अभी ध्वनि बना रहा है, उसकी अपनी volume के साथ, ताकि आप बाकी को छुए बिना एक browser tab या एक game की आवाज़ कम कर सकें। यह तभी दिखाई देता है जब कुछ चल रहा होता है।

keyboard पर, volume और mute keys वही करते हैं जिसकी आप अपेक्षा करेंगे, और volume up या down के साथ `Alt` छोटे चरणों में चलता है। `Shift + Mute` अगले output पर कूदता है, जो speakers और headphones के बीच बदलने का तेज़ तरीका है। microphone mute key mic को mute करती है।

### Terminal से

| Command | यह क्या करता है |
| --- | --- |
| `omarchy bluetooth status` | क्या Bluetooth चालू है, और क्या कनेक्ट है |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, reboots के बाद भी याद रखा जाता है |
| `omarchy bluetooth scan` | पास के devices ढूँढें |
| `omarchy bluetooth pair "AirPods Pro"` | नाम या address से किसी device को pair, trust, और connect करें |
| `omarchy bluetooth connect`, `disconnect`, `forget` | panel के बटनों जैसा ही |
| `omarchy audio output switch` | अगले output पर जाएँ |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, या सूक्ष्म चरणों के लिए `+1` और `-1` |
| `omarchy audio input mute` | microphone को mute या unmute करें |

अगर ध्वनि या Bluetooth पूरी तरह काम करना बंद कर दे, तो [समस्या निवारण](50-troubleshooting.md) देखें।

## संकेतक

केंद्र में छोटा समूह ही indicators widget है। ये उन modes के लिए स्थिति glyphs हैं जिन्हें आपने चालू किया है: do not disturb, night light, एक कतार में लगा [reminder](13-reminders.md), एक सक्रिय screen recording, और stay awake, साथ ही passwordless sudo या [passwordless login](49-security.md#passwordless-login) चालू होने पर लाल चेतावनियाँ। जब mode सक्रिय होता है तो ये जगमगाते हैं और अन्यथा रास्ते से हटे रहते हैं। उनके ठीक बगल में hover करें, जहाँ निष्क्रिय वाले बैठते, और वे धुंधले होकर दिखाई देते हैं, ताकि आप उसका hotkey जाने बिना किसी एक को चालू करने के लिए उस पर क्लिक कर सकें। किसी सक्रिय वाले पर क्लिक करने से वह वापस बंद हो जाता है। एक और सिर्फ़ स्थिति के लिए है: जब कोई gliff के ज़रिए इस machine से कनेक्ट होता है, तो एक remote session लाल हो जाता है। modes स्वयं [toggles](16-toggles-idle-screensaver.md) में बताए गए हैं।

अगर आप चाहते हैं कि वे हमेशा दिखाई दें, तो [config file](#the-config-file) में `omarchy.indicators` प्रविष्टि पर `alwaysShow` को `true` पर set करें। और अगर आपको उनमें से सिर्फ़ कुछ की ही परवाह है, तो जिन्हें आप चाहते हैं उन्हें `items` में सूचीबद्ध करें: `["Dnd", "Reminder", "NightLight"]`। आपके पास एक से ज़्यादा indicators widgets हो सकते हैं, इसलिए अलग-अलग हिस्से अलग-अलग subsets दिखा सकते हैं।

## पट्टी को फिर से व्यवस्थित करना

चीज़ों को इधर-उधर करने के लिए आपको कोई config file नहीं खोलनी पड़ती। आप यह mouse से करते हैं:

- **पट्टी को हटाएँ।** केंद्र के आसपास पट्टी के किसी खाली हिस्से को पकड़ें और उसे किसी अन्य स्क्रीन किनारे की ओर drag करें, और पट्टी वहाँ चली जाती है। बाएँ, दाएँ, ऊपर, या नीचे सभी काम करते हैं, और हर widget अनुकूल हो जाता है (ऊर्ध्वाधर पट्टियाँ संक्षिप्त icon-only रूपों पर वापस आ जाती हैं)। click-and-hold भी वही drag शुरू करता है।
- **इसकी पृष्ठभूमि बदलें।** पट्टी की पृष्ठभूमि को clear से glassy से opaque तक बदलते जाने के लिए उसी खाली जगह पर double-left-click करें।
- **किसी widget को हटाएँ।** किसी widget को फिर से क्रमबद्ध करने या उसे किसी अन्य हिस्से में फेंकने के लिए उसे drag करें। अन्य widgets जहाँ वह उतरेगा वहाँ जगह बनाने के लिए अलग-अलग खिसक जाते हैं।

पट्टी का मध्य एक box है: जो कुछ भी इसमें है वह एक समूह के रूप में केंद्रित रहता है, और इसके दोनों ओर के widgets इसके किनारों से लटके रहते हैं। जब आप किसी widget को drag करते हैं तो box एक outline के रूप में दिखाई देता है, या खाली होने पर पट्टी के आर-पार एक रेखा के रूप में, और आप इसमें या इसके बगल में drop कर सकते हैं। जब कोई drop box में उतरने वाला होता है, तो box widget को अंदर लेने के लिए बढ़ जाता है।

एक widget जिसे आप आसपास तो चाहते हैं लेकिन हमेशा दृष्टि में नहीं, वह tray के drawer में जा सकता है: उसे tray पर drag करें, और drawer उसे लेने के लिए खुल जाता है। वह वहाँ app icons के बाद बैठता है, जब भी drawer दिखाई देता है तब दिखाई देता है, और जब उसका panel ऊपर होता है तो अपने drawer को खुला रखता है। उसे वापस पट्टी पर drag करके वापस रख दें।

अगर आप किसी menu से चुनना पसंद करते हैं, तो _Appearance > Menu Bar_ में स्थिति है, और _Background_ चुनता है कि पट्टी कैसे बनाई जाए: _Opaque_, _Glassy_ (पारदर्शी, जिसके पीछे जो है वह धुंधला होता है), या _Clear_।

उन्हीं चीज़ों के commands भी हैं, जो आपको [dotfiles](44-dotfiles.md) setup के लिए चाहिए:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

किसी widget को पूरी तरह जोड़ने या हटाने के लिए, plugin commands का उपयोग करें। `omarchy plugin list` shell को ज्ञात हर widget को उसके id के साथ छापता है, और फिर:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Taskbar या menu bar

तीन और widgets अंतर्निहित हैं और डिफ़ॉल्ट रूप से बंद हैं, एक ऐसी पट्टी के लिए जो उस computer की पट्टी जैसी काम करती है जहाँ से आप आए हैं। वे ऊपर या नीचे की पट्टी पर दिखाई देते हैं।

| Widget | यह क्या है | इसे चालू करें |
| --- | --- | --- |
| Window list | workspace की windows icon और title के अनुसार। किसी एक पर focus करने के लिए, या जिसमें आप हैं उसे minimize करने के लिए उस पर क्लिक करें; middle-click उसे बंद करता है | `omarchy plugin enable omarchy.window-list` |
| Menu bar | जिस app में आप हैं और उसकी windows के लिए menus, और जब Omarchy menu पट्टी पर न हो तो system के लिए एक | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Omarchy version और खाली memory | `omarchy plugin enable omarchy.screen-title` |

window list और menu bar minimized windows को भी वापस लाते हैं, इसलिए दोनों में से किसी के चालू होने पर आप dock को बंद करके भी minimize कर सकते हैं।

Omarchy menu अपने logo के बगल में एक शब्द रख सकता है, जैसे Start:

```bash
omarchy bar set omarchy.menu label Start
```

## पट्टी को छिपाना

`Super + Shift + Space` पट्टी को बंद और वापस चालू करता है। Panels और hotkeys काम करते रहते हैं, आपको बस pixels वापस मिल जाते हैं। यह menu में _Appearance > Menu Bar > Hide_ के अंतर्गत भी है।

## Config file

यह सब `~/.config/omarchy/shell.json` में, `bar` key के अंतर्गत संग्रहीत है। यहाँ एक छाँटा हुआ संस्करण है:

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

हर widget पाँच layout arrays में से किसी एक में एक प्रविष्टि है, और उसकी settings उसी प्रविष्टि पर inline बैठती हैं। कोई अलग settings file नहीं है और कोई `config` sub-object नहीं है। घड़ी का `format`, `formatAlt` (जिस पर right-click बदलता जाता है), और `verticalFormat` सभी ठीक वहीं `{ "id": "omarchy.clock" }` पर रहते हैं।

`center` पट्टी के मध्य का box है: इसमें सब कुछ स्क्रीन पर एक समूह के रूप में केंद्रित होता है। `centerBegin` और `centerEnd` box के दोनों ओर लटके रहते हैं, इसीलिए मौसम और update badge के आने-जाने के बावजूद घड़ी ठीक केंद्र में रहती है। `center` में एक से ज़्यादा widget डालें और वे एक साथ केंद्रित होते हैं; इसे खाली छोड़ दें और `centerBegin` और `centerEnd` पट्टी के मध्य में मिल जाते हैं।

एक नियम जिसे आत्मसात करना फ़ायदेमंद है: **एक बार जब आपके पास अपना `shell.json` हो, तो वही मायने रखता है**। जब तक आप कुछ भी customize नहीं करते, shell Omarchy की डिफ़ॉल्ट file पढ़ता है। जिस क्षण आप किसी widget को drag करते हैं, `omarchy bar` चलाते हैं, या file को स्वयं edit करते हैं, वह आपकी हो जाती है। Omarchy अपने defaults को आपकी file में merge नहीं करता, इसलिए भविष्य के Omarchy releases में नए डिफ़ॉल्ट widgets आपकी पट्टी पर अपने आप नहीं दिखाई देंगे। जब भी आप एक साफ़ शुरुआत चाहते हैं, `omarchy bar defaults` भेजी गई layout को वापस रख देता है।

वही file शीर्ष स्तर पर, `bar` key के बाहर, आपके idle timings भी रखती है। [idle](16-toggles-idle-screensaver.md#idle) देखें।
