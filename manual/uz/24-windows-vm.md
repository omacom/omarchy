# Windows VM

Microsoft Office kabi sizga mutlaqo zarur bo'lgan Windows dasturi bo'lsa, Windows 11 ni to'g'ridan-to'g'ri Omarchy ish stolingizda virtual mashinada (VM) ishga tushirishingiz mumkin. U oddiy ilovalar uchun mo'ljallangan: GPU passthrough yo'q, shuning uchun u o'yinlar yoki videoni tahrirlash uchun mos kelmaydi. U x86_64 va aarch64 mashinalarida mavjud (aarch64 da Windows 11 on Arm ni o'rnatish, jumladan Omarchy o'rnatilgan Apple Silicon Mac lar ham).

## O'rnatish

Boshlashdan oldin ikkita narsani tekshiring:

- **Virtualizatsiya.** Mashinangizga Linux ga o'rnatilgan virtualizatsiya — KVM kerak, uni aksariyat mashinalar qo'llab-quvvatlaydi. x86_64 da u ba'zan BIOS da o'chirilgan bo'ladi; aarch64 da Linux hypervisor rejimiga (EL2) kirish imkoni bilan yuklanishi kerak. Agar KVM mavjud bo'lmasa, o'rnatuvchi sizga bu haqda xabar beradi.
- **Diskdagi joy.** Sizga Windows ga ajratganingizcha joy, ustiga obrazning o'zi uchun taxminan 10GB kerak bo'ladi.

Keyin:

1. Omarchy menyusidan _Install > Windows_ ni tanlang (`Super + Space`).
2. Qancha RAM, nechta CPU yadrosi va qancha disk ajratishingizni belgilang (64GB yoki undan ko'p — oqilona minimum).
3. Windows foydalanuvchi nomi va parolini tanlang. Ularni bo'sh qoldirsangiz, `docker` / `admin` olasiz.
4. Yuklab olishni kuting. 10-15 daqiqa — normal holat, va jarayonni brauzerda `http://127.0.0.1:8006` manzilida kuzatishingiz mumkin. Konsolni ochishdan oldin brauzer o'sha foydalanuvchi nomi va parolni so'raydi.

![Omarchy da oynada ishlayotgan, Outlook ochilgan Windows ish stoli](images/windows-vm.webp)

## Undan foydalanish

U o'rnatilgandan so'ng, Omarchy menyusidan _Windows_ ni ishga tushiring (`Super + Space`). Bu, agar VM allaqachon ishlamayotgan bo'lsa, uni ishga tushiradi va sizni RDP — Windows ning o'zining masofaviy ish stoli protokoli orqali to'liq ekranda unga ulaydi. Sovuq ishga tushishda unga 15-30 soniya bering.

Seans ovoz, mikrofoningiz va umumiy almashuv buferini qo'llab-quvvatlaydi, shu bois Linux bilan Windows o'rtasida matn nusxalash hech qanday muammosiz ishlaydi. Aniqlik oynangiz o'lchamiga moslashadi va Omarchy displey masshtabini ham o'tkazadi, shuning uchun HiDPI ekranda hammasi xiralashib ketmaydi.

Oynani yopsangiz, VM avtomatik ravishda o'chadi. Agar uni ishlab turgan holda qoldirishni afzal ko'rsangiz — aytaylik, ichkarida biror narsa ishlashda davom etyapti — uning o'rniga uni `omarchy windows vm launch --keep-alive` bilan ishga tushiring.

Qolgan boshqaruv elementlari ham o'sha buyruqda:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Fayllarni ulashish

Uy katalogingizdagi `~/Windows` katalogi avtomatik ravishda VM bilan ulashiladi. Fayllar Windows uchun ochiq bo'lishini istasangiz, ularni shu yerga qo'ying. VM ning o'z virtual diski `~/.windows` da joylashgan.

Windows fayl tizimingizdagi boshqa hech narsaga kira olmaydi, shuning uchun Windows tomonidagi har qanday zararli narsadan himoyalangansiz. Tarmog'ingizdagi hech narsa ham Windows ga kira olmaydi: uning portlari faqat localhost da javob beradi va 8006-portdagi veb-konsol Windows foydalanuvchi nomi va parolini so'raydi, shuning uchun boshqa mahalliy akkaunt VM ni boshqara olmaydi.

Ikkala papka ham sizga tegishli kataloglarga symlink bo'lishi mumkin, bu virtual diskni kattaroq diskda saqlamoqchi bo'lganingizda qulay. O'rnatuvchi bo'sh joyni `~/.windows` ni amalda saqlayotgan fayl tizimida o'lchaydi. Ikkalasini alohida kataloglar sifatida saqlang va birini ikkinchisining ichiga qo'ymang: olib tashlash disk katalogini bo'shatadi va ulashilganini saqlab qoladi, agar Omarchy ikkalasini bir-biridan ajrata olmasa, hech narsani olib tashlashdan bosh tortadi.

## Litsenziyalash

O'rnatiladigan versiya — Windows 11 Pro, faollashtirilmagan. Cheklangan funksiyalardan foydalanish uchun sizga o'zingizning litsenziya kalitingiz kerak bo'ladi.

Agar bu kompyuter Windows bilan yetkazilgan bo'lsa, OEM kalit Omarchy o'rnatilgandan keyin ham firmware da qoladi. Uni `omarchy windows key` bilan chop eting. Bu kalit ushbu mashinaga bog'langan. U shu apparatda qayta o'rnatilgan Windows ni faollashtiradi, lekin odatda VM ni faollashtirmaydi.

## Uni o'zgartirish yoki olib tashlash

Resurslar taqsimotini keyinroq o'zgartirish uchun terminalda `omarchy windows vm install` ni ishga tushiring, u sizning javoblaringiz asosida VM konfiguratsiyasini qayta yozadi.

VM ning Docker Compose fayli `/var/lib/omarchy/windows/docker-compose.yml` da joylashgan va root ga tegishli, shuning uchun sizning nomingizdan ishlayotgan jarayon uni qayta yoza olmaydi. Agar uni qo'lda tahrirlash kerak bo'lsa (masalan, USB qurilmani ulash uchun), uni `sudo` bilan tahrirlang va barcha imkoniyatlarni [Dockur Windows loyihasida](https://github.com/dockur/windows) ko'ring.

Hammasidan qutulish uchun Omarchy menyusidan _Remove > Windows_ ni ishlating. Bu `~/.windows` dagi VM diskini va Windows ichida o'rnatilgan hamma narsani o'chirib tashlaydi, shuning uchun kerakli hamma narsani avval VM dan nusxalab oling. Ulashilgan `~/Windows` papkangizga tegilmaydi.
