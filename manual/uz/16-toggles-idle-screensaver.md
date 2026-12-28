# Almashtirgichlar, bekor turish va ekran saqlagichi

Kundalik o'zgartiradigan narsalaringizning ko'pi aslida sozlama emas. Bu bir soatga yoqib, keyin yana o'chirib qo'yadigan rejim: kech ishlayotganingizda tungi yorug'lik, taqdimot qilayotganingizda bezovta qilmaslik, biror narsani tomosha qilayotganingizda uyg'oq turish. Omarchy bularni almashtirgichlar deb ataydi va ularning barchasi bir xil ishlaydi: tezkor tugma, menyu bandi va buyruq — uchalasi ham bitta almashtirgichga borib taqaladi.

Bu bobda siz uzoqlashganingizda nima sodir bo'lishi ham yoritiladi: ekran saqlagichi, bekor turganda qulflash va qulf ekrani.

### Almashtirgichlar menyusi

`Super + Ctrl + O` to'g'ridan-to'g'ri _Trigger > Toggle_ ni ochadi yoki u yerga Omarchy menyusidan (`Super + Space`) ham borishingiz mumkin. Ish stolining qanday ko'rinishiga oid almashtirgichlar uning yonida, _Appearance_ ostida joylashgan.

Terminaldan xuddi shu almashtirgichlar `omarchy toggle <thing>` ko'rinishida bo'ladi. Butun guruhni ko'rish uchun `omarchy toggle` ni o'zini ishga tushiring.

| Almashtirgich | Tezkor tugma | Buyruq |
| ------ | ------ | ------- |
| Tungi yorug'lik | — | `omarchy toggle nightlight` |
| Bildirishnomalarni jim qilish | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uyg'oq turish (bekor turganda qulflanmaydi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Qulashni yozib olish | — | `omarchy toggle crash-capture` |
| Ekran saqlagichi | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) mavzusini sinxronlash | — | `omarchy toggle theme sync` |
| Yuqori panel | `Super + Shift + Space` | `omarchy toggle bar` |
| To'liq ekranli ish stoli (panel yo'q, bo'shliqlar yo'q) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsiyalar, xiralashtirish va soyalar | — | `omarchy toggle animations` |
| Sensor panel | `Touchpad Toggle` tugmasi | `omarchy device touchpad` |
| Sensorli ekran | — | `omarchy device touchscreen` |
| To'xtatib turish | — | `omarchy toggle suspend` |
| Gibrid GPU | — | `omarchy device gpu hybrid` |

Sensor panel, sensorli ekran va gibrid GPU almashtirgichlari Toggle ostida emas, _Trigger > Hardware_ (`Super + Ctrl + H`) ostida joylashgan, chunki ular faqat sizda chindan ham o'sha uskuna bo'lgandagina ko'rinadi. O'chirib qo'ygan sensor panelingiz yoki sensorli ekraningiz qayta ishga tushirilgandan keyin ham o'chirilgan holatda qoladi.

_Appearance_ da yuqori panel (_Menu Bar_ ostida) va animatsiyalar, shuningdek `omarchy toggle` buyruqlari bo'lmasa ham xuddi shunday ishlaydigan bir nechta narsa bor: yuqori paneldagi batareya foizi, standart ish maydoni tartibi va _Windows_ ostida oyna bo'shliqlari (`Super + Shift + Backspace`) hamda 1 oynali kvadrat nisbat (`Super + Ctrl + Backspace`).

Ish stolida chizish uchun GPU bo'lmasa va buning o'rniga CPU da chizishga to'g'ri kelsa — masalan, GPU si hali qo'llab-quvvatlanmaydigan Mac larda, aksariyat virtual mashinalarda yoki grafik drayver yuklana olmaganda — Omarchy o'sha sessiya uchun animatsiyalar, xiralashtirish va soyalarni o'chirib qo'yadi va bu haqda sizga bir marta bildirishnoma bilan xabar beradi. _Appearance > Animations On_ ularni qaytarib olib keladi va Omarchy buni keyingi sessiyalar uchun ham eslab qoladi.

