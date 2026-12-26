# विंडोज़ और वर्कस्पेसेज़

Omarchy एक tiling desktop है: विंडोज़ एक-दूसरे पर चढ़ने के बजाय स्क्रीन को भरने के लिए खुद को व्यवस्थित करती हैं, और आप keyboard से ही उनके बीच, और workspaces (virtual desktops) के बीच, आते-जाते हैं। Omarchy में हर काम keyboard से होता है। _सब कुछ!_

जब सिस्टम पहली बार शुरू होता है, तो आपको top bar और dock के साथ एक खाली workspace मिलता है, और आप dock में किसी app पर क्लिक कर सकते हैं या top bar में Omarchy logo पर क्लिक कर सकते हैं। लेकिन तेज़ तरीका है `Super + Space` दबाकर Omarchy menu खोलना, और यहाँ से आप लगभग हर काम कर सकते हैं।

![ऊपर top bar और नीचे pinned apps के dock के साथ एक खाली workspace](images/navigation-dock.webp)

लेकिन Omarchy menu को ज़्यादातर समय सिस्टम चलाने का मुख्य तरीका बनाना भी इरादा नहीं है। आप इससे भी तेज़ हो सकते हैं! सभी सबसे महत्वपूर्ण apps सीधे अलग-अलग hotkeys से बंधे हैं। आप `Super + Return` से terminal शुरू करते हैं और `Super + Shift + Return` से browser शुरू करते हैं। एक के बाद एक करके देखिए, और आपको Hyprland की tiling का जादू दिखेगा:

![एक browser और एक terminal साथ-साथ tiled](images/navigation-browser-terminal.webp)

फिर आप `Super + J` दबाकर उन्हें साथ-साथ रखने के बजाय एक के ऊपर एक रख सकते हैं:

![Terminal के ऊपर रखा browser](images/navigation-stacked.webp)

उन्हें उनकी साथ-साथ वाली स्थिति में वापस लाने के लिए फिर से `Super + J` दबाइए। फिर browser में रहते हुए विंडोज़ को आपस में बदलने के लिए `Super + Shift + Arrow Right` आज़माइए।

अब Activity Monitor शुरू करने के लिए `Super + Shift + T` आज़माइए। वह एक floating window के रूप में दिखाई देगा, जिसे खींचने के लिए titlebar होगा और उसे minimize, maximize, tile और close करने के buttons होंगे। हर floating window को एक ऐसा titlebar मिलता है, वह जहाँ भी हो। आप उसके tile button से या `Super + T` से उसे tile कर सकते हैं (और उसे फिर से floating बनाने के लिए फिर वही दबाइए, क्योंकि tiled window पर कोई titlebar नहीं होता)। अब file manager खोलने के लिए `Super + Shift + F` दबाइए। आपके पास एक बढ़िया चार-तरफ़ा setup होगा:

![चार tiled windows: browser, terminal, activity monitor, और file manager](images/navigation-fourway-tiling.webp)

### इधर-उधर जाना

ये वे hotkeys हैं जिनका आप दिन भर उपयोग करेंगे। पूरी सूची [हॉटकीज़](10-hotkeys.md) में है, और `Super + K` उसे स्क्रीन पर दिखाता है।

| Hotkey | काम |
| --- | --- |
| `Super + Arrow` | उस दिशा की window पर focus ले जाइए। Cursor उसके केंद्र पर चला जाता है, और स्क्रीन के किनारे पर focus उस ओर के monitor पर आगे बढ़ जाता है |
| `Super + Shift + Arrow` | Window को उस दिशा वाली window से बदलिए |
| `Super + 2` | दूसरे workspace पर जाइए |
| `Super + Shift + 2` | Focus की हुई window को दूसरे workspace पर ले जाइए (`Super + Shift + 1` उसे वापस ले जाता है) |
| `Super + Shift + Alt + 2` | Focus की हुई window को उस पर switch किए बिना दूसरे workspace पर ले जाइए |
| `Super + W` या `Super + Q` | Window बंद कीजिए |
| `Ctrl + Alt + Delete` | सभी windows बंद कीजिए |
| `Super + F` | Full screen |
| `Super + Alt + F` | Top bar बनाए रखते हुए full width |
| `Super + Ctrl + F` | Window के भीतर full screen (YouTube के लिए बढ़िया!) |

