# नेविगेशन

Omarchy में सब कुछ कीबोर्ड से होता है — _सब कुछ!_ जब सिस्टम पहली बार शुरू होता है, तो आप सचमुच सिर्फ़ माउस से कुछ भी नहीं कर सकते। लेकिन आप Omarchy Menu खोलने के लिए `Super + Space` दबा सकते हैं और यहाँ से आप लगभग सब कुछ कर सकते हैं।

लेकिन Omarchy menu को ज़्यादातर समय सिस्टम चलाने का मुख्य तरीका बनने के लिए बनाया ही नहीं गया है। हम इससे भी तेज़ हो सकते हैं! सभी सबसे महत्वपूर्ण applications सीधे अलग-अलग hotkeys से बंधे हैं। आप `Super + Return` से terminal शुरू करते हैं और `Super + Shift + Return` से browser। एक के बाद एक करके देखें, और आपको Hyprland की tiling का जादू काम करता हुआ दिखेगा:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

फिर आप उन्हें अगल-बगल की बजाय एक के ऊपर एक रखने के लिए `Super + J` दबा सकते हैं:

 ![navigation-stacked](images/navigation-stacked.webp)

उन्हें उनकी अगल-बगल वाली स्थिति में वापस लाने के लिए फिर से `Super + J` दबाएँ। फिर browser में रहते हुए windows को आपस में बदलने के लिए `Super + Shift + Arrow Right` आज़माएँ।

अब Activity monitor शुरू करने के लिए `Super + Shift + T` आज़माएँ। वह एक floating window के रूप में आएगा, जिसमें उसे खींचने के लिए एक titlebar और उसे minimize, maximize, tile और बंद करने के बटन होंगे। हर floating window को एक titlebar मिलता है, वह जहाँ भी हो। आप उसके tile बटन या `Super + T` का उपयोग करके उसे tile कर सकते हैं (और उसे फिर से floating बनाने के लिए फिर से वही दबाएँ, क्योंकि tiled window में कोई titlebar नहीं होता)। अब file manager खोलने के लिए `Super + Shift + F` दबाएँ। आपके सामने एक बढ़िया चार-तरफ़ा setup होगा:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

आप `Super + Arrow` से उस window पर जाते हैं जिसे आप active करना चाहते हैं। इससे focus बदल जाएगा और cursor नए application के बीच में चला जाएगा। किसी screen के किनारे पर, यह उस तरफ़ के monitor पर आगे बढ़ जाता है।

यदि आप `Super + Shift + 2` दबाते हैं, तो आप वर्तमान में focused application को दूसरे workspace पर ले जाएँगे। `Super + Shift + 1` उसे वापस ले आता है। (और `Super + Shift + Alt + 2` वर्तमान में focused application को दूसरे workspace पर ले जाएगा, बिना उस पर switch किए)।

एक से अधिक monitor होने पर, हर monitor के अपने workspace 1 से 10 होते हैं। `Super + 2` आपको जिस monitor पर आप हैं उसके दूसरे workspace पर ले जाता है, और हर monitor का top bar उसके अपने workspaces और वह workspace दिखाता है जो वह दिखा रहा है। `Super + Tab` आप जिस monitor पर हैं उस पर workspaces के बीच क्रम से घूमता है। `Super + Shift + Ctrl + Arrows` आप जिस window पर हैं उसे उस दिशा के monitor पर, वह जिस workspace को दिखा रहा है उस पर, ले जाता है, और `Super + Shift + Alt + Arrows` आप जिस workspace पर हैं उसे उस दिशा के monitor पर ले जाता है, जहाँ यदि वह खाली हो तो वह वही नंबर ले लेता है। जब आप किसी monitor को unplug करते हैं तो वह अपने workspaces को रखता है: वे किसी दूसरी screen के workspaces से जुड़ जाते हैं, उन workspaces के बाद नंबर लेकर जो उसके पास पहले से हैं, और monitor के वापस आने पर अपने पुराने नंबरों के तहत वापस चले जाते हैं।

यदि आप `Super` दबाकर रखते हैं और माउस से किसी window पर click करते हैं, तो आप उसे जहाँ रखा है उसे फिर से व्यवस्थित कर पाएँगे। यदि आप `Super` दबाकर रखते हैं और माउस के right button का उपयोग करते हैं, तो आप window का आकार स्वतंत्र रूप से बदल सकते हैं।

आप `Super + W` या `Super + Q` से किसी window को बंद करते हैं (और `Ctrl + Alt + Delete` से सभी windows बंद करते हैं)।

आप `Super + F` से full screen भी जा सकते हैं या `Super + Alt + F` से सिर्फ़ full-width (top bar बनाए रखते हुए) या `Super + Ctrl + F` से किसी window के भीतर full-screen भी जा सकते हैं (YouTube के लिए बढ़िया!)।