Skriptdan almashtirgichni tekshirish uchun chiqish kodi bilan javob beradigan `omarchy toggle enabled` dan foydalaning:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Aksariyat almashtirgichlar `~/.local/state/omarchy/toggles/` ostidagi bayroq faylidir. Bayroqlar o'chirilgan holat nomi bilan ataladi (`screensaver-off`, `suspend-off`, `bar-off`), shuning uchun ularning mavjudligi funksiya o'chirilganini anglatadi.

### Yuqori paneldagi indikatorlar

Rejim yoqilgan bo'lsa, yuqori panelning o'rtasida, soat yonida kichik glif paydo bo'ladi. Rejimni yana o'chirish uchun uni bosing. Har biri nimani anglatishi va ularni qanday qilib doim ko'rinadigan qilish haqida [indikatorlar](09-the-top-bar.md#indicators) ga qarang.

### Tungi yorug'lik

Tungi yorug'lik ekranni 4000K gacha isitadi va uni yana almashtirish 6500K ga qaytaradi. Uni almashtirgichlar menyusidan (`Super + Ctrl + O`) yoki `omarchy toggle nightlight` bilan o'zgartiring. Uni hyprsunset deb ataladigan dastur boshqaradi; agar u allaqachon ishlamayotgan bo'lsa, almashtirgich uni siz uchun ishga tushiradi.

Standart holatda, siz iliqlikni so'ramaguningizcha ekranga tegilmaydi. Agar uning soat bo'yicha almashishini afzal ko'rsangiz, _Setup > Config > Hyprsunset_ ni oching va profilni vaqt profili bilan almashtiring:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Keyin `~/.config/hypr/autostart.lua` ga `o.launch_on_start("hyprsunset")` ni qo'shib, tizimga kirishda hyprsunset ni ishga tushiring. Almashtirgich ishlatadigan 4000K/6500K juftligi qat'iy belgilangan, shuning uchun boshqa haroratni istasangiz ham _Setup > Config > Hyprsunset_ ga borasiz.

### Bezovta qilmaslik

