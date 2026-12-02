# نیویگیشن

Omarchy میں ہر کام کی بورڈ کے ذریعے ہوتا ہے — _ہر کام!_ جب سسٹم پہلی بار شروع ہوتا ہے تو آپ لفظی طور پر صرف ماؤس سے کچھ نہیں کر سکتے۔ لیکن آپ Omarchy Menu ظاہر کرنے کے لیے `Super + Space` دبا سکتے ہیں اور یہاں سے آپ تقریباً ہر کام کر سکتے ہیں۔

لیکن Omarchy menu کا مقصد یہ بھی نہیں ہے کہ زیادہ تر وقت سسٹم کو چلانے کا یہی بنیادی طریقہ ہو۔ ہم اس سے بھی تیز ہو سکتے ہیں! تمام اہم ترین ایپلیکیشنز براہ راست انفرادی hotkeys سے بندھی ہوئی ہیں۔ آپ `Super + Return` سے terminal شروع کرتے ہیں اور `Super + Shift + Return` سے browser۔ ایک کے بعد دوسرا کر کے دیکھیں، اور آپ کو Hyprland کی tiling کا جادو عملی طور پر نظر آئے گا:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

پھر آپ انہیں ساتھ ساتھ رکھنے کے بجائے ایک دوسرے کے اوپر رکھنے کے لیے `Super + J` دبا سکتے ہیں:

 ![navigation-stacked](images/navigation-stacked.webp)

انہیں واپس ان کی ساتھ ساتھ والی پوزیشنوں پر لانے کے لیے دوبارہ `Super + J` دبائیں۔ پھر browser میں ہوتے ہوئے windows کو آپس میں بدلنے کے لیے `Super + Shift + Arrow Right` آزمائیں۔

اب Activity monitor شروع کرنے کے لیے `Super + Shift + T` آزمائیں۔ یہ ایک floating window کے طور پر ظاہر ہوگا، جس میں اسے گھسیٹنے کے لیے ایک titlebar اور اسے minimize، maximize، tile اور بند کرنے کے buttons ہوں گے۔ ہر floating window کو ایک titlebar ملتا ہے، وہ جہاں بھی ہو۔ آپ اس کے tile button یا `Super + T` سے اسے tile کر سکتے ہیں (اور اسے دوبارہ floating بنانے کے لیے وہی دوبارہ دبائیں، کیونکہ tiled window کا کوئی titlebar نہیں ہوتا)۔ اب file manager کھولنے کے لیے `Super + Shift + F` دبائیں۔ آپ کے پاس ایک صاف ستھرا چار طرفہ setup ہوگا:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

آپ `Super + Arrow` سے اس window کی طرف جاتے ہیں جسے آپ فعال کرنا چاہتے ہیں۔ اس سے focus بدل جائے گا اور cursor نئی application کے مرکز میں چلا جائے گا۔ screen کے کنارے پر، یہ اس طرف موجود monitor تک جاری رہتا ہے۔

اگر آپ `Super + Shift + 2` دبائیں تو آپ موجودہ focused application کو دوسرے workspace پر منتقل کر دیں گے۔ `Super + Shift + 1` اسے واپس لے آتا ہے۔ (اور `Super + Shift + Alt + 2` موجودہ focused application کو دوسرے workspace پر منتقل کر دے گا لیکن آپ کو اس پر لے کر نہیں جائے گا)۔

ایک سے زیادہ monitors کی صورت میں، ہر monitor کے اپنے workspaces 1 سے 10 تک ہوتے ہیں۔ `Super + 2` آپ کو اس monitor کے دوسرے workspace پر لے جاتا ہے جس پر آپ ہیں، اور ہر monitor کی top bar اس کے اپنے workspaces اور وہ workspace دکھاتی ہے جو وہ ظاہر کر رہا ہے۔ `Super + Tab` آپ کے monitor پر موجود workspaces میں باری باری چکر لگاتا ہے۔ `Super + Shift + Ctrl + Arrows` آپ کی window کو اس سمت میں موجود monitor پر، اس workspace پر منتقل کرتا ہے جو وہ دکھا رہا ہے، اور `Super + Shift + Alt + Arrows` آپ کے workspace کو اس سمت میں موجود monitor پر منتقل کرتا ہے، جہاں اگر وہی نمبر خالی ہو تو یہ اسی نمبر کو اختیار کر لیتا ہے۔ جب آپ کسی monitor کو unplug کرتے ہیں تو وہ اپنے workspaces برقرار رکھتا ہے: وہ کسی دوسری screen کے workspaces کے ساتھ شامل ہو جاتے ہیں، ان کے نمبر اس screen کے پہلے سے موجود workspaces کے بعد رکھے جاتے ہیں، اور جب monitor واپس آتا ہے تو وہ اپنے پرانے نمبروں کے تحت واپس چلے جاتے ہیں۔

