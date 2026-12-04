# مانیٹرز

Omarchy 2x کی صلاحیت رکھنے والے retina-class ڈسپلے پر اپنی بہترین صورت میں ہوتا ہے۔ اچھے، کرسپ programmer فونٹس حاصل کرنے کے لیے آپ کو یہی چاہیے۔ تقریباً تمام نئے premium لیپ ٹاپس جن میں high-resolution اسکرینیں ہیں، اسی کے لیے optimized ہیں۔ یہی وہ ہے جس پر آپ 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) یا 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) چلانا چاہیں گے۔

Omarchy، Hyprland کو ہر مانیٹر کے لیے scale منتخب کرنے دیتا ہے، اس لیے کم density والے ڈسپلے کو زبردستی 2x پر نہیں چلایا جاتا۔ اگر یہ انتخاب آپ کو پسند نہ آئے، مثلاً 27" یا 32" 4K پر، تو top bar میں display panel (`Super + Ctrl + D`) سے fractional scale منتخب کریں، یا `~/.config/hypr/monitors.lua` کھول کر ہر مانیٹر کے لیے default مقرر کریں اور اس combo کے لیے تجویز کردہ آپشن پر switch کر دیں:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK اور X11 ایپس مستثنیٰ ہیں: جب تک آپ display panel میں scale منتخب نہ کریں، وہ ابتدا میں 2x ڈسپلے کے لیے بنائی گئی صورت میں شروع ہوتی ہیں۔ اگر آپ 1080p یا 1440p ڈسپلے استعمال کر رہے ہیں اور وہ بہت بڑی نکلتی ہیں، تو panel میں 1x منتخب کریں، یا اسے خود مقرر کریں:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

`GDK_SCALE` میں تبدیلیاں اس تبدیلی کے بعد شروع کی جانے والی applications پر لاگو ہوتی ہیں (اور GTK صرف whole numbers کو مانتا ہے، اس لیے اسے اپنے monitor scale کے قریب ترین integer پر رکھیں)۔ اس لیے تبدیلی کے بعد اس بات کو یقینی بنائیں کہ آپ وہ windows بند کر دیں جو بہت بڑی ہیں (یا `Ctrl + Alt + Del` سے تمام windows بند کر دیں!)۔

آپ `Super + /` استعمال کر کے بڑے monitor scaling ratios (1x, 1.25x, 1.6x, 2x, 3x, 4x) میں اوپر کی طرف اور `Super + Alt + /` استعمال کر کے نیچے کی طرف بھی تیزی سے step کر سکتے ہیں، یا top bar میں display panel سے کوئی ایک منتخب کر سکتے ہیں۔ یہ صرف اس مانیٹر کو تبدیل کرتے ہیں جس پر آپ focused ہیں، اس لیے laptop screen اور external display ہر ایک کا اپنا scale ہو سکتا ہے۔ panel ہر مانیٹر کی brightness، resolution، refresh rate اور rotation بھی مقرر کرتا ہے، اور اس میں نیچے بیان کردہ text size slider بھی ہے۔ آپ کے انتخاب اس physical monitor کے لیے `~/.local/state/omarchy/monitors/settings` میں محفوظ کیے جاتے ہیں، اس لیے وہ reboot کے بعد بھی برقرار رہتے ہیں اور مانیٹر کے ساتھ اس port یا dock تک جاتے ہیں جہاں اسے آگے لگایا جائے۔ وہ `~/.config/hypr/monitors.lua` میں اسی مانیٹر کے لیے کسی بھی rule پر فوقیت رکھتے ہیں، جسے Omarchy کبھی edit نہیں کرتا۔ اگر آپ اپنے مانیٹرز مکمل طور پر اسی file میں مقرر کرنا پسند کریں، تو اس میں `omarchy_monitor_panel_settings = false` شامل کر دیں، اور panel کی تبدیلیاں صرف اس وقت تک رہیں گی جب تک Hyprland reload نہ ہو جائے۔ چونکہ `GDK_SCALE` تمام screens کے لیے ایک ہی value ہے، اس لیے منتخب کردہ scale اسے سب سے کم scale والے مانیٹر سے مقرر کرتا ہے، تاکہ X11 ایپس دوسری screen پر بہت بڑی ہونے کے بجائے زیادہ dense screen پر کچھ چھوٹی نکلیں۔

