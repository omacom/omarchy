# ऊपरी बार

आपकी स्क्रीन के ऊपर वाली पट्टी ही ऊपरी बार है। यह आपके workspaces, घड़ी, और ध्वनि, network, battery व बाकी सबकी स्थिति दिखाती है, और इस पर मौजूद हर icon एक panel खोलता है जहाँ आप वे चीज़ें बदलते हैं। यह desktop का इकलौता हिस्सा है जो हमेशा स्क्रीन पर रहता है, इसलिए यह जानना फ़ायदेमंद है कि वे सभी छोटे-छोटे glyphs क्या करते हैं।

ऊपरी बार Omarchy shell का हिस्सा है, वही इकलौता program जो menu, notifications, volume और brightness popups, और lock screen भी बनाता है। इसीलिए यह बाकी सब चीज़ों के साथ बिल्कुल सही theme होती है और इसीलिए कोई panel किसी नए app को शुरू करने के बजाय तुरंत खुलता है।

## डिफ़ॉल्ट रूप से इस पर क्या-क्या होता है

ऊपरी बार के तीन खंड हैं:

- **बायाँ:** Omarchy logo (जो Omarchy menu खोलता है) और workspace संकेतक।
- **मध्य:** स्थिति [संकेतक](#indicators), घड़ी, Elsewhen (एक विश्व घड़ी), मौसम, और एक Omarchy update badge।
- **दायाँ:** system tray (चल रहे apps के icons), keyboard layout, agents, bluetooth, audio, network, display, और power। जब कई लोग [कंप्यूटर साझा करते हैं](49-security.md#sharing-a-computer), तो अंत में उनके बीच स्विच करने के लिए एक icon होता है।

![ऊपरी बार का बायाँ हिस्सा: Omarchy logo और workspace संख्याएँ](images/top-bar-left.webp)
![ऊपरी बार का मध्य हिस्सा: स्थिति संकेतक, घड़ी, विश्व घड़ी, और मौसम](images/top-bar-center.webp)

![ऊपरी बार का दायाँ हिस्सा: tray, फिर agents, bluetooth, audio, display, network, और power](images/top-bar-right.webp)

इनमें से कुछ तभी दिखते हैं जब उनके पास कहने को कुछ हो:

- keyboard layout तभी दिखता है जब आपने एक से ज़्यादा layout या input method configure किया हो।
- update badge तभी दिखता है जब कोई Omarchy update इंतज़ार कर रहा हो।
- जब आपका webcam उपयोग में होता है, तो दाईं ओर एक camera widget दिखता है, जिसमें उसके picture के लिए gamma, contrast, और saturation होते हैं।
- जब वह microphone plugged in होता है, तो दाईं ओर एक Shure MV7+ widget दिखता है।

## यहाँ-वहाँ click करना

लगभग हर widget बाएँ, दाएँ, और मध्य click पर कुछ करता है, और कई scrolling पर भी प्रतिक्रिया देते हैं। यही वह हिस्सा है जो लोगों से छूट जाता है: दाएँ और मध्य buttons में ही बहुत-सी अच्छी चीज़ें छिपी होती हैं।

| Widget | बायाँ | दायाँ | मध्य / scroll |
| --- | --- | --- | --- |
| Menu | Omarchy menu | नया terminal | — |
| Workspaces | इस monitor पर उस workspace पर focus करें | — | Scroll: अगला/पिछला workspace |
| Clock | Calendar popup | label format को cycle करें | मध्य: timezone picker |
| World clock | World clock panel | Refresh | मध्य: refresh |
| Weather | Forecast popup | पूर्ण मौसम एक notification के रूप में | मध्य: refresh |
| Audio | Audio panel | Mute | मध्य: panel · scroll: volume |
| Microphone | mic को mute करें | — | मध्य: audio panel · scroll: input volume |
| Network | Network panel | — | — |
| Bluetooth | Bluetooth panel | radio को toggle करें | — |
| Display | Display panel | — | Scroll: brightness |
| Power | Power panel | battery प्रतिशत को toggle करें | — |
| Media | Play/pause | Cover-art popup | मध्य: next · scroll: prev/next |
| Agents | Agents panel | अपना agent launch करें | मध्य: usage refresh करें |
| Tray | drawer दिखाने के लिए hover करें | manage करने के लिए chevron पर right click करें | — |
| Omarchy update | update चलाएँ | — | — |

उस table में सब कुछ आपकी ऊपरी बार पर शुरुआत से नहीं होता। media widget (अभी क्या चल रहा है, scrolling track और artist के साथ) और microphone widget दोनों built in हैं लेकिन डिफ़ॉल्ट रूप से बंद हैं। अगर आप उन्हें चाहते हैं तो उन्हें जोड़ें, जैसा [बार को फिर से व्यवस्थित करना](#rearranging-the-bar) के तहत बताया गया है।

## panels

ऊपरी बार पर किसी icon पर click करने से एक panel खुलता है, जो tooltip के बजाय sliders, lists, और keyboard navigation वाला एक सही popup होता है। हर एक के पास एक hotkey भी है, ताकि आपको कभी 16-pixel glyph पर निशाना न लगाना पड़े:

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

Bluetooth, Audio, Display, और Power Omarchy menu में _Setup > Hardware_ के तहत भी हैं, और Wi-Fi _Setup > Network_ के तहत है, हर एक तब तक जब तक उसका icon बार पर है।

panels सिर्फ़ read-outs नहीं हैं। यही वह जगह है जहाँ आप असल में वह काम करते हैं:

- **Audio** में एक master volume slider, एक output-device picker, और एक per-app mixer है, ताकि आप बाकी सब कुछ छुए बिना उस एक browser tab को धीमा कर सकें।
- **Network** Wi-Fi के लिए scan करता है, signal strength दिखाता है, connect करता है, और आपको एक DNS provider चुनने देता है।
- **Bluetooth** आपके devices को connect/disconnect और battery levels के साथ list करता है। किसी नए को pair करना [ध्वनि और Bluetooth](#sound-and-bluetooth) के तहत बताया गया है।
- **Power** आपकी battery की charge, size, और health दिखाता है, और पिछली sleep ने कितनी battery इस्तेमाल की। यह पिछले 24 घंटों के battery level और power पर बिताए समय को chart करता है (किसी घंटे पर hover करके देखें कि उसने क्या इस्तेमाल किया) आपके screen-on time के साथ-साथ। यह battery को बचाने के लिए charging को सीमित भी करता है (यात्रा के समय के लिए 100% तक एक बार top-up के साथ), और power profiles स्विच करता है (यह battery और AC के लिए अलग-अलग पसंद याद रखता है)।
- **Display** एक समय में एक display दिखाता है, उसकी brightness, text size, scale, resolution, और refresh rate के साथ। एक से ज़्यादा स्क्रीन के साथ, नीचे एक map उन सभी को उनके सापेक्ष आकारों में दिखाता है: किसी एक को दूसरे के बगल में drag करके उन्हें व्यवस्थित करें, किसी एक पर right-click करके उसे rotate करें, या पूरे setup को Extend और Mirror के बीच स्विच करें। अधिक जानकारी के लिए [monitors](34-monitors.md) देखें।
- **Clock** ISO week numbers और month stepping के साथ एक month grid खोलता है।
- **World clock** हर शहर के लिए एक row रखता है, उसके मौसम और उसका दिन कैसा चल रहा है, इसके साथ। Search towns के साथ-साथ time zones भी ढूँढता है, ताकि Fort Lauderdale, Fort Lauderdale ही हो, New York नहीं। अगर ऊपर वाली line गलत शहर का नाम देती है, तो उस पर click करें और बताएँ कि आप कहाँ हैं। किसी दूसरे time zone पर कोई जगह चुनें और system clock भी वहीं चली जाती है, जो यात्रा के समय काम आता है। किसी शहर पर hover करें और person button पर click करके बताएँ कि वहाँ कौन रहता है: साधारण नाम, या `@` GitHub handles ताकि उनके चेहरे भी साथ आ जाएँ।

हर panel mouse के साथ-साथ keyboard भी लेता है: arrows चलते हैं, `Return` activate करता है, `Tab` पड़ोसी panel पर जाता है, और `Esc` बंद करता है।

`Super + Ctrl + 1-9` दाएँ खंड में panels को बाएँ से दाएँ गिनता है, tray को छोड़कर क्योंकि उसका अपना कोई panel नहीं है। इसलिए संख्या उसी icon से मेल खाती है जिसकी ओर आप इशारा करेंगे।

### Tailscale और Dropbox

दो और widgets ऊपरी बार पर तभी दिखते हैं जब आप _Install > Service_ से मिलती-जुलती service install करते हैं, और दोनों स्थिति बताने से ज़्यादा करते हैं। services के बारे में खुद [commercial apps & services](22-commercial-apps-services.md) देखें।

**Tailscale** panel आपके tailnet (Tailscale आपकी machines से बनाता निजी network) को connect और disconnect करता है, accounts के बीच स्विच करता है, और एक exit node चुनता है, एक machine जिससे आपका internet traffic बाहर निकलता है (उस list में आपकी अपनी machines और Mullvad regions दोनों दिखते हैं)।

यह आपकी machines को browse भी करता है। एक selected होने पर, `s` Taildrop, Tailscale के file transfer, के ज़रिए उस पर files भेजता है, जो आपके phone या दूसरे laptop पर file पहुँचाने का सबसे तेज़ तरीका है। `c` machine का IP copy करता है, `n` उसका नाम, और `d` उसका पूरा DNS नाम। हर machine row पर एक send button भी है, अगर आप click करना पसंद करते हैं। terminal से वही चीज़ `omarchy tailscale send <machine> [file...]` है। अधिक जानकारी के लिए [networking](36-networking.md) देखें।

**Dropbox** panel login संभालता है, दिखाता है कि आपने कितना storage इस्तेमाल किया है, और हाल ही में sync हुई files को list करता है।

किसी भी service को हटाने से उसका widget ऊपरी बार से वापस हट जाता है।

## ध्वनि और Bluetooth

दो panels आप जो सुनते हैं और जो आपको सुनता है, उसके बारे में सब कुछ संभालते हैं: `Super + Ctrl + A` पर Audio और `Super + Ctrl + B` पर Bluetooth। दोनों ऊपरी बार में अपने icons से भी खुलते हैं।

### Bluetooth headphones, speakers, mice, और keyboards को connect करना

1. device को pairing mode में डालें। यह आमतौर पर उसके power या Bluetooth button को लंबा दबाना होता है जब तक कि एक light न झपके।
2. `Super + Ctrl + B` से Bluetooth panel खोलें। खुलते ही यह scan करता है। अगर Bluetooth बंद है, तो पहले panel में उसे चालू करें।
3. _AVAILABLE_ के तहत device ढूँढें और _Pair_ दबाएँ।

बस इतना ही। device ऊपर _CONNECTED_ पर चला जाता है, और तब से जब भी यह पास में चालू होता है, अपने आप फिर connect हो जाता है। जब यह दूर होता है तो यह panel में _PAIRED_ के तहत रहता है, जहाँ आप उसे हाथ से _Connect_ कर सकते हैं, _Disconnect_ कर सकते हैं, या फिर से शुरू करने के लिए _Forget_ कर सकते हैं।

अगर headphones connect होने के बाद भी ध्वनि laptop से आती रहे, तो Audio panel में उन्हें output के रूप में चुनें।

### यह चुनना कि ध्वनि कहाँ से बाहर आएगी और कहाँ जाएगी

Audio panel के तीन हिस्से हैं:

- _OUTPUT_ में volume है, और हर वह जगह जहाँ ध्वनि जा सकती है: laptop speakers, headphones, HDMI के ज़रिए एक monitor, एक Bluetooth speaker। किसी एक पर click करके सब कुछ वहाँ भेजें, जिसमें वह भी शामिल है जो पहले से चल रहा है। noise cancelling वाले AirPods यहाँ अपनी battery और तीन listening modes भी दिखाते हैं: _Noiseless_ दुनिया को बाहर रोक देता है, _Adaptive_ उसके अनुसार adjust होता है, और _Transparent_ उसे अंदर आने देता है।
- _INPUT_ microphones के लिए वही करता है।
- _SOURCES_ हर उस app को list करता है जो अभी ध्वनि बना रहा है, उसके अपने volume के साथ, ताकि आप बाकी को छुए बिना एक browser tab या एक game को धीमा कर सकें। यह तभी दिखता है जब कुछ चल रहा हो।

keyboard पर, volume और mute keys वह करते हैं जिसकी आप अपेक्षा करते हैं, और volume up या down के साथ `Alt` बारीक कदमों में चलता है। `Shift + Mute` अगले output पर कूद जाता है, जो speakers और headphones के बीच flip करने का तेज़ तरीका है। microphone mute key mic को mute करती है।

### terminal से

| Command | यह क्या करता है |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth चालू है या नहीं, और क्या connected है |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radio, reboots के बाद भी याद रखा जाता है |
| `omarchy bluetooth scan` | आस-पास के devices खोजें |
| `omarchy bluetooth pair "AirPods Pro"` | नाम या address से एक device को pair, trust, और connect करें |
| `omarchy bluetooth connect`, `disconnect`, `forget` | panel के buttons जैसा ही |
| `omarchy audio output switch` | अगले output पर जाएँ |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, या बारीक कदमों के लिए `+1` और `-1` |
| `omarchy audio input mute` | microphone को mute या unmute करें |

अगर ध्वनि या Bluetooth पूरी तरह काम करना बंद कर दे, तो [troubleshooting](50-troubleshooting.md) देखें।

## संकेतक

मध्य में छोटा-सा समूह ही indicators widget है। ये उन modes के लिए status glyphs हैं जिन्हें आपने चालू किया है: do not disturb, night light, एक queue में रखा [reminder](13-reminders.md), एक सक्रिय screen recording, और stay awake, साथ ही चेतावनियाँ, अधिकांश themes में लाल, जब passwordless sudo या [passwordless login](49-security.md#passwordless-login) चालू हो। ये तब चमकते हैं जब mode सक्रिय होता है और अन्यथा रास्ते से दूर रहते हैं। उनके ठीक बगल में hover करें, जहाँ inactive वाले बैठेंगे, और वे धुंधले होकर fade in होते हैं, ताकि आप उसके hotkey को जाने बिना किसी एक पर click करके उसे चालू कर सकें। किसी सक्रिय वाले पर click करने से वह फिर बंद हो जाता है। एक और सिर्फ़ status के लिए है: एक remote session लाल चमकता है जब कोई gliff के ज़रिए इस machine से connected होता है। modes खुद [toggles](16-toggles-idle-screensaver.md) में बताए गए हैं।

जब [Omarchy Dictation](15-text-extraction-dictation.md) सुन रहा होता है, तो बार में एक microphone दिखता है। recording रोकने और text paste करने के लिए उस पर click करें।

अगर आप चाहते हैं कि वे हमेशा दिखते रहें, तो [config file](#the-config-file) में `omarchy.indicators` entry पर `alwaysShow` को `true` set करें। और अगर आपको उनमें से कुछ की ही परवाह है, तो जिन्हें आप चाहते हैं उन्हें `items` में list करें: `["Dnd", "Reminder", "NightLight"]`। आपके पास एक से ज़्यादा indicators widget हो सकते हैं, ताकि अलग-अलग खंड अलग-अलग subsets दिखा सकें।

## बार को फिर से व्यवस्थित करना

चीज़ों को हटाने के लिए आपको config file खोलने की ज़रूरत नहीं है। आप यह mouse से करते हैं:

- **बार को हटाएँ।** मध्य के आस-पास बार के खाली हिस्से को पकड़ें और उसे किसी दूसरी स्क्रीन edge की ओर drag करें, और बार वहाँ चला जाता है। बायाँ, दायाँ, ऊपर, या नीचे सब काम करते हैं, और हर widget अनुकूल हो जाता है (vertical bars compact icon-only forms पर वापस चले जाते हैं)। click-and-hold वही drag शुरू करता है।
- **उसका background बदलें।** उसी खाली जगह पर double-left-click करके बार background को clear से glassy से opaque तक cycle करें।
- **एक widget हटाएँ।** किसी भी widget को drag करके उसे फिर से क्रमबद्ध करें या उसे दूसरे खंड में फेंक दें। अन्य widgets अलग-अलग खिसककर वहाँ जगह बनाते हैं जहाँ यह उतरेगा।

बार का मध्य एक box है: जो कुछ भी उसमें है वह एक group के रूप में centered रहता है, और उसके दोनों ओर के widgets उसके edges से लटके रहते हैं। जब आप किसी widget को drag करते हैं तो box एक outline के रूप में दिखता है, या जब यह खाली होता है तो बार के आर-पार एक line के रूप में, और आप उसमें या उसके बगल में drop कर सकते हैं। जब कोई drop box में उतरने वाला होता है, तो box widget को अंदर लेने के लिए बढ़ जाता है।

एक widget जिसे आप आस-पास रखना चाहते हैं लेकिन हमेशा नज़र में नहीं, वह tray के drawer में जा सकता है: उसे tray पर drag करें, और drawer उसे लेने के लिए खुल जाता है। यह वहाँ app icons के बाद बैठता है, जब भी drawer दिखता है तब दिखता है, और जब उसका panel ऊपर होता है तो अपने drawer को खुला रखता है। उसे वापस बार पर drag करके वापस रख दें।

अगर आप menu से चुनना पसंद करते हैं, तो _Appearance > Menu Bar_ में position है, और _Background_ चुनता है कि बार कैसे बनाया जाता है: _Opaque_, _Glassy_ (see-through, उसके पीछे जो है वह blurred), या _Clear_।

उन्हीं चीज़ों के commands भी हैं, जो आपको [dotfiles](44-dotfiles.md) setup के लिए चाहिए:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

किसी widget को पूरी तरह जोड़ने या हटाने के लिए, plugin commands का उपयोग करें। `omarchy plugin list` shell को ज्ञात हर widget को उसके id के साथ print करता है, और फिर:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### एक taskbar या एक menu bar

तीन और widgets built in हैं और डिफ़ॉल्ट रूप से बंद हैं, एक ऐसे बार के लिए जो उस कंप्यूटर वाले बार की तरह काम करता है जहाँ से आप आए थे। वे ऊपर या नीचे वाली बार पर दिखते हैं।

| Widget | यह क्या है | इसे चालू करें |
| --- | --- | --- |
| Window list | workspace की windows icon और title के अनुसार। किसी एक पर click करके उस पर focus करें, या जिसमें आप हैं उसे minimize करें; middle-click उसे बंद करता है | `omarchy plugin enable omarchy.window-list` |
| Menu bar | जिस app में आप हैं उसके और उसकी windows के menus, और जब Omarchy menu बार पर न हो तो system के लिए एक | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Omarchy version और खाली memory | `omarchy plugin enable omarchy.screen-title` |

window list और menu bar minimized windows को भी वापस लाते हैं। दोनों के बिना, एक dock जो बंद है वह तब बाहर आता है जब कोई window minimized होती है।

Omarchy menu अपने logo के बगल में एक शब्द रख सकता है, जैसे Start:

```bash
omarchy bar set omarchy.menu label Start
```

menu स्क्रीन के मध्य में खुलता है। इसके बजाय इसे अपने button के सामने खुलवाने के लिए, जैसा एक start menu करता है:

```bash
omarchy bar set omarchy.menu attached true --json
```

## बार को छिपाना

`Super + Shift + Space` बार को बंद और फिर चालू toggle करता है। Panels और hotkeys काम करते रहते हैं, आपको बस pixels वापस मिल जाते हैं। यह menu में _Appearance > Menu Bar > Hide_ के तहत भी है।

## config file

यह सब `~/.config/omarchy/shell.json` में, `bar` key के तहत stored है। यहाँ एक trimmed version है:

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

हर widget पाँच layout arrays में से किसी एक में एक entry है, और उसकी settings उसी entry पर inline बैठती हैं। कोई अलग settings file नहीं है और कोई `config` sub-object नहीं है। clock का `format`, `formatAlt` (right-click जिस पर cycle करता है), और `verticalFormat` सब वहीं `{ "id": "omarchy.clock" }` पर रहते हैं।

`center` बार के मध्य का box है: उसमें सब कुछ स्क्रीन पर एक group के रूप में centered होता है। `centerBegin` और `centerEnd` box के दोनों ओर लटके रहते हैं, जिससे clock बिल्कुल मध्य में रहती है, भले ही weather और update badge आते-जाते रहें। `center` में एक से ज़्यादा widget डालें और वे साथ centered होते हैं; उसे खाली छोड़ दें और `centerBegin` और `centerEnd` बार के मध्य में मिल जाते हैं।

एक नियम जो मन में बैठाने लायक है: **एक बार आपकी अपनी `shell.json` हो गई, तो वही मायने रखती है**। जब तक आप कुछ customize नहीं करते, shell Omarchy की default file पढ़ती है। जिस क्षण आप किसी widget को drag करते हैं, `omarchy bar` चलाते हैं, या file को खुद edit करते हैं, आप उसके मालिक बन जाते हैं। Omarchy अपने defaults को आपकी file में merge नहीं करता, इसलिए भविष्य के Omarchy releases में नए default widgets आपकी बार पर अपने आप नहीं दिखेंगे। `omarchy bar defaults` जब भी आप एक साफ़ शुरुआत चाहते हैं, shipped layout को वापस रख देता है।

वही file शीर्ष स्तर पर, `bar` key के बाहर, आपकी idle timings भी रखती है। [idle](16-toggles-idle-screensaver.md#idle) देखें।