### Dwindle बनाम scrolling layout

Omarchy के default layout को dwindle कहा जाता है। यह आपके द्वारा एक ही workspace पर खोली गई सभी windows को हर समय दिखाई देता रखता है, भले ही इसके लिए उन्हें छोटा करना पड़े।

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

लेकिन आप किसी workspace को scrolling layout में बदलना भी चुन सकते हैं जहाँ windows अगल-बगल कतार में लगी होती हैं, display के दिखाई देने वाले किनारे से परे तक। या आप उसे floating बना सकते हैं, जहाँ windows स्वतंत्र रूप से एक-दूसरे पर चढ़ती हैं और आप उन्हें खुद रखते हैं।

`Super + L` दबाने से एक workspace floating बन जाता है, इसे फिर से दबाने से वह scrolling बन जाता है, और तीसरी बार दबाने से वह dwindle पर वापस आ जाता है। `Super + Alt + L` उन्हें दूसरी तरफ़ से क्रम से घुमाता है। कोई window जो वैसे भी float करती है — जिसे आपने `Super + T` से बाहर निकाला है, या कोई app जो हमेशा floating खुलता है — workspace के tiling पर वापस जाने पर भी floating ही रहती है। top bar आप जिस workspace पर हैं उसे उसके layout से चिह्नित करता है: dwindle के लिए एक वर्ग, floating के लिए एक त्रिकोण, और scrolling के लिए एक वृत्त। उस चिह्न पर click करने से भी layout क्रम से बदलता है, और जिन laptops में display key होती है उनमें वह key भी यही करती है।

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

यह चुनाव प्रति workspace होता है, और यह बना रहता है। इसलिए आप browsing के लिए workspace 1 को dwindle पर और code के लिए workspace 2 को scrolling पर रख सकते हैं, और restart के बाद वे उसी तरह वापस आएँगे।

यदि आप scrolling layout को default के रूप में उपयोग करना चाहते हैं, तो आप उसे `~/.config/hypr/looknfeel.lua` में set कर सकते हैं:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Floating workspaces

Floating workspace एक पारंपरिक desktop की तरह काम करता है: windows एक-दूसरे पर चढ़ती हैं, और आप उन्हें खुद move करते हैं और उनका आकार तय करते हैं। हर window को आपके theme के रंगों में एक titlebar मिलता है, जिसमें minimize, maximize, tile और बंद करने के बटन होते हैं। `Super + M` focused window को भी minimize करता है। minimized window dock में इंतज़ार करती है; उसे वापस लाने के लिए उसके app पर click करें। किसी window को आगे लाने के लिए उस पर click करें। किसी भी किनारे या कोने से उसका आकार बदलें। top bar को दिखाई देता रखते हुए window को maximize करने के लिए titlebar पर double-click करें, और उसका पुराना आकार वापस पाने के लिए फिर से double-click करें। Chrome और अन्य Chromium-आधारित browsers, Disks और Document Viewer titlebar को छोड़ देते हैं और इसके बजाय अपने खुद के header का उपयोग करते हैं; `Super + Alt + F` उन्हें maximize करता है, और `Super + M` उन्हें minimize करता है।

हर workspace में एक dock होता है, जिसमें आपके pinned apps, चल रही हर चीज़, और apps button के पीछे हर app की एक grid होती है, जिसे `Super + Alt + Space` और Omarchy menu में _Apps_ भी खोलते हैं। grid पर किसी app पर right-click करें, या उसे uninstall करने के लिए `Delete` दबाएँ। किसी app को खोलने के लिए, या उसकी window को आगे लाने के लिए उस पर click करें; उसकी windows के बीच क्रम से घूमने के लिए फिर से click करें। Files केवल आप जिस workspace पर हैं उससे कोई window वापस लाता है और अन्यथा एक नई window खोलता है, और Terminal और Agent हमेशा एक और शुरू करते हैं, हालाँकि minimized window पहले वापस आती है। Middle-click एक नई window खोलता है। किसी icon को dock के साथ खींचकर उसे move करें; किसी चल रहे app को अन्य apps के बीच में खींचकर लाने से वह वहाँ बना रहता है। किसी app को dock में रखने, उसे बाहर निकालने, या उसे quit करने के लिए right-click करें। जब तक workspace खाली होता है dock बाहर रहता है, और workspace में window आते ही यह तब तक छिप जाता है जब तक pointer उसके किनारे तक न पहुँचे। fullscreen window उसे पूरी तरह छिपा देती है। dock को वहाँ ले जाने के लिए apps button को screen के किसी दूसरे किनारे की ओर खींचें। किसी किनारे को चुनने के लिए _Position_, default layout को उसी तरह set करने के लिए _Layout_ जैसा _Appearance > Workspace Layout_ करता है, और dock को हमेशा चालू रखने, पहले app से उसे छिपवाने, या उसे हमेशा छिपा रखने के लिए _Visibility_ के लिए उस पर right-click करें। `omarchy dock visibility always` terminal से उसे set करता है। icons एक काँच जैसी shelf पर खड़े होते हैं जो उनके पीछे जो कुछ भी है उसे धुंधला कर देती है; उसी menu में _Background > Clear_ इसके बजाय उन्हें बिना shelf के छोड़ देता है, जैसा _Appearance > Dock > Dock Background > Clear Dock_ और `omarchy dock background none` करते हैं। position _Appearance > Dock > Dock Position_ के तहत भी है, और `omarchy dock position left` terminal से उसे set करता है। आप dock में जो apps रखते हैं वे तब फीके रहते हैं जब वे चल नहीं रहे होते। dock को बंद करने के लिए, _Appearance > Dock > Dock Visibility > Disable Dock_ या `omarchy dock visibility off` का उपयोग करें।