### متن کو بڑا یا چھوٹا کرنا

Monitor scaling ہر چیز کا سائز تبدیل کرتا ہے۔ اگر آپ صرف بڑا یا چھوٹا _text_ چاہتے ہیں، تو اس کے لیے ایک ہی knob ہے:

```
omarchy display text size 14
```

یہ 9 اور 20 کے درمیان pixel size لیتا ہے، اور Omarchy shell، GTK applications، اور آپ کے terminal کو ایک ساتھ move کرتا ہے، تاکہ پورا desktop تناسب میں رہے۔ آپ کہاں ہیں یہ دیکھنے کے لیے اسے بغیر کسی argument کے چلائیں، اور default پر واپس جانے کے لیے `omarchy display text size reset` چلائیں۔ Foot واحد straggler ہے: اس کے پاس اپنی config کو reload کرنے کا کوئی طریقہ نہیں، اس لیے چلنے والے terminals اپنا پرانا سائز برقرار رکھتے ہیں جب تک آپ نیا terminal نہ کھولیں۔

### لیپ ٹاپ ڈسپلے کو extend اور mirror کرنا

جب آپ اپنے لیپ ٹاپ سے external screen منسلک کرتے ہیں، تو display خود بخود extended ہو جاتا ہے۔ لیکن آپ اسے top bar میں display panel میں _Extend_ | _Mirror_، Omarchy menu میں _Trigger > Hardware_، یا `Super + Ctrl + Alt + Delete` کے ذریعے اس کے بجائے mirroring میں تبدیل کر سکتے ہیں۔ یہ خاص طور پر مفید ہے اگر وہ external screen کوئی projector ہو، اور آپ کام کرتے ہوئے کچھ دکھانا چاہتے ہوں۔

جب آپ extend کر رہے ہوں، تو لیپ ٹاپ کا lid بند کرنے سے internal screen خود بخود بند ہو جائے گی۔ lid کھولنے سے وہ دوبارہ آن ہو جائے گی۔ آپ اسے Omarchy menu میں _Trigger > Hardware_ یا `Super + Ctrl + Delete` استعمال کر کے manually بھی کنٹرول کر سکتے ہیں۔

جب لیپ ٹاپ plugged in ہو، تو lid بند کرنے سے وہ کبھی sleep نہیں ہوتا، اس لیے docked لیپ ٹاپ جاگتا رہتا ہے چاہے external screen مختصر طور پر disconnect ہی کیوں نہ ہو جائے۔ کوئی external screen منسلک نہ ہو تو، power پر lid بند کرنے سے وہ صرف lock ہوتا ہے۔ battery پر، lid بند کرنے سے وہ معمول کے مطابق suspend ہو جاتا ہے۔

### متعدد اسکرینوں کو ترتیب دینا

