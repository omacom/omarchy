# بغیر نگرانی کے انسٹالز

Omarchy ISO خود کو انسٹال کر سکتا ہے جب کی بورڈ پر کوئی موجود نہ ہو۔ اگر انسٹالر کو `cidata` لیبل والی دوسری ڈرائیو مل جائے جس پر اس کی کنفیگریشن فائلیں موجود ہوں، تو یہ انہیں کاپی کر لیتا ہے، سیٹ اپ وزرڈ کو مکمل طور پر چھوڑ دیتا ہے، اور خود ہی تیار سسٹم میں ری بوٹ ہو جاتا ہے۔ نہ کوئی خصوصی ISO بلڈ، نہ کوئی اضافی بوٹ مینو انٹری — اگر ایسی کوئی ڈرائیو منسلک نہ ہو تو کچھ نہیں بدلتا اور آپ کو نارمل وزرڈ ہی ملتا ہے۔

یہ Omarchy کو ڈسپوزیبل dev ماحول کے لیے بطور base image بہترین بناتا ہے: Proxmox میں یا Packer کے ساتھ VM بنائیں، اسے بوٹ کریں، ری اسٹارٹ ہونے پر ایک بار disk password لکھیں، SSH سے لاگ ان کریں۔ `cidata` cloud-init کا `NoCloud` لیبل ہے، اس لیے تمام عام virtualization ٹولنگ پہلے سے جانتی ہے کہ ایسی ڈرائیو کیسے منسلک کرنی ہے۔

## کنفیگریشن فائلیں

یہ فائلیں بالکل وہی ہیں جو انسٹالر کا اپنا وزرڈ لکھتا ہے، اس لیے ابتدائی سیٹ حاصل کرنے کا سب سے آسان طریقہ یہ ہے کہ ایک interactive انسٹال چلائیں (مثلاً VM میں) اور جو کچھ اس نے `/root` میں لکھا ہے اسے کاپی کر لیں:

| فائل | ضروری | مقصد |
|------|----------|---------|
| `user_configuration.json` | جی ہاں | ڈسک، ہوسٹ نیم، ٹائم زون، کی بورڈ |
| `user_credentials.json` | جی ہاں | صارف نام اور پاس ورڈ hash، اور LUKS passphrase |
| `authorized_keys` | نہیں | SSH پبلک کیز، فی سطر ایک |
| `tailscale_authkey` | نہیں | پہلی بوٹ پر آپ کے tailnet میں شامل ہونے کے لیے Tailscale auth key |

`user_credentials.json` کے لیے پاس ورڈ hash `openssl passwd -6 "yourpassword"` کے ساتھ بنائیں۔

git commits کے لیے نام اور ای میل انسٹال کا حصہ نہیں ہیں۔ مشین کے چل جانے کے بعد انہیں ایک بار سیٹ کریں، مثال کے طور پر SSH کے ذریعے، `omarchy setup git --name "Jane Doe" --email jane@example.com` کے ساتھ۔

آپ `user_credentials.json` کی جگہ `defer-provisioning` نامی خالی فائل بھی رکھ سکتے ہیں۔ یہ وہی [دوسرے مالک کے لیے تیار انسٹال](02-getting-started.md) چلاتا ہے جسے آپ interactively بھی شروع کر سکتے ہیں: مشین بغیر کسی ذاتی تفصیلات کے انسٹال ہو جاتی ہے، اور جو بھی اسے پہلے بوٹ کرتا ہے وہ اپنا کی بورڈ منتخب کرتا ہے اور اپنا صارف بناتا ہے۔ یہ imaging rigs کے لیے موڈ ہے، جہاں ڈرائیو پر کسی کی بھی اسناد بالکل نہیں ہونی چاہئیں۔

## SSH رسائی

جب `authorized_keys` موجود ہو، تو انسٹال ان کیز کو صارف کی `~/.ssh/authorized_keys` کے طور پر سیٹ کرتا ہے، `sshd` کو فعال کرتا ہے، اور اس کے لیے فائر وال کھول دیتا ہے۔ (عام Omarchy انسٹال openssh کے ساتھ آتا ہے جس میں سروس غیر فعال اور پورٹ بند ہوتا ہے، اس لیے بغیر نگرانی والی مشین بصورت دیگر ناقابل رسائی رہتی۔) انسٹال صرف آپ کی کیز شامل کرتا ہے — یہ SSH daemon کی دیگر تصدیقی ترتیبات میں سے کسی کو بھی نرم نہیں کرتا۔

جب `tailscale_authkey` موجود ہو، تو اس کے بجائے مشین پہلی بوٹ پر آپ کے tailnet میں شامل ہو جاتی ہے: Tailscale ISO کے بنڈل شدہ پیکجز سے انسٹال ہوتا ہے، فائر وال tailnet انٹرفیس کی اجازت دیتی ہے، اور ایک background جاب مشین کو اصل میں نیٹ ورک ملتے ہی join چلا دیتا ہے، کامیابی تک دوبارہ کوشش کرتا رہتا ہے۔ reusable، pre-authorized key استعمال کریں تاکہ ایک drive image بہت سی مشینوں کے کام آ سکے۔

## cidata ڈرائیو بنانا

صحیح لیبل والی کوئی بھی فائل سسٹم کام کرے گی۔ چھوٹا ISO آسان طریقہ ہے:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

پھر اسے Omarchy ISO کے ساتھ VM سے منسلک کریں۔ یہاں مکمل Proxmox مثال ہے:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

بوٹ آرڈر میں جان بوجھ کر ڈسک کو پہلے رکھا گیا ہے: خالی ڈسک پہلی بوٹ پر ISO پر fall through ہو جاتی ہے، اور اس کے بعد انسٹال شدہ سسٹم ہمیشہ ڈسک سے بوٹ ہوتا ہے۔

## دو احتیاطیں

ہر انسٹال encrypted ہوتا ہے، اس لیے بغیر نگرانی والے انسٹال مکمل طور پر بغیر نگرانی کے نہیں ہوتے — کسی کو ہر بوٹ پر LUKS passphrase لکھنا ہی پڑتا ہے۔ وہ مشین جسے وہاں کسی کے موجود ہوئے بغیر بوٹ ہونا ضروری ہو، اپنی پہلی بوٹ کے بعد [بغیر پاس ورڈ لاگ ان](48-security.md#passwordless-login) آن کر سکتی ہے۔ `defer-provisioning` کے ساتھ، پہلی بوٹ سیٹ اپ کے لیے خود کو unlock کر لیتی ہے، اور وہاں منتخب کردہ پاس ورڈ اس کے بعد سے ڈرائیو کو unlock کرتا ہے۔

passphrase `user_credentials.json` کے اوپری درجے پر `encryption_password` کے طور پر جاتا ہے — archinstall اسے وہاں سے پڑھتا ہے، `user_configuration.json` میں موجود `disk_encryption` بلاک سے نہیں — اس لیے cidata ڈرائیو کو ویسا ہی راز سمجھیں جیسا کہ یہ ہے۔ passphrase کے بغیر، جب تک provisioning مؤخر نہ کی گئی ہو، انسٹال ڈسک کو ہاتھ لگانے سے پہلے رک جاتا ہے۔
