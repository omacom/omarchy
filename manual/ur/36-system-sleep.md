# سسٹم سلیپ

Omarchy بطور ڈیفالٹ suspend کو فعال رکھتا ہے، اور سیٹ اپ ہو جانے کے بعد hibernation کو بھی، لیکن اگر آپ کو اپنی مشین پر ان میں سے کسی کے ساتھ مسائل پیش آ رہے ہیں تو آپ انہیں بند کر سکتے ہیں۔

NVIDIA GB10 مشینوں پر، جیسے DGX Spark اور ASUS Ascent GX10، suspend اور hibernation بند ہوتے ہیں، جیسا کہ NVIDIA کے DGX OS میں بھی ہوتا ہے، کیونکہ اس ہارڈویئر پر ابھی تک sleep کا کام کرنا ثابت نہیں ہوا۔ وہاں suspend ٹوگل اور hibernation سیٹ اپ لاگو نہیں ہوتے۔ sleep کو دوبارہ آن کرنے کے لیے، `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` کو `sudo rm` کے ساتھ ہٹا دیں؛ پھر Suspend مینو میں واپس آ جائے گا، اور hibernation کو دوسری مشینوں کی طرح سیٹ اپ کیا جا سکے گا۔ `sudo omarchy apply hardware --install-user "$USER"` چلانے سے فائل واپس آ جاتی ہے۔

### پاور پروفائلز

لیپ ٹاپ پر، Omarchy آپ کے پاور پروفائل کو plugged in اور battery پر چلنے کے لیے الگ الگ یاد رکھتا ہے، اور جیسے ہی آپ plug لگاتے یا نکالتے ہیں، ان دونوں کے درمیان سوئچ کر دیتا ہے۔ باکس سے نکلتے ہی اس کا مطلب ہے AC پر performance اور battery پر balanced۔

اسے تبدیل کرنے کا تیز ترین طریقہ اوپر والی بار میں موجود پاور پینل ہے (`Super + Ctrl + P`)، جو آپ کی مشین کے پیش کردہ پروفائلز کی فہرست دیتا ہے۔ تعاون یافتہ لیپ ٹاپس پر یہ ایک charge limit بھی مقرر کرتا ہے، جس میں سفر کے وقت کے لیے 100% تک ٹاپ اپ بھی شامل ہے۔

آپ `omarchy powerprofiles list` کے ساتھ دیکھ سکتے ہیں کہ آپ کی مشین کیا پیش کرتی ہے، اور `omarchy powerprofiles set autodetect power-saver` کے ساتھ اس حالت کے لیے مطلوبہ پروفائل مقرر کر سکتے ہیں جس میں آپ اس وقت ہیں۔ کچھ unplug کیے بغیر دوسری حالت مقرر کرنے کے لیے، اسے براہ راست نام سے بتائیں: `omarchy powerprofiles set battery power-saver`۔ آپ جو بھی منتخب کریں گے، اگلی بار اس حالت میں ہونے پر آپ کو وہی واپس ملے گا۔

### suspend کو ٹوگل کریں

آپ terminal سے `omarchy toggle suspend` چلا کر suspend کو ٹوگل کرتے ہیں۔ اس سے صرف _System_ (یا `Super + Esc`) کے تحت آپشن ظاہر/غائب ہوتا ہے، اور پھر آپ دیکھ سکتے ہیں کہ آیا یہ آپ کے سسٹم پر مستقل طور پر کام کرتا ہے۔ اگر نہیں، تو آپ اسی کمانڈ سے اسے دوبارہ چھپا سکتے ہیں۔

### hibernation کو ٹوگل کریں

آپ terminal سے `omarchy hibernation setup` چلا کر hibernation سیٹ اپ کرتے ہیں (یہ Apple Silicon Macs پر دستیاب نہیں ہے)۔ Hibernation آپ کی boot drive پر آپ کی فزیکل RAM مختص مقدار کے سائز کا ایک /swap subvolume بناتا ہے، لہذا یقینی بنائیں کہ آپ کے پاس کافی جگہ خالی ہو۔ 32GB مشین پر، آپ کو اس volume کے لیے ہمیشہ 32GB+ خالی جگہ درکار ہوگی۔ Hibernation systemd-boot اور Limine دونوں کے ساتھ کام کرتا ہے، لیکن [سیکیور بوٹ](48-security.md#secure-boot) آن ہونے پر نہیں۔

سیٹ اپ ہو جانے پر، آپ کو _System_ (یا `Super + Esc`) کے تحت hibernate آپشن نظر آئے گا، اور پھر آپ دیکھ سکتے ہیں کہ آیا یہ آپ کے سسٹم پر مستقل طور پر کام کرتا ہے۔ اگر نہیں، تو آپ `omarchy hibernation remove` چلا کر اسے دوبارہ ہٹا سکتے ہیں۔
