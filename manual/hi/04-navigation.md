# नेविगेशन

Omarchy में सब कुछ कीबोर्ड से होता है — _सब कुछ!_ जब सिस्टम पहली बार शुरू होता है, तो आप सचमुच अकेले माउस से कुछ भी नहीं कर सकते। लेकिन आप Omarchy Menu दिखाने के लिए `Super + Space` दबा सकते हैं और यहाँ से आप लगभग सब कुछ कर सकते हैं।

लेकिन Omarchy menu ज़्यादातर समय सिस्टम को चलाने का मुख्य तरीका बनने के लिए है ही नहीं। हम इससे भी तेज़ हो सकते हैं! सभी सबसे महत्वपूर्ण applications सीधे अलग-अलग hotkeys से बंधी हैं। आप `Super + Return` से terminal शुरू करते हैं और `Super + Shift + Return` से browser शुरू करते हैं। एक के बाद एक करके देखिए, और आपको Hyprland की tiling का जादू काम करता हुआ दिखेगा:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

फिर आप उन्हें साथ-साथ रखने के बजाय एक के ऊपर एक रखने के लिए `Super + J` दबा सकते हैं:

 ![navigation-stacked](images/navigation-stacked.webp)

उन्हें उनकी साथ-साथ वाली स्थितियों में वापस लाने के लिए फिर से `Super + J` दबाइए। फिर browser में रहते हुए windows को आपस में बदलने के लिए `Super + Shift + Arrow Right` आज़माइए।

अब Activity monitor शुरू करने के लिए `Super + Shift + T` आज़माइए। वह एक floating window के रूप में दिखाई देगा, जिसमें उसे खींचने के लिए एक titlebar और उसे minimize, maximize, tile और close करने के लिए buttons होंगे। हर floating window को एक titlebar मिलता है, चाहे वह कहीं भी हो। आप उसके tile button या `Super + T` का उपयोग करके उसे tile कर सकते हैं (और उसे फिर से floating बनाने के लिए फिर से वही दबाइए, क्योंकि tiled window में कोई titlebar नहीं होता)। अब file manager खोलने के लिए `Super + Shift + F` दबाइए। आपके पास एक बढ़िया four-way setup होगा:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

आप `Super + Arrow` से उस window पर नेविगेट करते हैं जिसे आप active बनाना चाहते हैं। इससे focus बदल जाएगा और cursor नए application के केंद्र में चला जाएगा। screen के किनारे पर, यह उसी तरफ वाले monitor पर आगे बढ़ जाता है।

यदि आप `Super + Shift + 2` दबाते हैं, तो आप वर्तमान focused application को दूसरे workspace पर ले जाएँगे। `Super + Shift + 1` उसे वापस ले आता है। (और `Super + Shift + Alt + 2` वर्तमान focused application को दूसरे workspace पर ले जाएगा, बिना उस पर switch किए)।

एक से अधिक monitor होने पर, हर monitor के अपने workspaces 1 से 10 तक होते हैं। `Super + 2` आप जिस monitor पर हैं उसके दूसरे workspace पर जाता है, और हर monitor की top bar उसके अपने workspaces और वह workspace दिखाती है जो वह दिखा रहा है। `Super + Tab` आप जिस monitor पर हैं उसके workspaces में चक्र लगाता है। `Super + Shift + Ctrl + Arrows` आप जिस window पर हैं उसे उस दिशा वाले monitor पर, उसके द्वारा दिखाए जा रहे workspace पर ले जाता है, और `Super + Shift + Alt + Arrows` आप जिस workspace पर हैं उसे उस दिशा वाले monitor पर ले जाता है, जहाँ वह खाली होने पर वही number लेता है। कोई monitor जब आप उसे unplug करते हैं तो अपने workspaces रखता है: वे दूसरी screen के workspaces से जुड़ जाते हैं, उन workspaces के बाद number पाते हैं जो उसके पास पहले से हैं, और monitor के वापस आने पर अपने पुराने numbers के तहत वापस चले जाते हैं।

यदि आप `Super` दबाकर रखते हैं और माउस से किसी window पर click करते हैं, तो आप वह जहाँ स्थित है उसे फिर से व्यवस्थित कर पाएँगे। यदि आप `Super` दबाकर रखते हैं और माउस के right button का उपयोग करते हैं, तो आप window का आकार स्वतंत्र रूप से बदल सकते हैं।

आप `Super + W` या `Super + Q` से कोई window बंद करते हैं (और `Ctrl + Alt + Delete` से सभी windows बंद करते हैं)।

आप `Super + F` से full screen भी जा सकते हैं या `Super + Alt + F` से केवल full-width (top bar बनाए रखते हुए) भी जा सकते हैं या `Super + Ctrl + F` से किसी window के भीतर full-screen भी जा सकते हैं (YouTube के लिए बढ़िया!)।

