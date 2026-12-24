# Nazoratsiz o'rnatishlar

Bu bob Omarchy ni ko'plab mashinalar yoki virtual mashinalar (VMs) ga o'rnatadigan va har safar o'rnatuvchining savollariga javob berishni istamaydigan odamlar uchun. Agar o'z kompyuteringizni o'rnatayotgan bo'lsangiz, uni o'tkazib yuborishingiz mumkin.

Omarchy ISO klaviatura oldida hech kim bo'lmasdan o'zini o'zi o'rnata oladi. Siz unga javoblarini kichkina ikkinchi diskdagi bir nechta fayl ko'rinishida berasiz. Agar o'rnatuvchi o'sha fayllarni olib yurgan `cidata` deb belgilangan ikkinchi diskni topsa, u ularni nusxalaydi, sozlash ustasini butunlay o'tkazib yuboradi va tayyor tizimga o'zi qayta yuklanadi. Maxsus ISO yig'masi ham, yuklash menyusidagi qo'shimcha yozuv ham yo'q: bunday disk ulanmagan bo'lsa, hech narsa o'zgarmaydi va siz oddiy ustani olasiz.

Bu Omarchy ni bir martalik ishlab chiqish muhitlari uchun asos obraz sifatida ajoyib qiladi: Proxmox da yoki Packer bilan VM yarating, uni yuklang, u qayta ishga tushganda disk parolini bir marta kiriting, SSH orqali kiring. `cidata` belgisi Omarchy ning ixtirosi emas. Bu bulutli mashinalarni sozlash uchun standart vosita bo'lgan cloud-init o'zining `NoCloud` disklari uchun ishlatadigan belgi, shuning uchun barcha keng tarqalgan virtualizatsiya vositalari bunday diskni qanday ulashni allaqachon biladi.

## Konfiguratsiya fayllari

Fayllar aynan o'rnatuvchining o'z ustasi yozadigan narsalardir, shuning uchun boshlang'ich to'plamni olishning eng oson yo'li bitta interaktiv o'rnatishni bajarish (masalan, VM da) va u `/root` ga yozgan narsalarni nusxalashdir:

| Fayl | Majburiy | Maqsadi |
|------|----------|---------|
| `user_configuration.json` | Ha | Disk, xost nomi, vaqt mintaqasi, klaviatura |
| `user_credentials.json` | Ha | Foydalanuvchi nomi va parol xeshi hamda diskni shifrlash paroli |
| `authorized_keys` | Yo'q | SSH ochiq kalitlari, har qatorda bittadan |
| `tailscale_authkey` | Yo'q | Birinchi yuklanishda tailnet (sizning shaxsiy Tailscale tarmog'ingiz) ga qo'shilish uchun Tailscale autentifikatsiya kaliti |

Ularni to'ldirish bo'yicha bir nechta tafsilot:

- `user_credentials.json` uchun parol xeshini `openssl passwd -6 "yourpassword"` bilan yarating.
- Diskni shifrlash paroli `user_credentials.json` ning yuqori darajasiga `encryption_password` sifatida joylashtiriladi. O'rnatuvchi uni `user_configuration.json` dagi `disk_encryption` blokidan emas, aynan o'sha yerdan o'qiydi. U bo'lmasa, agar tayyorlash kechiktirilmagan bo'lsa, o'rnatish diskka tegmasdan oldin to'xtaydi.
- git commitlari uchun ism va email o'rnatishning bir qismi emas. Mashina ishga tushgandan so'ng ularni, masalan SSH orqali, `omarchy setup git --name "Jane Doe" --email jane@example.com` bilan o'rnating.

U disk parolini saqlagani uchun, cidata diskiga u bo'lgan sir sifatida munosabatda bo'ling.

### Hali egasi yo'q holda o'rnatish

Shuningdek, `user_credentials.json` o'rniga `defer-provisioning` nomli bo'sh faylni tashlab qo'yishingiz mumkin. Bu siz interaktiv tarzda ishga tushirishingiz mumkin bo'lgan o'sha [boshqa egasi uchun tayyorlash o'rnatishi](02-getting-started.md)ni ishga tushiradi: mashina hech qanday shaxsiy ma'lumotlarsiz o'rnatiladi va uni birinchi bo'lib yuklagan kishi o'z klaviaturasini tanlaydi va o'z foydalanuvchisini yaratadi. Bu obraz yaratish stendlari uchun rejim bo'lib, bunda diskda umuman hech kimning hisob ma'lumotlari bo'lmasligi kerak.

## SSH kirishi

`authorized_keys` mavjud bo'lganda, o'rnatish kalitlarni foydalanuvchining `~/.ssh/authorized_keys` sifatida o'rnatadi, `sshd` (SSH kirishlarini qabul qiladigan xizmat) ni yoqadi va u uchun firewall ni ochadi. Standart Omarchy o'rnatishi o'sha xizmat o'chirilgan va port yopiq holda keladi, shuning uchun nazoratsiz mashinaga aks holda yetib bo'lmas edi. O'rnatish faqat sizning kalitlaringizni qo'shadi. U SSH daemonining boshqa autentifikatsiya sozlamalaridan hech birini yumshatmaydi.

`tailscale_authkey` mavjud bo'lganda, mashina buning o'rniga birinchi yuklanishda sizning tailnetingizga qo'shiladi: Tailscale ISO bilan birga keladigan paketlardan o'rnatiladi, firewall tailnet interfeysiga ruxsat beradi va fon vazifasi mashinada haqiqatan tarmoq paydo bo'lishi bilan qo'shilishni ishga tushiradi, muvaffaqiyatga erishguncha qayta urinib turadi. Bitta disk obrazi ko'plab mashinalarga xizmat qilishi uchun qayta ishlatiladigan, oldindan avtorizatsiya qilingan kalitdan foydalaning.

## cidata diskini yaratish

To'g'ri belgiga ega har qanday fayl tizimi ishlaydi. Kichkina ISO — eng oson yo'li:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Keyin uni Omarchy ISO bilan birga VM ga ulang. Mana to'liq Proxmox misoli:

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

Yuklash tartibida disk ataylab birinchi o'rinda ko'rsatilgan: bo'sh disk birinchi yuklanishda ISO ga o'tib ketadi va o'rnatilgan tizim undan keyin har doim diskdan yuklanadi.

## Yuklanishda disk paroli

Har bir o'rnatish shifrlangan, shuning uchun nazoratsiz o'rnatishlar to'liq nazoratsiz emas: kimdir baribir har bir yuklanishda disk parolini kiritishi kerak.

- Oldida hech kim bo'lmasdan yuklanishi kerak bo'lgan mashina birinchi yuklanishidan keyin [Parolsiz kirish](49-security.md#passwordless-login) ni yoqishi mumkin.
- `defer-provisioning` bilan birinchi yuklanish sozlash uchun o'zini o'zi qulfdan chiqaradi va o'sha yerda tanlangan parol undan keyin diskni qulfdan chiqaradi.
