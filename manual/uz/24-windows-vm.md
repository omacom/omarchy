# Windows VM

Microsoft Office kabi sizga mutlaqo kerak bo'lgan Windows dasturi bo'lsa, Windows 11 ni to'g'ridan-to'g'ri Omarchy ish stolingizda virtual mashinada (VM) ishga tushirishingiz mumkin. U oddiy ilovalar uchun mo'ljallangan: GPU passthrough yo'q, shuning uchun u o'yinlar yoki videoni tahrirlash uchun mos emas. U faqat x86_64 mashinalarida mavjud.

## O'rnatish

Boshlashdan oldin ikkita narsani tekshiring:

- **Virtualizatsiya.** Mashinangizga KVM, ya'ni Linuxga o'rnatilgan virtualizatsiya kerak, uni aksariyat mashinalar qo'llab-quvvatlaydi. U ba'zan BIOSda o'chirilgan bo'ladi va agar shunday bo'lsa, o'rnatuvchi sizga bu haqda xabar beradi.
- **Diskdagi joy.** Sizga Windowsga ajratadigan joyingiz, ortiqcha tasvirning o'zi uchun taxminan 10GB kerak bo'ladi.

Keyin:

1. Omarchy menyusidan _Install > Windows_ ni tanlang (`Super + Space`).
2. Qancha RAM, nechta CPU yadrosi va qancha disk ajratishni javob bering (64GB yoki undan ko'pi — oqilona eng kam miqdor).
3. Windows foydalanuvchi nomi va parolini tanlang. Ularni bo'sh qoldirsangiz, `docker` / `admin` ni olasiz.
4. Yuklab olishni kuting. 10-15 daqiqa — bu normal holat va jarayonni brauzerda `http://127.0.0.1:8006` manzilida kuzatishingiz mumkin. Konsolni ochishdan oldin brauzer o'sha foydalanuvchi nomi va parolni so'raydi.

![Omarchyda oynada ishlayotgan, Outlook ochilgan Windows ish stoli](images/windows-vm.webp)

## Undan foydalanish

U o'rnatilgandan so'ng, Omarchy menyusidan _Windows_ ni ishga tushiring (`Super + Space`). Bu, agar VM allaqachon ishlamayotgan bo'lsa, uni ishga tushiradi va sizni Windowsning o'zining masofaviy ish stoli protokoli — RDP orqali to'liq ekranda unga ulaydi. Sovuq ishga tushirishda unga 15-30 soniya bering.

Seans ovoz, mikrofoningiz va umumiy almashish buferini olib o'tadi, shuning uchun Linux va Windows o'rtasida matnni nusxalash shunchaki ishlaydi. O'lcham oynangizga mos keladi va Omarchy displey masshtabingizni o'tkazib yuboradi, shuning uchun HiDPI ekranda u xira chalkashlik bo'lmaydi.

Oynani yopganingizda, VM avtomatik ravishda o'chadi. Agar uni ishlayotgan holda qoldirishni afzal ko'rsangiz, aytaylik, unda biror narsa ishlab turgan bo'lsa, o'rniga uni `omarchy windows vm launch --keep-alive` bilan ishga tushiring.

Qolgan boshqaruv elementlari o'sha buyruqda joylashgan:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Fayllarni ulashish

Uy katalogingizdagi `~/Windows` katalogi avtomatik ravishda VM bilan ulashiladi. Fayllarni Windows uchun ochiq bo'lishini istasangiz, ularni o'sha yerga qo'ying. VMning o'z virtual diski `~/.windows` da joylashgan.

Windows fayl tizimingizdagi boshqa hech narsaga kira olmaydi, shuning uchun Windows tomonidagi har qanday yomon narsadan xavfsizsiz. Tarmog'ingizdagi hech narsa ham Windowsga kira olmaydi: uning portlari faqat localhostda javob beradi va 8006-portdagi veb-konsol Windows foydalanuvchi nomi va parolini so'raydi, shuning uchun boshqa mahalliy hisob VMni boshqara olmaydi.

Ikkala papka ham sizga tegishli kataloglarga symlink bo'lishi mumkin, bu virtual diskni kattaroq diskda bo'lishini istaganingizda qulay. O'rnatuvchi `~/.windows` ni amalda saqlaydigan fayl tizimidagi bo'sh joyni o'lchaydi. Ikkovini alohida kataloglar sifatida saqlang va birini ikkinchisining ichiga qo'ymang: olib tashlash disk katalogini bo'shatadi va ulashilganini saqlab qoladi va Omarchy, agar ikkovini bir-biridan ajrata olmasa, hech narsani olib tashlashdan bosh tortadi.

## Litsenziyalash

O'rnatilgan versiya — Windows 11 Pro, faollashtirilmagan. Cheklangan funksiyalardan foydalanish uchun sizga o'zingizning litsenziya kalitingiz kerak bo'ladi.

Agar bu kompyuter Windows bilan yetkazib berilgan bo'lsa, OEM kaliti Omarchy o'rnatilgandan keyin ham firmwareda qoladi. Uni `omarchy windows key` bilan chop eting. Bu kalit ushbu mashinaga bog'langan. U ushbu uskunada qayta o'rnatilgan Windowsni faollashtiradi, lekin odatda VMni faollashtirmaydi.

## Uni o'zgartirish yoki olib tashlash

Resurslar taqsimotini keyinroq o'zgartirish uchun terminalda `omarchy windows vm install` ni ishga tushiring, u sizning javoblaringiz asosida VM konfiguratsiyasini qayta yozadi.

VMning Docker Compose fayli `/var/lib/omarchy/windows/docker-compose.yml` da joylashgan va rootga tegishli, shuning uchun siz sifatida ishlayotgan jarayon uni qayta yoza olmaydi. Agar uni qo'lda tahrirlashingiz kerak bo'lsa (masalan, USB qurilmasini ulash uchun), uni `sudo` bilan tahrirlang va barcha variantlarni [Dockur Windows loyihasi](https://github.com/dockur/windows)da ko'ring.

Butun narsadan qutulish uchun Omarchy menyusidan _Remove > Windows_ dan foydalaning. Bu `~/.windows` dagi VM diskini va Windows ichida o'rnatilgan barcha narsani o'chirib tashlaydi, shuning uchun avval VMdan kerakli narsalaringizni nusxalab oling. Ulashilgan `~/Windows` papkangizga tegilmaydi.
