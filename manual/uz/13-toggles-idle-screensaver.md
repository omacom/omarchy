# Almashtirgichlar, Bo‘sh turish va Ekran saqlagichi

Kundalik o‘zgartirib turadigan narsalaringizning ko‘pi aslida sozlama emas. Bu bir soatga yoqib, keyin yana o‘chirib qo‘yadigan rejim: kech ishlayotganingizda tungi yorug‘lik, taqdimot qilayotganingizda bezovta qilinmasin rejimi, nimadir tomosha qilayotganingizda uyg‘oq qolish. Omarchy ularni almashtirgichlar deb ataydi va ularning barchasi bir xil ishlaydi — tezkor tugma, menyu bandi va buyruq, barchasi bitta almashtirgichni bosadi.

### Almashtirgichlar menyusi

`Super + Ctrl + O` to‘g‘ridan-to‘g‘ri _Trigger > Toggle_ ni ochadi, yoki u yerga Omarchy menyusi (`Super + Space`) orqali ham borishingiz mumkin. O‘sha ro‘yxatdagi hamma narsa holat qayerda saqlanishi haqida o‘ylamasdan turib almashtirib qo‘yishingiz mumkin bo‘lgan almashtirgichdir. Ish stoli qanday ko‘rinishini boshqaradigan almashtirgichlar uning yonida, _Appearance_ ostida joylashgan.

Terminaldan xuddi shu almashtirgichlar `omarchy toggle <thing>` ko‘rinishida bo‘ladi. Butun guruhni ko‘rish uchun `omarchy toggle` ni o‘zini ishga tushiring.

| Almashtirgich | Tezkor tugma | Buyruq |
| ------ | ------ | ------- |
| Tungi yorug‘lik | — | `omarchy toggle nightlight` |
| Bildirishnomalarni jim qilish | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uyg‘oq qolish (bo‘sh turganda qulflanmaydi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Nosozlik yozuvini olish | — | `omarchy toggle crash-capture` |
| Ekran saqlagich | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) mavzu sinxronizatsiyasi | — | `omarchy toggle theme sync` |
| Menyu paneli | `Super + Shift + Space` | `omarchy toggle bar` |
| To‘liq ekranli ish stoli (panel yo‘q, bo‘shliqlar yo‘q) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsiyalar, xiralashtirish va soyalar | — | `omarchy toggle animations` |
| Sensorli panel | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Sensorli ekran | — | `omarchy device touchscreen` |
| To‘xtatib turish | — | `omarchy toggle suspend` |
| Gibrid GPU | — | `omarchy device gpu hybrid` |

Sensorli panel, sensorli ekran va gibrid GPU almashtirgichlari Toggle ostida emas, _Trigger > Hardware_ (`Super + Ctrl + H`) ostida joylashgan, chunki ular faqat sizda chindan ham o‘sha qurilma bo‘lgandagina ko‘rinadi. Sensorli panel va sensorli ekran almashtirgichlari Hyprland qayta yuklanishidan keyin ham saqlanib qoladi — o‘chirilgan qurilmaning nomi kichik holat fayliga saqlanadi, Hyprland ishga tushganda uni o‘qib, qurilmani yana o‘chiradi.

_Appearance_ menyu paneli va animatsiyalarni, shuningdek `omarchy toggle` buyruqlari bo‘lmasa ham xuddi shunday ishlaydigan bir nechta narsani o‘z ichiga oladi: paneldagi batareya foizi, standart ish maydoni joylashuvi va _Windows_ ostida oyna bo‘shliqlari (`Super + Shift + Backspace`) hamda 1 oynali kvadrat tomonlar nisbati (`Super + Ctrl + Backspace`).

Hyprland chizish uchun GPU topa olmasa va buning o‘rniga CPU da render qilsa (llvmpipe), masalan GPU si hali qo‘llab-quvvatlanmaydigan Mac larda, aksariyat virtual mashinalarda yoki grafika drayveri yuklana olmaganda, Omarchy o‘sha sessiya uchun animatsiyalar, xiralashtirish va soyalarni o‘chiradi va bu haqda sizga bir marta bildirishnoma bilan xabar beradi. _Appearance > Animations On_ ularni qaytaradi va Omarchy buni keyingi sessiyalar uchun ham eslab qoladi.