اگر آپ `Super` دبائے رکھیں اور ماؤس سے کسی window پر click کریں تو آپ اس کی جگہ دوبارہ ترتیب دے سکیں گے۔ اگر آپ `Super` دبائے رکھیں اور ماؤس کا دایاں button استعمال کریں تو آپ window کا size آزادانہ طور پر بدل سکتے ہیں۔

آپ کسی window کو `Super + W` یا `Super + Q` سے بند کرتے ہیں (اور تمام windows کو `Ctrl + Alt + Delete` سے بند کرتے ہیں)۔

آپ `Super + F` سے full screen بھی جا سکتے ہیں یا `Super + Alt + F` سے صرف full-width (top bar برقرار رکھتے ہوئے) یا `Super + Ctrl + F` سے کسی window کے اندر full-screen بھی جا سکتے ہیں (YouTube کے لیے بہترین ہے!)۔

### Dwindle بمقابلہ scrolling layout

Omarchy کے default layout کو dwindle کہا جاتا ہے۔ یہ ایک workspace پر آپ کی کھولی گئی تمام windows کو ہر وقت نظر آنے والی حالت میں رکھتا ہے، چاہے اس کے لیے انہیں چھوٹا ہی کیوں نہ کرنا پڑے۔

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

لیکن آپ کسی workspace کو scrolling layout میں بدلنے کا انتخاب بھی کر سکتے ہیں جہاں windows ساتھ ساتھ قطار میں لگی ہوتی ہیں، display کے نظر آنے والے کنارے سے آگے تک۔ یا آپ اسے floating بنا سکتے ہیں، جہاں windows آزادانہ طور پر ایک دوسرے پر چڑھتی ہیں اور آپ انہیں خود رکھتے ہیں۔

`Super + L` دبانے سے ایک workspace floating ہو جاتا ہے، اسے دوبارہ دبانے سے وہ scrolling ہو جاتا ہے، اور تیسری بار دبانے سے وہ dwindle پر واپس آ جاتا ہے۔ `Super + Alt + L` انہی میں الٹی سمت سے گزرتا ہے۔ کوئی window جو ویسے بھی float کرتی ہو — جسے آپ نے `Super + T` سے باہر نکالا ہو، یا کوئی app جو ہمیشہ floating کھلتی ہو — وہ اس وقت بھی floating ہی رہتی ہے جب workspace واپس tiling پر چلا جاتا ہے۔ top bar آپ کے workspace کو اس کے layout کے نشان سے ظاہر کرتی ہے: dwindle کے لیے ایک مربع، floating کے لیے ایک تکون، اور scrolling کے لیے ایک دائرہ۔ اس نشان پر click کرنے سے بھی layout باری باری بدلتا ہے، اور جن laptops میں display key ہوتی ہے ان پر وہ key بھی یہی کام کرتی ہے۔

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

یہ انتخاب ہر workspace کے لیے الگ ہوتا ہے، اور یہ برقرار رہتا ہے۔ چنانچہ آپ browsing کے لیے workspace 1 کو dwindle پر اور code کے لیے workspace 2 کو scrolling پر رکھ سکتے ہیں، اور restart کے بعد بھی وہ اسی طرح واپس آئیں گے۔

اگر آپ scrolling layout کو default کے طور پر استعمال کرنا چاہتے ہیں تو آپ اسے `~/.config/hypr/looknfeel.lua` میں مقرر کر سکتے ہیں:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### فلوٹنگ ورک اسپیسز