### Dwindle बनाम scrolling लेआउट

Omarchy के default layout को dwindle कहा जाता है। यह एक ही workspace पर आपके द्वारा खोली गई सभी windows को हर समय दिखाई देता रखता है, भले ही उसे उन्हें छोटा करना पड़े।

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

लेकिन आप किसी workspace को scrolling layout में बदलना भी चुन सकते हैं जहाँ windows साथ-साथ कतार में लगी होती हैं, display के दिखाई देने वाले किनारे से परे। या आप इसे floating बना सकते हैं, जहाँ windows स्वतंत्र रूप से overlap होती हैं और आप उन्हें खुद रखते हैं।

`Super + L` दबाने से एक workspace floating हो जाता है, इसे फिर से दबाने से वह scrolling हो जाता है, और तीसरी बार दबाने से वह dwindle पर वापस आ जाता है। `Super + Alt + L` इन्हीं से दूसरी तरफ जाता है। कोई window जो वैसे भी float करती है — जिसे आपने `Super + T` से बाहर निकाला है, या कोई app जो हमेशा floating खुलता है — workspace के tiling पर वापस जाने पर floating ही रहती है। top bar आप जिस workspace पर हैं उसे उसके layout से चिह्नित करती है: dwindle के लिए एक वर्ग, floating के लिए एक त्रिकोण, और scrolling के लिए एक वृत्त। उस चिह्न पर click करने से भी layout का चक्र चलता है, और जिन laptops में वह होती है उन पर display key भी यही करती है।

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

यह चुनाव प्रति workspace होता है, और यह बना रहता है। इसलिए आप workspace 1 को browsing के लिए dwindle पर और workspace 2 को code के लिए scrolling पर रख सकते हैं, और restart के बाद वे उसी तरह वापस आएँगे।

यदि आप scrolling layout को default के रूप में उपयोग करना चाहते हैं, तो आप इसे `~/.config/hypr/looknfeel.lua` में set कर सकते हैं:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Floating workspaces

एक floating workspace पारंपरिक desktop की तरह काम करता है: windows overlap होती हैं, और आप उन्हें खुद move और size करते हैं। हर window को आपकी theme के रंगों में एक titlebar मिलता है, जिसमें minimize, maximize, tile और close करने के लिए buttons होते हैं। `Super + M` focused window को भी minimize करता है। एक minimized window dock में इंतज़ार करती है; उसे वापस लाने के लिए उसके app पर click कीजिए। किसी window को आगे लाने के लिए उस पर click कीजिए। उसे किसी भी किनारे या कोने से resize कीजिए। top bar को दिखाई देता रखते हुए window को maximize करने के लिए titlebar पर double-click कीजिए, और उसका पुराना आकार वापस पाने के लिए फिर से double-click कीजिए। Chrome और अन्य Chromium-आधारित browsers, Disks और Document Viewer titlebar को छोड़ देते हैं और इसके बजाय अपने खुद के header का उपयोग करते हैं; `Super + Alt + F` उन्हें maximize करता है, और `Super + M` उन्हें minimize करता है।

हर workspace में एक dock होता है, जिसमें आपके pinned apps, चल रही हर चीज़, और apps button के पीछे हर app का एक grid होता है, जिसे `Super + Alt + Space` और Omarchy menu में _Apps_ भी खोलते हैं। किसी app को uninstall करने के लिए grid पर उस पर right-click कीजिए, या `Delete` दबाइए। किसी app को खोलने के लिए, या उसकी window को आगे लाने के लिए उस पर click कीजिए; उसकी windows में चक्र लगाने के लिए फिर से click कीजिए। Files केवल आप जिस workspace पर हैं वहाँ से कोई window वापस लाता है और अन्यथा एक नई window खोलता है, और Terminal और Agent हमेशा दूसरी शुरू करते हैं, हालाँकि minimized window पहले वापस आती है। Middle-click एक नई window खोलता है। किसी icon को dock के साथ खींचकर उसे move कीजिए; किसी running app को दूसरों के बीच में खींचने से वह वहाँ बनी रहती है। किसी app को dock में रखने, उसे बाहर निकालने, या उसे quit करने के लिए right-click कीजिए। dock तब बाहर बनी रहती है जब कोई workspace खाली होता है, और एक बार workspace में कोई window आ जाने पर यह तब तक छिपी रहती है जब तक pointer उसके किनारे तक नहीं पहुँचता। एक fullscreen window इसे पूरी तरह छिपा देती है। dock को वहाँ ले जाने के लिए apps button को screen के किसी दूसरे किनारे की ओर खींचिए। किसी किनारे को चुनने के लिए _Position_, default layout को उसी तरह set करने के लिए _Layout_ जैसा _Appearance > Workspace Layout_ करता है, और dock को हमेशा चालू रखने, पहले app से इसे छिपवाने, या इसे हमेशा छिपा रखने के लिए _Visibility_ के लिए इस पर right-click कीजिए। `omarchy dock visibility always` इसे terminal से set करता है। icons उनके पीछे जो कुछ भी है उस पर बिना किसी सहारे के खड़े होते हैं; उसी menu में _Backdrop_ उनके नीचे एक धुंधली shelf रख देता है, जैसा _Appearance > Dock > Dock Backdrop_ और `omarchy dock backdrop on` करते हैं। position _Appearance > Dock > Dock Position_ के तहत भी है, और `omarchy dock position left` इसे terminal से set करता है। आप dock में जिन apps को रखते हैं वे तब फीके रहते हैं जब वे चल नहीं रहे होते। dock को बंद करने के लिए, _Appearance > Dock > Dock Visibility > Disable Dock_ या `omarchy dock visibility off` का उपयोग कीजिए।