Bularning aksariyati shunchaki `~/.local/state/omarchy/toggles/` ostidagi bayroq faylidir. Agar skriptda ulardan biriga qarab shart tekshirmoqchi bo‘lsangiz, `omarchy-toggle-enabled` sizni fayl qidirishga majbur qilmasdan chiqish kodini beradi:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Bayroqlar o‘chiq holatga qarab nomlangan — `screensaver-off`, `suspend-off`, `bar-off` — shuning uchun ularning mavjudligi funksiya o‘chirilganini bildiradi.

### Paneldagi indikatorlar

Rejim yoqilgan bo‘lsa, yuqori panelning o‘rtasida, soat yonida kichik belgi paydo bo‘ladi. Bu indikatorlar vidjeti bo‘lib, u ekran yozuvi, kutilayotgan eslatmalar, tungi yorug‘lik, bezovta qilinmasin rejimi va uyg‘oq qolishni, shuningdek parolsiz sudo yoki parolsiz kirish yoqilgan bo‘lsa yoki kimdir masofaviy sessiyaga ulangan bo‘lsa, ogohlantirishlarni olib yuradi.

Faol bo‘lmagan indikatorlar yashirin bo‘ladi. Sichqonchani faol indikatorlarning yoniga, yashirinlari turishi kerak bo‘lgan joyga olib boring, shunda ular xira holda paydo bo‘ladi va tezkor tugmasini bilmasdan turib birini bosib yoqishingiz mumkin bo‘ladi. Faol indikatorni bosish uni yana o‘chiradi. Agar ularning barchasini doim ko‘rib turishni istasangiz, `~/.config/omarchy/shell.json` faylidagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` qilib qo‘ying — panel vidjetlari qanday sozlanishini bilish uchun [yuqori panel](05-the-top-bar.md) ga qarang.

### Tungi yorug‘lik

Tungi yorug‘lik ekranni 4000K gacha ilitadi, uni yana almashtirish esa 6500K ga qaytaradi. Uni almashtirgichlar menyusidan (`Super + Ctrl + O`) yoki `omarchy toggle nightlight` bilan almashtiring. U hyprsunset tomonidan boshqariladi, almashtirgich agar u allaqachon ishlamayotgan bo‘lsa, uni siz uchun ishga tushiradi.

Standart holatda hyprsunset ekraningizga umuman hech narsa qilmaydi. `~/.config/hypr/hyprsunset.conf` aynan displey siz iliqlik so‘ramaguningizcha tegilmasdan qolishi uchun identity profili bilan yetkaziladi. Agar uning soatga qarab almashishini istasangiz, uni vaqt profili bilan almashtiring:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Keyin `~/.config/hypr/autostart.lua` ga `o.launch_on_start("hyprsunset")` ni qo‘shib, hyprsunset ni kirishda ishga tushiring. Almashtirgich ishlatadigan 4000K/6500K juftligi qat’iy belgilangan, shuning uchun boshqa harorat istasangiz, konfiguratsiya fayliga borishingiz kerak bo‘ladi.

### Bezovta qilinmasin

`Super + Ctrl + Alt + ,` bildirishnomalarni jim qiladi. U yoqilgan paytda hech qanday qalqib chiquvchi xabarlar chiqmaydi va ustidan chiziq tortilgan qo‘ng‘iroq indikatori ish stoli nima uchun jim bo‘lib qolganini eslatish uchun panelda turadi.

Lekin hech narsa yo‘qolmaydi. Jim qilingan bildirishnomalar ushlab turiladi: oxirgi bir nechtasini `Super + Shift + Alt + ,` bilan ekranga qaytaring. Qolganini bilish uchun [bildirishnomalar](10-notices.md) ga qarang.

Uch xil xabar baribir o‘tib ketadi: siz hozirgina qilgan ishingiz uchun Omarchy ning o‘z tasdiqlash xabarlari (“Mavzu o‘zgardi”, “Skrinshot saqlandi”), buyruq satridan yuborilgan muhim ogohlantirishlar va tasdiqlash kodlari. Sizning oldingizga chiqib olish uchun hamma narsani muhim deb belgilaydigan chat ilovalari bunga kirmaydi.

### Bo‘sh turish

Omarchy qobig‘i bo‘sh turish xatti-harakatini boshqaradi va vaqtlar `~/.config/omarchy/shell.json` dagi yuqori darajali `idle` blokidir:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ikkala raqam ham siz bo‘sh qola boshlagan paytdan boshlab sanaladigan soniyalar — bir-biridan emas. Shuning uchun standart qiymatlar bilan ekran saqlagich ikki yarim daqiqadan keyin chiqadi va qulflash ekrani ekran saqlagich ishlagan-ishlamaganidan qat’i nazar besh daqiqada egallaydi. Faylni saqlang va qobiq yangi vaqtlarni darhol qabul qiladi.

Agar qulflash muddati kelmasdan ekran saqlagichni yopib yuborsangiz, bu faollik hisoblanadi va kutilayotgan qulflash bekor qilinadi. Mashinangizga bir qarab qo‘yganingiz uchun qulflanib qolmaysiz.

Bo‘sh turganda qulflashni butunlay to‘xtatish uchun `Super + Ctrl + I` — yoki `omarchy toggle idle` — uyg‘oq qolishni yoqadi va panelda kofe chashkasi indikatori paydo bo‘ladi. Uzoq taqdimotdan yoki tomosha qilmoqchi bo‘lgan yig‘ish jarayonidan oldin bosiladigan tugma shu. Normal holatga qaytish uchun uni yana bosing. Agar skriptdan kerak bo‘lsa, `omarchy toggle idle status` joriy holatni JSON ko‘rinishida chop etadi.

Bu uyqu haqida emas, qulflash va ekran saqlagich haqida. To‘xtatib turish va gibernatsiyaning o‘z sozlamalari [tizim uyqusi](36-system-sleep.md) da bor.

### Ekran saqlagich

Omarchy ekran saqlagichi tasodifiy matn effektlari orqali ishlaydigan ASCII tasviri bo‘lib, har bir monitor uchun bittadan nusxada ishlaydi. Har qanday tugma yoki sichqoncha harakati undan chiqadi.

Uni talab bo‘yicha _System > Screensaver_ (`Super + Esc`) dan ishga tushirishingiz mumkin, bu bo‘sh turish ekran saqlagichini o‘chirib qo‘ygan bo‘lsangiz ham uni majburan chiqaradi. Standart holatda unga hech qanday tezkor tugma biriktirilmagan.

Agar ishlashdan to‘g‘ridan-to‘g‘ri qulflangan holatga o‘tishni istasangiz, bo‘sh turish ekran saqlagichini o‘chiradigan narsa `omarchy toggle screensaver` dir. Har qanday tugma, bosish, aylantirish yoki sichqoncha harakati uni yopadi.

U chizadigan logotipni _Appearance > Branding > Screensaver_ ostida o‘zgartirishingiz mumkin. png yoki svg yuklang va Omarchy uni ASCII ga aylantiradi. [brendlash](41-branding.md) ga qarang.

### Qulflash ekrani

`Super + Ctrl + L` mashinani qulflaydi. Bu Omarchy qobig‘idan qulflash ekranini ishga tushiradi, displeyni qoraytiradi, parolingizni noto‘g‘ri alifboda yozmasligingiz uchun klaviatura joylashuvingizni birinchisiga qaytaradi va — agar u ishlayotgan bo‘lsa — chiqishda 1Password ni qulflaydi.

Qulflash ekrani parolni qabul qiladi va barmoq izini o‘rnatganingizdan keyin uni ham qabul qiladi. Bu va autentifikatsiyaning boshqa usullari [apparat autentifikatsiyasi](37-hardware-authentication.md) da yoritilgan.