अगर आप `Super` दबाए रखते हैं और mouse से किसी window पर क्लिक करते हैं, तो आप यह पुनर्व्यवस्थित कर पाएँगे कि वह कहाँ बैठती है। अगर आप `Super` दबाए रखते हैं और mouse के right button का उपयोग करते हैं, तो आप window का आकार स्वतंत्र रूप से बदल सकते हैं।

### एक से अधिक monitor

एक से अधिक monitor होने पर, हर monitor के अपने workspaces 1 से 10 तक होते हैं, और हर monitor का top bar उसके अपने workspaces और वह workspace दिखाता है जो वह दिखा रहा है।

- `Super + 2` आपको उस monitor के दूसरे workspace पर ले जाता है जिस पर आप हैं।
- `Super + Tab` उस monitor के workspaces में चक्र लगाता है जिस पर आप हैं।
- `Super + Shift + Ctrl + Arrows` जिस window पर आप हैं उसे उस दिशा के monitor पर, उस workspace पर ले जाता है जो वह दिखा रहा है।
- `Super + Shift + Alt + Arrows` जिस workspace पर आप हैं उसे उस दिशा के monitor पर ले जाता है, जहाँ अगर वह खाली हो तो वह वही नंबर ले लेता है।

कोई monitor अनप्लग होने पर अपने workspaces बनाए रखता है: वे किसी दूसरी स्क्रीन के workspaces से जुड़ जाते हैं, उसके पहले से मौजूद workspaces के बाद नंबर पाते हैं, और monitor के वापस आने पर अपने पुराने नंबरों के तहत वापस चले जाते हैं।

### Dwindle बनाम scrolling layout

Omarchy का डिफ़ॉल्ट layout dwindle कहलाता है। यह एक ही workspace पर आपके द्वारा खोली गई सभी windows को हर समय दिखाई देता रखता है, भले ही इसके लिए उन्हें छोटा करना पड़े।

![एक workspace साझा करती तीन windows के साथ dwindle layout](images/navigation-dwindle-layout.webp)

लेकिन आप किसी workspace को scrolling layout में बदलना भी चुन सकते हैं जहाँ windows साथ-साथ कतार में लगी होती हैं, display के दिखाई देने वाले किनारे से परे तक। या आप उसे floating बना सकते हैं, जहाँ windows स्वतंत्र रूप से एक-दूसरे पर चढ़ती हैं और आप उन्हें खुद रखते हैं।

![दो full-height windows और workspace layout के scrolling पर set होने की सूचना के साथ scrolling layout](images/navigation-scrolling-layout.webp)

`Super + L` दबाने से एक workspace floating हो जाता है, उसे फिर से दबाने से वह scrolling हो जाता है, और तीसरी बार दबाने से वह dwindle पर वापस आ जाता है। `Super + Alt + L` इन्हीं में दूसरी ओर से जाता है।

Top bar जिस workspace पर आप हैं उसे उसके layout से चिह्नित करता है: dwindle के लिए एक वर्ग, floating के लिए एक त्रिभुज, और scrolling के लिए एक वृत्त। उस चिह्न पर क्लिक करने से भी layout चक्र में बदलता है, और जिन laptops में display key होती है उन पर वह भी यही करती है।

यह चुनाव प्रति workspace होता है, और यह बना रहता है। इसलिए आप browsing के लिए workspace 1 को dwindle पर और code के लिए workspace 2 को scrolling पर रख सकते हैं, और restart के बाद वे उसी तरह वापस आएँगे।

कोई window जो वैसे भी float करती है (जिसे आपने `Super + T` से बाहर निकाला हो, या कोई ऐसा app जो हमेशा floating खुलता हो) workspace के tiling पर वापस जाने पर floating ही रहती है।

### डिफ़ॉल्ट layout

नए workspaces, और वे सभी जिन्हें आपने `Super + L` से अपना कोई layout नहीं दिया है, डिफ़ॉल्ट layout का उपयोग करते हैं। उसे _Appearance > Workspace Layout_ के तहत चुनिए: Tiling, Floating, या Scrolling। `omarchy hyprland workspace layout default scrolling` उसे terminal से set करता है।

डिफ़ॉल्ट बदलने से बिना windows वाला हर workspace उस पर reset हो जाता है, जबकि जिस पर windows हैं वह अपना मौजूदा layout बनाए रखता है। Dock पर minimized कोई window अब भी उस workspace पर एक window गिनी जाती है जिसे उसने छोड़ा था।