ایک فلوٹنگ ورک اسپیس روایتی desktop کی طرح کام کرتا ہے: windows ایک دوسرے پر چڑھتی ہیں، اور آپ انہیں خود منتقل کرتے اور ان کا size مقرر کرتے ہیں۔ ہر window کو آپ کے theme کے رنگوں میں ایک titlebar ملتا ہے، جس میں minimize، maximize، tile اور بند کرنے کے buttons ہوتے ہیں۔ `Super + M` focused window کو بھی minimize کرتا ہے۔ ایک minimized window dock میں انتظار کرتی ہے؛ اسے واپس لانے کے لیے اس کی app پر click کریں۔ کسی window کو آگے لانے کے لیے اس پر click کریں۔ اس کا size کسی بھی کنارے یا کونے سے بدلیں۔ top bar کو نظر میں رکھتے ہوئے window کو maximize کرنے کے لیے titlebar پر double-click کریں، اور اس کا پرانا size واپس پانے کے لیے دوبارہ double-click کریں۔ Chrome اور دیگر Chromium پر مبنی browsers، Disks اور Document Viewer titlebar کو چھوڑ دیتے ہیں اور اس کے بجائے اپنا header استعمال کرتے ہیں؛ `Super + Alt + F` انہیں maximize کرتا ہے، اور `Super + M` انہیں minimize کرتا ہے۔

ہر workspace میں ایک dock ہوتا ہے، جس میں آپ کی pin کی گئی apps، چلنے والی تمام apps، اور apps button کے پیچھے ہر app کی ایک grid ہوتی ہے، جسے `Super + Alt + Space` اور Omarchy menu میں _Apps_ بھی کھولتے ہیں۔ کسی app کو uninstall کرنے کے لیے grid پر اس پر right-click کریں، یا `Delete` دبائیں۔ کسی app کو کھولنے، یا اس کی window کو آگے لانے کے لیے اس پر click کریں؛ اس کی windows میں باری باری چکر لگانے کے لیے دوبارہ click کریں۔ Files صرف آپ کے موجودہ workspace سے کوئی window واپس لاتا ہے اور بصورت دیگر ایک نئی window کھولتا ہے، اور Terminal اور Agent ہمیشہ ایک اور شروع کرتے ہیں، البتہ minimized window پہلے واپس آتی ہے۔ Middle-click ایک نئی window کھولتا ہے۔ کسی icon کو منتقل کرنے کے لیے اسے dock کے ساتھ ساتھ گھسیٹیں؛ کسی چلنے والی app کو دوسری apps کے درمیان گھسیٹ کر لانے سے وہ وہیں برقرار رہتی ہے۔ کسی app کو dock میں رکھنے، اسے وہاں سے نکالنے، یا اسے بند کرنے کے لیے right-click کریں۔ جب تک کوئی workspace خالی ہوتا ہے dock باہر رہتا ہے، اور جیسے ہی workspace میں کوئی window آ جاتی ہے یہ اس وقت تک چھپ جاتا ہے جب تک pointer اس کے کنارے تک نہ پہنچے۔ ایک fullscreen window اسے مکمل طور پر چھپا دیتی ہے۔ dock کو screen کے کسی دوسرے کنارے پر منتقل کرنے کے لیے apps button کو اس سمت گھسیٹیں۔ کنارہ منتخب کرنے کے لیے _Position_، default layout مقرر کرنے کے لیے _Layout_ — جیسا کہ _Appearance > Workspace Layout_ کرتا ہے — اور dock کو ہمیشہ آن رکھنے، پہلی app سے اسے چھپانے، یا اسے ہمیشہ چھپا رکھنے کے لیے _Visibility_ منتخب کرنے کے لیے اس پر right-click کریں۔ `omarchy dock visibility always` اسے terminal سے مقرر کرتا ہے۔ یہ icons ایک شیشے جیسی shelf پر کھڑے ہوتے ہیں جو ان کے پیچھے موجود ہر چیز کو دھندلا کر دیتی ہے؛ اسی menu میں _Background > Clear_ اس کے بجائے انہیں سادہ چھوڑ دیتا ہے، جیسا کہ _Appearance > Dock > Dock Background > Clear Dock_ اور `omarchy dock background none` کرتے ہیں۔ یہ position _Appearance > Dock > Dock Position_ کے تحت بھی موجود ہے، اور `omarchy dock position left` اسے terminal سے مقرر کرتا ہے۔ جن apps کو آپ dock میں رکھتے ہیں وہ اس وقت تک مدھم رہتی ہیں جب تک وہ چل نہ رہی ہوں۔ dock کو بند کرنے کے لیے _Appearance > Dock > Dock Visibility > Disable Dock_ یا `omarchy dock visibility off` استعمال کریں۔