Hyprland متعدد screens کے ساتھ بہت اچھا کام کرتا ہے۔ top bar میں display panel انہیں وہیں بناتا ہے جہاں وہ واقع ہیں: کسی ایک کو دوسری کے side سے drag کریں تاکہ اسے وہاں منتقل کیا جا سکے، اور یہ arrangement ہر مانیٹر کی دیگر settings کے ساتھ محفوظ ہو جاتی ہے۔ panel جس چیز کا احاطہ نہیں کرتا، اس کے لیے انہیں ترتیب دینے کے بارے میں [Hyprland مانیٹر دستاویزات](https://wiki.hypr.land/Configuring/Basics/Monitors/) میں مزید پڑھیں۔ Omarchy میں، یہ `~/.config/hypr/monitors.lua` میں `hl.monitor` entries کے طور پر جاتے ہیں — یہ file مانیٹر کو بند رکھنے، panel کی طرف سے پیش نہ کیے جانے والے modes، 10-bit color، اور variable refresh rate کے لیے commented examples کے ساتھ آتی ہے۔

ہر مانیٹر کے اپنے workspaces 1 سے 10 ہوتے ہیں، اس لیے `Super + 1` کا ہمیشہ مطلب اس مانیٹر کا پہلا workspace ہوتا ہے جس پر آپ ہیں۔ پس پردہ، Hyprland پھر بھی تمام مانیٹرز میں workspaces کو number دیتا ہے: آپ کی laptop screen (یا پہلا مانیٹر) کو 1–10 ملتے ہیں، اگلے مانیٹر کو 11–20، اور اسی طرح آگے، اور ہر مانیٹر جب بھی آپ اسے plug in کریں اپنا block برقرار رکھتا ہے۔ اگر آپ کسی مخصوص مانیٹر کے لیے [workspace rules](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) یا window rules لکھیں تو ان numbers کو استعمال کریں، تاکہ workspace 12 آپ کے دوسرے مانیٹر کا دوسرا workspace ہو۔ `~/.local/state/omarchy/monitors/workspaces` میں فہرست ہے کہ کس مانیٹر کے پاس کون سا block ہے۔

Arrow keys ان مانیٹرز کے درمیان کام کرتی ہیں جو آپ کے layout میں ایک edge share کرتے ہیں۔ وہ screens جو صرف ایک corner پر چھوتی ہیں، یا جن کے درمیان gap ہے، وہ neighbors نہیں ہیں، اس لیے ان کے درمیان جانے کے لیے `Ctrl + Alt + Tab` استعمال کریں۔

| Hotkey | مانیٹرز کے درمیان |
| --- | --- |
| `Super + Arrow` | جب اس سمت میں کوئی window باقی نہ رہے تو focus کو اس طرف والے مانیٹر پر منتقل کرتا ہے |
| `Super + Shift + Arrow` | اس طرف والے مانیٹر پر موجود window کے ساتھ swap کرتا ہے |
| `Super + Alt + Arrow` | window کو اس طرف والے مانیٹر پر موجود group میں منتقل کرتا ہے |
| `Super + Shift + Ctrl + Arrow` | window کو اس طرف والے مانیٹر پر، اس workspace پر منتقل کرتا ہے جو وہ دکھا رہا ہے |
| `Super + Shift + Alt + Arrow` | workspace کو اس طرف والے مانیٹر پر منتقل کرتا ہے، اگر اس کا number خالی ہو تو اسے برقرار رکھتا ہے |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | layout چاہے جیسا بھی ہو، focus کو اگلے یا پچھلے مانیٹر پر منتقل کرتا ہے |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | آپ جس مانیٹر پر ہیں اسی پر رہتے ہیں |

اگر آپ متعدد screens کی positioning میں مدد کے لیے TUI چاہتے ہیں تو آپ [Hyprmon](https://github.com/erans/hyprmon/) بھی دیکھ سکتے ہیں۔

### چمک کنٹرول کرنا

Monitor کی brightness، brightness up/down کے لیے مخصوص function keys کے ذریعے کنٹرول کی جاتی ہے۔ اگر آپ انہیں دباتے ہوئے shift کو دبائے رکھیں، تو آپ maximum یا minimum brightness پر چلے جائیں گے۔ keys اس display کو کنٹرول کرتی ہیں جس پر آپ focused ہیں، اس لیے DDC/CI بولنے والے external monitors کو laptop screen کی طرح ہی adjust کیا جاتا ہے۔

### Apple ڈسپلے

اگر آپ Apple display استعمال کر رہے ہیں، تو اگر آپ Apple display پر focused ہوں تو باقاعدہ keyboard brightness keys بھی خود بخود کام کریں گی۔ یہ `asdcontrol` command کے ذریعے کیا جاتا ہے۔

نوٹ کریں کہ اگر آپ Apple 6K XDR display استعمال کر رہے ہیں، تو آپ کو اپنی `hyprctl monitors` فہرست میں ایک phantom screen نظر آ سکتی ہے۔ آپ اسے `~/.config/hypr/monitors.lua` میں `hl.monitor({ output = "DP-2", disabled = true })` جیسی کسی چیز کے ساتھ بند کر سکتے ہیں۔

Intel machines پر، آپ کو باقاعدہ Thunderbolt cable استعمال کر کے Apple displays سے منسلک ہونا چاہیے۔ Thunderbolt کے بغیر دیگر machines پر، آپ کو عام طور پر اسے کام کرنے کے لیے [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) استعمال کرنا پڑے گا۔