### Floating workspaces

एक floating workspace पारंपरिक desktop की तरह काम करता है: windows एक-दूसरे पर चढ़ती हैं, और आप उन्हें खुद हिलाते और उनका आकार बदलते हैं। हर window को आपके theme के रंगों में एक titlebar मिलता है, जिसमें minimize, maximize, tile और close करने के buttons होते हैं।

![Overlapping windows के साथ एक floating workspace, हर एक पर titlebar और minimize, maximize, tile, और close buttons](images/navigation-floating-workspace.webp)

- किसी window को आगे लाने के लिए उस पर क्लिक कीजिए।
- किसी भी किनारे या कोने से उसका आकार बदलिए।
- Top bar को दिखाई देता रखते हुए window को maximize करने के लिए titlebar पर double-click कीजिए, और उसका पुराना आकार वापस पाने के लिए फिर से double-click कीजिए।
- `Super + M` focus की हुई window को भी minimize करता है। Minimized window dock में प्रतीक्षा करती है; उसे वापस लाने के लिए उसके app पर क्लिक कीजिए।

Chrome और अन्य Chromium-आधारित browsers को वही titlebar मिलता है, क्योंकि Omarchy उन्हें system title bar उपयोग करने के लिए set करता है। कोई browser जिसे आपने वापस उसके अपने frame पर switch किया हो, वह titlebar छोड़ देता है और इसके बजाय अपने header का उपयोग करता है; `Super + Alt + F` उसे maximize करता है, और `Super + M` उसे minimize करता है।

### Dock

हर workspace का एक dock होता है, जिसमें आपके pinned apps, चल रही हर चीज़, और एक apps button होता है जो हर app की एक grid खोलता है। `Super + Alt + Space` और Omarchy menu में _Apps_ भी वह grid खोलते हैं। Workspace खाली रहते हुए dock बाहर रहता है, और workspace पर window आते ही यह तब तक छिपा रहता है जब तक pointer उसके किनारे तक न पहुँचे। एक fullscreen window इसे पूरी तरह छिपा देती है।

![दो tiled windows, file manager और Neovim, के ऊपर दिखाया गया dock](images/navigation-dock-windows.webp)

![एक search field और हर installed app के लिए एक icon के साथ apps grid](images/navigation-apps-grid.webp)

| यह कीजिए | इससे |
| --- | --- |
| किसी app पर क्लिक कीजिए | उसे खोलिए, या उसकी window आगे लाइए। उसकी windows में चक्र लगाने के लिए फिर से क्लिक कीजिए |
| किसी app पर middle-click कीजिए | एक नई window खोलिए |
| किसी app पर right-click कीजिए | उसे dock में रखिए, वहाँ से निकालिए, या उसे quit कीजिए |
| किसी icon को dock के साथ खींचिए | उसे हिलाइए। किसी running app को दूसरों के बीच खींचने से वह वहाँ बना रहता है |
| Apps button को स्क्रीन के किसी दूसरे किनारे की ओर खींचिए | Dock को वहाँ ले जाइए |
| Apps button पर right-click कीजिए | _Position_, _Layout_, _Visibility_, और _Background_ set कीजिए |
| Grid पर किसी app पर right-click कीजिए, या `Delete` दबाइए | उसे uninstall कीजिए |

कुछ apps क्लिक का जवाब अलग तरह से देते हैं। Files केवल उस workspace से एक window वापस लाता है जिस पर आप हैं और अन्यथा एक नई window खोलता है। Terminal और Agent हमेशा एक और window शुरू करते हैं, हालाँकि minimized window पहले वापस आती है। जिन apps को आप dock में रखते हैं वे चल न रहे हों तो फीके दिखते हैं।

Apps button का menu, Omarchy menu में _Appearance_, और terminal में commands — ये सभी एक ही settings बदलते हैं:

