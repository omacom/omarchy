# Tez-tez qilinadigan o'zgartirishlar

Bular odamlar Omarchy tashqi ko'rinishiga eng ko'p kiritadigan kichik o'zgartirishlardir. Konfiguratsiya fayllari qayerda joylashgani va ular qanday ishlashi haqida [konfiguratsiya fayllari](44-dotfiles.md) sahifasiga qarang.

Ba'zan tizim yangilanishi konfiguratsiyani asl holatiga qaytarishga majbur bo'ladi. Agar shunday bo'lsa, o'zgartirishlaringiz yo'qolmaydi, balki asl fayl yonidagi `.bak.<timestamp>` fayliga joylashtiriladi.

Agar biror narsani buzib qo'ysangiz, alohida konfiguratsiyani Omarchy menyusidagi (`Super + Space`) _Update > Config_ orqali tiklashingiz mumkin. Agar hammasini _haqiqatan ham_ buzib qo'ysangiz, [standart sozlamalarga qaytarish](44-dotfiles.md#resetting-to-the-defaults) sahifasiga qarang.

### Barcha tray piktogrammalarini doim ko'rsatish

Standart holatda Dropbox, 1Password yoki Steam kabi tray piktogrammalari yuqori paneldagi tray kengaytiruvchi strelkasi orqasida yashiringan bo'ladi; kursorni uning ustiga olib borsangiz, ular ochiladi. Agar ular doim ochiq turishini istasangiz, kengaytiruvchi strelkani sichqonchaning o'ng tugmasi bilan bosib tray piktogrammalari boshqaruvchisini oching, keyin doim ko'rinib turishini istagan piktogrammalaringizni mahkamlang. Hech qachon ko'rishni istamaydiganlaringizni ham yashirishingiz mumkin.

### Yumaloq oyna burchaklari

Omarchy standart dizayni kvadrat burchaklardan iborat, lekin buni biroz yumshatishni istasangiz, Omarchy menyusida _Appearance > Windows > Window Corners > Rounded Corners_ ni tanlang yoki `omarchy hyprland corners rounded` buyrug'ini ishga tushiring. _Theme Corners_ mavzu ishlatadigan variantga qaytaradi.

O'zingiz radius tanlash uchun _Theme Corners_ (`omarchy hyprland corners theme`) holatida qoling, chunki Rounded va Sharp sizning konfiguratsiyangizdan keyin yuklanadi va uni bekor qiladi. Keyin `~/.config/hypr/looknfeel.lua` faylida rounding ni izohdan chiqaring:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Oyna oraliqlarini olib tashlash

Noutbuk ekranlarida ba'zi odamlar oyna oraliqlariga (hatto `Super + Shift + Space` bilan o'chirib-yoqish mumkin bo'lgan yuqori panelga ham) birorta ham piksel sarflashni istamaydi. Barcha oraliqlar va chegaralarni Omarchy menyusidagi _Appearance > Windows > Window Gaps Off_ bilan yoki `Super + Shift + Backspace` bilan o'chiring. Ular siz qayta yoqmaguningizcha o'chirilgan holda qoladi.

### Ko'rishni osonlashtirish

Ekranni o'qish qiyin bo'lganda yoki u haddan tashqari gavjum bo'lganda Omarchy da bir nechta sozlamalar mavjud:

- **Butun ekranni kattalashtirish.** `Super + Ctrl + Z` kursor turgan joyni kattalashtiradi va ko'rinish harakatlanishingiz bilan kursorni kuzatib boradi. Yana kattalashtirish uchun uni qayta bosing, butunlay orqaga qaytarish uchun esa `Super + Ctrl + Alt + Z` ni bosing.
- **Hamma joyda kattaroq matn.** Yuqori paneldagi displey panelida matn o'lchami sozlamasi bor; u qolgan hamma narsani kattalashtirmasdan turib, Omarchy ning o'z menyulari va panellaridagi, ilovalardagi va terminallardagi matnni masshtablaydi. `omarchy display text size 16` buni terminaldan bajaradi, `omarchy display text size reset` esa orqaga qaytaradi.
- **Hamma narsa kattaroq.** `Super + /` displey masshtabini oshiradi, `Super + Alt + /` esa kamaytiradi. [Monitorlar](34-monitors.md) sahifasiga qarang.
- **Harakat yo'q.** Omarchy menyusidagi _Appearance > Animations Off_ animatsiyalar, xiralashtirish va soyalarni o'chiradi.
- **Yaxlit oynalar.** _Appearance > Windows > Window Opacity > Opaque Windows_ siz o'qiyotgan narsa orqasida biror narsa ko'rinib turishini to'xtatadi.
- **Yozish o'rniga diktovka.** `Right Alt` ni bosib turing va gapiring. [Diktovka](15-text-extraction-dictation.md) sahifasiga qarang.

Omarchy ekran o'qigichi, ekran klaviaturasi yoki yopishqoq tugmalar bilan birga kelmaydi.