नए workspaces, और कोई भी workspace जिसे आपने `Super + L` से उसका अपना layout नहीं दिया है, default layout का उपयोग करते हैं। default बदलने से बिना windows वाला हर workspace उस पर reset हो जाता है, जबकि जिस workspace पर windows हैं वह अपना मौजूदा layout बनाए रखता है। dock में minimized window अभी भी उस workspace पर एक window के रूप में गिनी जाती है जिसे उसने छोड़ा था। इसे _Appearance > Workspace Layout_ के तहत चुनें: Tiling, Floating, या Scrolling। `omarchy hyprland workspace layout default scrolling` terminal से उसे set करता है।

### Windows को group करना

`Super + G` का उपयोग करके windows को group किया जा सकता है। एक बार जब आप किसी group में होते हैं, तो उसके active रहते हुए आप जो भी window शुरू करेंगे वह group की होगी। आप `Super + Ctrl + Arrow Left/Right` का उपयोग करके इन grouped windows के बीच जा सकते हैं या क्रम में सीधे grouped windows पर जाने के लिए `Super + Alt + 1/2/3/4` का उपयोग कर सकते हैं।

आप `Super + Alt + G` से किसी window को grouping से बाहर ले जा सकते हैं या फिर से `Super + G` दबाकर पूरे group को तोड़ सकते हैं। अंत में, आप `Super + Alt + Arrows` से group के बाहर की windows को उसमें ले जा सकते हैं।

### Windows को pop करना

आप `Super + O` से किसी window को उसके workspace आवंटन से बाहर निकाल सकते हैं। इससे वह एक floating window के रूप में pin हो जाएगी जो आप जिस भी workspace पर जाएँगे वहाँ आपका पीछा करेगी। video players और ऐसी ही चीज़ों के लिए बढ़िया।

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad workspace

एक विशेष full-size scratchpad workspace है जो आप वर्तमान में जिस भी workspace पर हैं उसके ऊपर आ जाता है। आप `Super + S` का उपयोग करके उस पर जो है उस तक पहुँचते हैं, और `Super + Alt + S` का उपयोग करके वहाँ windows रखते हैं।

यह उन controls या terminal के लिए अच्छी तरह काम करता है जिनके साथ आप वर्तमान workspace छोड़े बिना जल्दी से interact करना चाहते हैं।

### Quake console

अंत में, एक आधी-ऊँचाई वाला Quake console है जो आप वर्तमान में जिस भी workspace पर हैं उसके ऊपर नीचे आ जाता है। इसे `Super + the key above Tab` (US layouts पर grave) से toggle करें, और `Super + Shift + the key above Tab` का उपयोग करके वहाँ कोई window रखें।

पहली बार जब यह खुलता है, तो यह आपके default agent को शुरू करता है, या यदि आपने अभी तक एक नहीं चुना है तो आपको एक चुनने के लिए कहता है। जब console में एक ही window होती है, तो यह screen को फैलाने के बजाय एक केंद्रित panel के रूप में नीचे आता है। उस पर दूसरा app रखें और यह पूरी चौड़ाई पर वापस चला जाता है, ताकि दोनों को अगल-बगल बैठने की जगह मिले।

किसी window को scratchpad या console दोनों में से किसी से भी हटाने के लिए, उसे `Super + Shift + 1` जैसी किसी चीज़ से सीधे दूसरे workspace पर भेजें।

### इसकी आदत डालने में थोड़ा समय लगता है!

अपने desktop को इस तरह navigate करने की आदत डालने में थोड़ा समय लगता है, लेकिन एक बार जब आप ऐसा कर लेते हैं, तो पारंपरिक mouse-संचालित desktop अनुभव पर वापस जाना कठिन होगा!