| Setting | यह क्या करती है | Omarchy menu में | Terminal से |
| --- | --- | --- | --- |
| _Position_ | वह किनारा चुनती है जिस पर स्क्रीन पर dock बैठता है | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | [डिफ़ॉल्ट layout](#the-default-layout) set करती है | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dock को हमेशा चालू रखती है, पहले app से उसे छिपवाती है, या उसे हमेशा छिपा रखती है | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Icons को हमेशा _Glassy_ या _Clear_ रखती है | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

जब तक आप कोई background set नहीं करते, icons खाली workspace पर बिना किसी आधार के खड़े रहते हैं, और workspace पर window आते ही एक glassy shelf पर रहते हैं जो उनके पीछे जो कुछ है उसे धुंधला कर देती है।

Dock बंद करने के लिए, _Appearance > Dock > Visibility > Disable_ या `omarchy dock visibility off` का उपयोग कीजिए।

### Desktop icons

Desktop जैसा आता है वैसा खाली होता है। _Appearance > Desktop Icons_ उसके बाएँ या दाएँ ओर icons रखता है, आपके computer, home folder, documents, disk, network, browser, terminal, settings और trash के लिए। किसी एक को खोलने के लिए उस पर double-click कीजिए।

उनमें से केवल कुछ रखने के लिए, क्रम में उन नामों को बताइए जो आप चाहते हैं:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Windows को group करना

Group कई windows होती हैं जो tabs की तरह एक tile साझा करती हैं। आप `Super + G` का उपयोग करके windows को group करते हैं। एक बार जब आप किसी group में हों, तो उसके सक्रिय रहते हुए आपके द्वारा शुरू की गई हर window उस group की होगी। आप `Super + Ctrl + Arrow Left/Right` का उपयोग करके इन grouped windows के बीच जा सकते हैं या क्रम में सीधे grouped windows पर जाने के लिए `Super + Alt + 1/2/3/4` का उपयोग कर सकते हैं।

आप `Super + Alt + G` से किसी window को grouping से बाहर ले जा सकते हैं या `Super + G` फिर से दबाकर पूरे group को खत्म कर सकते हैं। अंत में, आप `Super + Alt + Arrows` से group के बाहर की windows को उसके अंदर ले जा सकते हैं।

### Windows को बाहर निकालना

आप `Super + O` से किसी window को उसके workspace आवंटन से बाहर निकाल सकते हैं। वह उसे एक floating window के रूप में pin कर देगा जो आप जिस भी workspace पर जाएँ वहाँ आपके साथ चलती है। Video players और ऐसी ही चीज़ों के लिए बढ़िया।

![दो tiled windows के ऊपर बाहर निकाला गया और float करता activity monitor](images/navigation-popped-window.webp)

### Scratchpad workspace

एक विशेष full-size scratchpad workspace है जो आप जिस workspace पर हैं उसके ऊपर चढ़ जाता है। आप `Super + S` का उपयोग करके उस पर मौजूद चीज़ों तक पहुँचते हैं, और `Super + Alt + S` का उपयोग करके वहाँ windows रखते हैं।

यह controls या किसी terminal के लिए अच्छी तरह काम करता है जिसके साथ आप मौजूदा workspace छोड़े बिना जल्दी से interact करना चाहते हैं।

### Quake console

अंत में, एक half-height Quake console है जो आप जिस workspace पर हैं उसके ऊपर नीचे गिरता है। उसे `Super + the key above Tab` (US layouts पर grave) से toggle कीजिए, और `Super + Shift + the key above Tab` का उपयोग करके वहाँ एक window रखिए।

पहली बार खुलने पर, यह एक terminal शुरू करता है। अगर आप वहाँ इसके बजाय अपना डिफ़ॉल्ट [agent](32-ai.md) चाहते हैं, तो उसे _Setup > Keyboard > Qconsole_ के तहत चुनिए। इस setting के मौजूद होने से पहले install की गई machines agent पर ही रहती हैं जब तक आप उसे बदल नहीं देते।

जब console में एक ही window होती है, तो यह स्क्रीन पर फैलने के बजाय एक केंद्रित panel के रूप में नीचे आता है। उस पर दूसरा app रखिए और यह full width पर वापस चला जाता है, ताकि दोनों को साथ-साथ बैठने की जगह मिले।

किसी window को scratchpad या console दोनों में से किसी से भी हटाने के लिए, उसे `Super + Shift + 1` जैसी किसी चीज़ से सीधे किसी दूसरे workspace पर भेज दीजिए।

### इसकी आदत पड़ने में थोड़ा समय लगता है!

अपने desktop पर इस तरह navigate करने की आदत पड़ने में थोड़ा समय लगता है, लेकिन एक बार पड़ जाए, तो पारंपरिक mouse-चालित desktop अनुभव पर वापस जाना मुश्किल होगा!