`Super + Ctrl + Alt + ,` bildirishnomalarni jim qiladi va u yoqilgan paytda yuqori panelda ustidan chiziq tortilgan qo'ng'iroq indikatori turadi. Hech narsa yo'qolmaydi: jim qilingan bildirishnomalar ushlab turiladi va `Super + Shift + Alt + ,` oxirgi bir nechtasini ekranga qaytaradi. Nimalar baribir o'tib ketishi haqida [bildirishnomalarni jim qilish](12-notices.md#silencing-notifications) ga qarang.

### Bekor turish

Mashinadan foydalanishni to'xtatganingizda, ekran saqlagichi ikki yarim daqiqadan keyin ishga tushadi va ekran besh daqiqadan keyin qulflanadi. Vaqtlar `~/.config/omarchy/shell.json` dagi yuqori darajali `idle` blokidir:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ikkala raqam ham siz bekor turishni boshlagan paytingizdan boshlab sanaladigan soniyalar, bir-biridan emas. Shuning uchun standart holatda qulf ekrani ekran saqlagichi ishlagan-ishlamaganidan qat'i nazar, besh daqiqada o'rnini egallaydi. Faylni saqlang va shell yangi vaqtlarni darhol qabul qiladi.

Agar qulf muddati tugashidan oldin ekran saqlagichini yopsangiz, bu faollik deb hisoblanadi va kutilayotgan qulf bekor qilinadi. Mashinangizga bir qarab qo'yganingiz uchun qulflanib qolmaysiz.

Bekor turganda qulflashni butunlay to'xtatish uchun `Super + Ctrl + I` (yoki `omarchy toggle idle`) uyg'oq turishni yoqadi va yuqori panelda qahva chashkasi indikatori paydo bo'ladi. Uzun taqdimotdan yoki kuzatib turmoqchi bo'lgan yig'ishdan oldin bosiladigan tugma aynan shu. Normal holatga qaytish uchun uni yana bosing. Agar skriptdan kerak bo'lsa, `omarchy toggle idle status` joriy holatni JSON sifatida chop etadi.

Bu quvvat haqida emas, qulflash va ekran saqlagichi haqida. To'xtatib turish va uyqu rejimining o'z sozlamalari [tizim uyqusi](37-system-sleep.md) da bor.

### Ekran saqlagichi

Omarchy ekran saqlagichi tasodifiy matn effektlari orqali ishlaydigan ASCII san'at bo'lib, har bir monitor uchun bittadan nusxa ishlaydi. Har qanday tugma, bosish, aylantirish yoki sichqoncha harakati uni yopadi.

Uni _System > Screensaver_ dan talab bo'yicha ishga tushirishingiz mumkin (`Super + Esc` System menyusini ochadi); bu, bekor turgandagi ekran saqlagichini o'chirib qo'ygan bo'lsangiz ham, uni majburan chiqaradi. Standart holatda uning o'z tezkor tugmasi yo'q.

Agar ishlashdan to'g'ridan-to'g'ri qulflangan holatga o'tishni afzal ko'rsangiz, bekor turgandagi ekran saqlagichini o'chiradigan narsa `omarchy toggle screensaver` dir.

U chizadigan logotipni _Appearance > Branding > Screensaver_ ostida o'zgartirish sizning qo'lingizda. png yoki svg yuklang va Omarchy uni ASCII ga aylantiradi. [brending](42-branding.md) ga qarang.

Anavi Terminal Effects deb ataladi va u standart hisoblanadi, lekin yagonasi emas. Mavzuingiz ranglarida yorug'lik tomon suzib borayotgan shaffof meduzalar uchun _Appearance > Screensaver_ ostida _Medusa_ ni tanlang. Birini tanlash uni darhol ko'rsatadi.

Ro'yxat ostidagi _Install_ git repozitoriyidan bitta qo'shadi (`omarchy screensaver install <url>`) va o'zingiznikilardan bir nechtasi bo'lgach, _Update_ va _Remove_ paydo bo'ladi. Yoki agentingizga noldan bittasini yasating: uchadigan tosterlar, yulduzlar maydoni yoki mehr bilan eslaydigan boshqa narsangizni so'rang va omarchy-make-screensaver mahorati u yerdan davom ettiradi. Boshqa birov yasagan ekran saqlagichi, [plagin](46-shell-plugins.md) kabi, mashinangizda ishlaydigan koddir, shuning uchun ishonadigan odamlaringizdan o'rnating. Chizish uchun GPU si yo'q mashinada, aksariyat virtual mashinalar kabi, Omarchy nima tanlaganingizdan qat'i nazar Terminal Effects ni ko'rsatadi.

### Qulf ekrani

`Super + Ctrl + L` mashinani qulflaydi. Bu Omarchy shell idan qulf ekranini ishga tushiradi, displeyni qoraytiradi, parolingizni noto'g'ri alifboda yozib qo'ymasligingiz uchun klaviatura tartibini birinchisiga qaytaradi va, agar ishlayotgan bo'lsa, chiqishda 1Password ni qulflaydi.

Qulf ekrani parolni qabul qiladi va barmoq izini o'rnatgan bo'lsangiz, uni ham qabul qiladi. Bu va autentifikatsiyaning boshqa usullari [uskuna autentifikatsiyasi](38-hardware-authentication.md) da yoritilgan.

`omarchy lock screen layout` uning qanday ko'rinishini tanlaydi: faqat parol maydoni uchun `field`, uning ustida katta soat uchun `clock`, burchakda kichik soat uchun `corner` yoki diskingiz qulfini ochadigan xuddi o'sha ekran uchun `splash`. `omarchy lock screen blur off` fon rasmini o'tkir qoldiradi va `omarchy-shell lock preview` qulflamasdan natijani ko'rsatadi. Ba'zi mavzular o'z qulf ekranini olib keladi va keyingi mavzuga o'tganingizda sizniki qaytib keladi.
