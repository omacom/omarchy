# Windows VM

جب کوئی Windows پروگرام ایسا ہو جو آپ کو ہر صورت چاہیے، جیسے Microsoft Office، تو آپ اپنے Omarchy ڈیسک ٹاپ پر ہی ایک virtual machine (VM) میں Windows 11 چلا سکتے ہیں۔ یہ عام applications کے لیے ہے: اس میں GPU passthrough نہیں ہے، اس لیے یہ gaming یا video editing کے لیے موزوں نہیں ہے۔ یہ x86_64 اور aarch64 مشینوں پر دستیاب ہے (aarch64 پر Windows 11 on Arm انسٹال کرنا، بشمول Omarchy چلانے والے Apple Silicon Macs)۔

## انسٹال کرنا

شروع کرنے سے پہلے، دو چیزیں جانچ لیں:

- **Virtualization۔** آپ کی مشین کو KVM درکار ہے، جو Linux میں شامل virtualization ہے، جسے زیادہ تر مشینیں support کرتی ہیں۔ x86_64 پر یہ کبھی کبھی BIOS میں بند ہوتا ہے؛ aarch64 پر Linux کو hypervisor mode (EL2) تک رسائی کے ساتھ boot ہونا چاہیے۔ اگر KVM دستیاب نہ ہو تو installer آپ کو بتا دے گا۔
- **Disk space۔** آپ کو اتنی جگہ چاہیے جتنی آپ Windows کو دیں، اس کے علاوہ خود image کے لیے تقریباً 10GB۔

پھر:

1. Omarchy menu (`Super + Space`) سے _Install > Windows_ منتخب کریں۔
2. جواب دیں کہ کتنی RAM، کتنے CPU cores، اور کتنی disk دینی ہے (64GB یا اس سے زیادہ سمجھداری کی کم از کم حد ہے)۔
3. Windows کا username اور password منتخب کریں۔ انہیں خالی چھوڑ دیں تو آپ کو `docker` / `admin` ملے گا۔
4. download مکمل ہونے کا انتظار کریں۔ 10-15 منٹ معمول کی بات ہے، اور آپ browser میں `http://127.0.0.1:8006` پر progress دیکھ سکتے ہیں۔ console کھولنے سے پہلے browser وہی username اور password مانگتا ہے۔

![Omarchy پر ایک window میں چلتا ہوا Windows desktop جس میں Outlook کھلا ہے](images/windows-vm.webp)

## اسے استعمال کرنا

انسٹال ہو جانے کے بعد، Omarchy menu (`Super + Space`) سے _Windows_ چلائیں۔ اگر VM پہلے سے نہیں چل رہا تو یہ اسے start کر دیتا ہے اور RDP، یعنی Windows کے اپنے remote desktop protocol، کے ذریعے آپ کو full screen میں اس سے جوڑ دیتا ہے۔ cold start پر اسے 15-30 سیکنڈ دیں۔

session میں sound، آپ کا microphone، اور ایک shared clipboard شامل ہوتا ہے، اس لیے Linux اور Windows کے درمیان text copy کرنا بس کام کر جاتا ہے۔ resolution آپ کی window کے مطابق رہتی ہے، اور Omarchy آپ کی display scaling آگے پہنچا دیتا ہے، اس لیے HiDPI screen پر یہ دھندلی خراب صورتحال نہیں بنتی۔

جب آپ window بند کرتے ہیں تو VM خود بخود shut down ہو جاتا ہے۔ اگر آپ اسے چلتا چھوڑنا پسند کریں، فرض کریں اندر کوئی کام چل رہا ہے، تو اس کے بجائے اسے `omarchy windows vm launch --keep-alive` سے چلائیں۔

باقی controls اسی command پر ہیں:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## فائلیں share کرنا

آپ کی home directory میں موجود `~/Windows` directory خود بخود VM کے ساتھ share ہو جاتی ہے۔ اگر آپ چاہتے ہیں کہ فائلیں Windows تک قابل رسائی ہوں تو انہیں وہاں رکھیں۔ VM کی اپنی virtual disk `~/.windows` میں رہتی ہے۔

Windows آپ کے file system پر کسی اور چیز تک نہیں پہنچ سکتا، اس لیے Windows کی طرف سے آنے والی کسی بھی خراب چیز سے آپ محفوظ ہیں۔ آپ کے network پر موجود کوئی چیز بھی Windows تک نہیں پہنچ سکتی: اس کے ports صرف localhost پر جواب دیتے ہیں، اور port 8006 پر موجود web console Windows کا username اور password مانگتا ہے، اس لیے کوئی دوسرا local account VM کو نہیں چلا سکتا۔

دونوں folders آپ کی ملکیت والی directories کے symlinks ہو سکتے ہیں، جو اس وقت کارآمد ہے جب آپ virtual disk کو کسی بڑی drive پر رکھنا چاہیں۔ installer اس filesystem پر خالی جگہ ناپتا ہے جس میں اصل میں `~/.windows` موجود ہو۔ دونوں کو الگ الگ directories رکھیں، اور ایک کو دوسرے کے اندر نہ رکھیں: removal disk directory کو خالی کر دیتا ہے اور shared والی کو برقرار رکھتا ہے، اور اگر Omarchy دونوں میں فرق نہ کر سکے تو وہ کچھ بھی remove کرنے سے انکار کر دیتا ہے۔

## لائسنس

انسٹال ہونے والا version Windows 11 Pro ہے، unactivated۔ gated features استعمال کرنے کے لیے آپ کو اپنی license key چاہیے ہوگی۔

اگر یہ computer Windows کے ساتھ آیا تھا، تو Omarchy انسٹال کرنے کے بعد بھی OEM key firmware میں موجود رہتی ہے۔ اسے `omarchy windows key` سے print کریں۔ یہ key اسی مشین سے بندھی ہوئی ہے۔ یہ اسی hardware پر دوبارہ انسٹال کیے گئے Windows کو activate کر دے گی، لیکن عام طور پر یہ VM کو activate نہیں کرے گی۔

## اسے تبدیل کرنا یا ہٹانا

بعد میں resource allocation تبدیل کرنے کے لیے terminal میں `omarchy windows vm install` چلائیں، جو آپ کے جوابات سے VM کی configuration دوبارہ لکھ دیتا ہے۔

VM کی Docker Compose فائل `/var/lib/omarchy/windows/docker-compose.yml` پر موجود ہے اور root کی ملکیت ہے، اس لیے آپ کے طور پر چلنے والا کوئی process اسے دوبارہ نہیں لکھ سکتا۔ اگر آپ کو اسے ہاتھ سے edit کرنے کی ضرورت ہو (مثال کے طور پر کسی USB device کو mount کرنے کے لیے)، تو اسے `sudo` کے ساتھ edit کریں اور تمام options [Dockur Windows project](https://github.com/dockur/windows) پر دیکھیں۔

پوری چیز سے چھٹکارا پانے کے لیے Omarchy menu سے _Remove > Windows_ استعمال کریں۔ یہ `~/.windows` میں موجود VM کی disk اور Windows کے اندر انسٹال شدہ ہر چیز delete کر دیتا ہے، اس لیے پہلے جو کچھ چاہیے اسے VM سے باہر copy کر لیں۔ آپ کا shared `~/Windows` folder ویسے ہی چھوڑ دیا جاتا ہے۔