نئے workspaces، اور جنہیں آپ نے `Super + L` سے ان کا اپنا layout نہیں دیا، وہ default layout استعمال کرتے ہیں۔ default کو بدلنے سے windows کے بغیر ہر workspace اس پر reset ہو جاتا ہے، جبکہ جس workspace پر windows ہوں وہ اپنا موجودہ layout برقرار رکھتا ہے۔ dock میں minimize کی گئی window اب بھی اس workspace پر ایک window شمار ہوتی ہے جسے اس نے چھوڑا تھا۔ اسے _Appearance > Workspace Layout_ کے تحت منتخب کریں: Tiling، Floating، یا Scrolling۔ `omarchy hyprland workspace layout default scrolling` اسے terminal سے مقرر کرتا ہے۔

### Windows کو گروپ کرنا

Windows کو `Super + G` استعمال کر کے گروپ کیا جا سکتا ہے۔ جب آپ کسی group میں ہوں تو اس کے فعال ہونے کے دوران آپ جو بھی window شروع کریں گے وہ اس group سے تعلق رکھے گی۔ آپ ان grouped windows کے درمیان `Super + Ctrl + Arrow Left/Right` سے منتقل ہو سکتے ہیں یا ترتیب میں grouped windows پر براہ راست جانے کے لیے `Super + Alt + 1/2/3/4` استعمال کر سکتے ہیں۔

آپ کسی window کو `Super + Alt + G` سے grouping سے باہر منتقل کر سکتے ہیں یا دوبارہ `Super + G` دبا کر پورا group ختم کر سکتے ہیں۔ آخر میں، آپ group سے باہر کی windows کو `Super + Alt + Arrows` سے اس کے اندر منتقل کر سکتے ہیں۔

### Windows کو باہر نکالنا

آپ کسی window کو `Super + O` سے اس کی workspace کی تفویض سے باہر نکال سکتے ہیں۔ اس سے وہ ایک floating window کے طور پر pin ہو جائے گی جو آپ جس workspace پر بھی جائیں آپ کے ساتھ آئے گی۔ video players اور اس جیسی چیزوں کے لیے بہترین ہے۔

 ![navigation-popped-window](images/navigation-popped-window.webp)

### اسکریچ پیڈ ورک اسپیس

ایک خاص full-size scratchpad workspace ہے جو آپ کے موجودہ workspace کے اوپر آ جاتا ہے۔ آپ اس پر موجود چیزوں تک `Super + S` سے رسائی حاصل کرتے ہیں، اور آپ وہاں windows `Super + Alt + S` سے رکھتے ہیں۔

یہ ان controls یا terminal کے لیے بہت اچھا کام کرتا ہے جن کے ساتھ آپ موجودہ workspace چھوڑے بغیر جلدی تعامل کرنا چاہتے ہیں۔

### Quake کنسول

آخر میں، ایک آدھی اونچائی والا Quake console ہے جو آپ کے موجودہ workspace کے اوپر نیچے آ جاتا ہے۔ اسے `Super + the key above Tab` (US layouts پر grave) سے toggle کریں، اور وہاں کوئی window `Super + Shift + the key above Tab` سے رکھیں۔

پہلی بار کھلنے پر، یہ آپ کا default agent شروع کرتا ہے، یا اگر آپ نے ابھی تک کوئی منتخب نہیں کیا تو آپ سے ایک منتخب کرنے کو کہتا ہے۔ جب تک console میں ایک ہی window ہوتی ہے، یہ screen پر پھیلنے کے بجائے ایک مرکز میں موجود panel کے طور پر نیچے آتا ہے۔ اس پر دوسری app رکھیں اور یہ واپس full width پر چلا جاتا ہے، تاکہ دونوں کو ساتھ ساتھ رہنے کی جگہ مل سکے۔

کسی window کو scratchpad یا console دونوں میں سے کسی سے بھی ہٹانے کے لیے، اسے `Super + Shift + 1` جیسی کسی ترکیب سے براہ راست کسی دوسرے workspace پر بھیجیں۔

### اس کی عادت ڈالنے میں کچھ وقت لگتا ہے!

اپنے desktop کو اس طرح چلانے کی عادت ڈالنے میں تھوڑا وقت لگتا ہے، لیکن جب آپ اس کے عادی ہو جائیں گے تو روایتی ماؤس سے چلنے والے desktop کے تجربے پر واپس جانا مشکل ہو جائے گا!
