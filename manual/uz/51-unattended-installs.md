# Ishtiroksiz o'rnatishlar

Omarchy ISO o'zini klaviatura oldida hech kim o'tirmasa ham o'rnata oladi. Agar o'rnatuvchi uning konfiguratsiya fayllarini saqlaydigan `cidata` yorlig'iga ega ikkinchi drayvni topsa, u ularni nusxalab oladi, sozlash ustasini butunlay o'tkazib yuboradi va tayyor tizimga o'zi qayta yuklanadi. Maxsus ISO yig'masi ham, qo'shimcha yuklash menyusi bandi ham kerak emas — bunday drayv ulanmagan bo'lsa, hech narsa o'zgarmaydi va siz oddiy ustani olasiz.

Bu Omarchy'ni bir martalik ishlab chiqish muhitlari uchun ajoyib baza image'iga aylantiradi: Proxmox'da yoki Packer bilan VM yarating, uni yuklang, u qayta ishga tushganda disk parolini bir marta kiriting, SSH orqali kiring. `cidata` — bu cloud-init `NoCloud` yorlig'i, shuning uchun barcha keng tarqalgan virtualizatsiya vositalari bunday drayvni qanday ulashni allaqachon biladi.

## Konfiguratsiya fayllari

Fayllar aynan o'rnatuvchining o'z ustasi yozadigan narsalardir, shuning uchun boshlang'ich to'plamni olishning eng oson yo'li — bitta interaktiv o'rnatishni bajarish (masalan, VM'da) va u `/root`'ga yozgan narsalarni nusxalash:

| Fayl | Majburiy | Maqsadi |
|------|----------|---------|
| `user_configuration.json` | Ha | Disk, xost nomi, vaqt mintaqasi, klaviatura |
| `user_credentials.json` | Ha | Foydalanuvchi nomi va parol xeshi, hamda LUKS parol iborasi |
| `authorized_keys` | Yo'q | SSH ochiq kalitlari, har bir qatorda bittadan |
| `tailscale_authkey` | Yo'q | Birinchi yuklanishda tailnet'ingizga qo'shilish uchun Tailscale auth kaliti |

`user_credentials.json` uchun parol xeshini `openssl passwd -6 "yourpassword"` bilan yarating.

git commit'lari uchun ism va email o'rnatishning bir qismi emas. Mashina ishga tushgach, ularni bir marta belgilang, masalan SSH orqali, `omarchy setup git --name "Jane Doe" --email jane@example.com` bilan.

Shuningdek, `user_credentials.json` o'rniga `defer-provisioning` nomli bo'sh faylni ham tashlab qo'yishingiz mumkin. Bu siz interaktiv tarzda ishga tushirishingiz mumkin bo'lgan o'sha [boshqa egasi uchun tayyorlash o'rnatishi](02-getting-started.md)ni ishga tushiradi: mashina hech qanday shaxsiy ma'lumotlarsiz o'rnatiladi, va uni birinchi bo'lib yuklagan kishi o'z klaviaturasini tanlaydi va o'z foydalanuvchisini yaratadi. Bu image yaratish stendlari uchun rejim bo'lib, bunda drayv umuman hech kimning hisob ma'lumotlarini saqlamasligi kerak.

## SSH kirish

`authorized_keys` mavjud bo'lsa, o'rnatish kalitlarni foydalanuvchining `~/.ssh/authorized_keys` sifatida sozlaydi, `sshd`'ni yoqadi va u uchun firewall'ni ochadi. (Standart Omarchy o'rnatishi openssh'ni xizmati o'chirilgan va porti yopiq holda yetkazib beradi, shuning uchun ishtiroksiz o'rnatilgan mashinaga aks holda umuman kirib bo'lmasdi.) O'rnatish faqat sizning kalitlaringizni qo'shadi — u SSH daemon'ining boshqa autentifikatsiya sozlamalaridan hech birini yumshatmaydi.

`tailscale_authkey` mavjud bo'lsa, mashina buning o'rniga birinchi yuklanishda tailnet'ingizga qo'shiladi: Tailscale ISO'ning birga keladigan paketlaridan o'rnatiladi, firewall tailnet interfeysiga ruxsat beradi, va fon vazifasi mashinada haqiqatan ham tarmoq paydo bo'lishi bilanoq qo'shilishni ishga tushiradi, muvaffaqiyatga erishguncha qayta urinib turadi. Bitta drayv image'i ko'plab mashinalarga xizmat qilishi uchun qayta ishlatiladigan, oldindan avtorizatsiya qilingan kalitdan foydalaning.

## cidata drayvini yaratish

To'g'ri yorliqqa ega har qanday fayl tizimi ishlayveradi. Kichkina ISO — eng oson yo'l:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Keyin uni Omarchy ISO bilan birga VM'ga ulang. Mana to'liq Proxmox misoli:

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

Yuklash tartibida disk ataylab birinchi o'rinda ko'rsatilgan: bo'sh disk birinchi yuklanishda o'tkazib yuborilib ISO'dan yuklanadi, o'rnatilgan tizim esa shundan keyin har doim diskdan yuklanadi.

## Ikkita ogohlantirish

Har bir o'rnatish shifrlangan, shuning uchun ishtiroksiz o'rnatishlar to'liq ishtiroksiz emas — kimdir baribir har bir yuklanishda LUKS parol iborasini kiritishi kerak. Hech kim bo'lmagan joyda yuklanishi kerak bo'lgan mashina birinchi yuklanishidan keyin [Parolsiz kirish](48-security.md#passwordless-login)ni yoqishi mumkin. `defer-provisioning` bilan birinchi yuklanish sozlash uchun o'zini o'zi qulfdan chiqaradi, va o'sha yerda tanlangan parol shundan keyin drayvni qulfdan chiqaradi.

Parol iborasi `user_credentials.json`'ning yuqori darajasida `encryption_password` sifatida joylashadi — archinstall uni o'sha yerdan o'qiydi, `user_configuration.json`'dagi `disk_encryption` blokidan emas — shuning uchun cidata drayviga u aslida bo'lgan sirdek munosabatda bo'ling. Parol iborasisiz, agar provisioning kechiktirilmagan bo'lsa, o'rnatish diskka tegishidan oldin to'xtaydi.