नए workspaces, और कोई भी workspace जिसे आपने `Super + L` से उसका अपना layout नहीं दिया है, default layout का उपयोग करते हैं। default बदलने से बिना windows वाला हर workspace उस पर reset हो जाता है, जबकि जिस पर windows हैं वह अपना मौजूदा layout बनाए रखता है। dock में minimize की गई window अभी भी उस workspace पर एक window के रूप में गिनी जाती है जिसे उसने छोड़ा था। इसे _Appearance > Workspace Layout_ के तहत चुनिए: Tiling, Floating, या Scrolling। `omarchy hyprland workspace layout default scrolling` इसे terminal से set करता है।

### Windows को समूहबद्ध करना

`Super + G` का उपयोग करके windows को समूहबद्ध किया जा सकता है। एक बार जब आप किसी group में होते हैं, तो जब वह active है तब आपके द्वारा शुरू की गई हर window group की होगी। आप इन समूहबद्ध windows के बीच `Super + Ctrl + Arrow Left/Right` का उपयोग करके जा सकते हैं या क्रम में समूहबद्ध windows पर सीधे जाने के लिए `Super + Alt + 1/2/3/4` का उपयोग कर सकते हैं।

आप `Super + Alt + G` से किसी window को grouping से बाहर निकाल सकते हैं या फिर से `Super + G` दबाकर पूरे group को खत्म कर सकते हैं। अंत में, आप `Super + Alt + Arrows` से group के बाहर की windows को इसमें ले जा सकते हैं।

### Windows को pop करना

आप `Super + O` से किसी window को उसके workspace आवंटन से बाहर pop कर सकते हैं। इससे वह एक floating window के रूप में pin हो जाएगी जो आप जिस भी workspace पर जाते हैं वहाँ आपके साथ चलती है। video players और इसी तरह की चीज़ों के लिए बढ़िया।

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad workspace

एक विशेष full-size scratchpad workspace है जो आप वर्तमान में जिस भी workspace पर हैं उसके ऊपर आ जाता है। आप `Super + S` का उपयोग करके उस पर मौजूद चीज़ों तक पहुँचते हैं, और आप `Super + Alt + S` का उपयोग करके वहाँ windows रखते हैं।

यह controls या किसी terminal के लिए अच्छी तरह काम करता है जिसके साथ आप वर्तमान workspace छोड़े बिना जल्दी से interact करना चाहते हैं।

### Quake console

अंत में, एक half-height Quake console है जो आप वर्तमान में जिस भी workspace पर हैं उसके ऊपर नीचे आ जाता है। इसे `Super + the key above Tab` (US layouts पर grave) से toggle कीजिए, और `Super + Shift + the key above Tab` का उपयोग करके वहाँ कोई window रखिए।

पहली बार जब यह खुलता है, तो यह आपके default agent को शुरू करता है, या यदि आपने अभी तक कोई नहीं चुना है तो आपसे एक चुनने के लिए कहता है। जब console में एक ही window होती है, तो यह screen पर फैलने के बजाय एक केंद्रित panel के रूप में नीचे आता है। इस पर दूसरा app रखिए और यह वापस full width पर चला जाता है, ताकि दोनों को साथ-साथ बैठने की जगह मिले।

किसी window को scratchpad या console दोनों में से किसी से भी हटाने के लिए, उसे `Super + Shift + 1` जैसी किसी चीज़ से सीधे दूसरे workspace पर भेज दीजिए।

### इसकी आदत डालने में थोड़ा समय लगता है!

अपने desktop पर इस तरह नेविगेट करने की आदत डालने में थोड़ा समय लगता है, लेकिन एक बार जब आप डाल लेते हैं, तो पारंपरिक mouse-driven desktop अनुभव पर वापस जाना कठिन होगा!
