# Umumiy o‘zgartirishlar

Bular odamlar Omarchy tashqi ko‘rinishiga eng ko‘p kiritadigan kichik o‘zgartirishlardir. Konfiguratsiya fayllari qayerda joylashgani va ular qanday ishlashi haqida [konfiguratsiya fayllari](44-dotfiles.md) bo‘limiga qarang.

Ba’zida tizim yangilanishi konfiguratsiyani asl holatiga qaytarishga majbur bo‘ladi. Agar shunday bo‘lsa, o‘zgartirishlaringiz yo‘qolmaydi, balki asl fayl yonidagi `.bak.<timestamp>` fayliga joylashtiriladi.

Agar biror narsani buzib qo‘ysangiz, Omarchy menyusidagi (`Super + Space`) _Update > Config_ orqali alohida konfiguratsiyani tiklashingiz mumkin. Agar hammasini _haqiqatan ham_ buzib qo‘ysangiz, [standart sozlamalarga qaytarish](44-dotfiles.md#resetting-to-the-defaults) bo‘limiga qarang.

### Barcha tray belgilarini doim ochiq ko‘rsatish

Standart holatda Dropbox, 1Password yoki Steam kabi tray belgilari yuqori paneldagi tray kengaytirgich strelkasi orqasida yashiringan bo‘ladi va sichqonchani uning ustiga olib borsangiz, ular ochiladi. Agar ular doim ochiq turishini istasangiz, kengaytirgich strelkasini o‘ng tugma bilan bosib tray belgilarini boshqarish oynasini oching, keyin doim ko‘rinib turishini istagan belgilaringizni mahkamlang. Hech qachon ko‘rishni istamaydiganlaringizni ham yashirishingiz mumkin.

### Deraza burchaklarini yumaloqlash

Omarchy standart dizayni to‘rtburchak burchaklardan iborat, lekin buni biroz yumshatishni istasangiz, Omarchy menyusida _Appearance > Windows > Corners > Rounded_ ni tanlang yoki `omarchy hyprland corners rounded` buyrug‘ini ishga tushiring. _Theme_ mavzu ishlatadigan holatga qaytaradi.

O‘zingizga mos radiusni tanlash uchun _Theme_ holatida qoling (`omarchy hyprland corners theme`), chunki Rounded va Sharp sizning konfiguratsiyangizdan keyin yuklanadi va uni bekor qiladi. So‘ng `~/.config/hypr/looknfeel.lua` faylida rounding qismini izohdan chiqarib qo‘ying:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Deraza oralig‘larini olib tashlash

Noutbuk ekranlarida ba’zi odamlar deraza oralig‘lariga (hatto `Super + Shift + Space` bilan o‘chirib-yoqish mumkin bo‘lgan yuqori panelga ham) birorta pikselni ham sarflamaslikni afzal ko‘radi. Omarchy menyusidagi _Appearance > Windows > Gaps Off_ orqali yoki `Super + Shift + Backspace` bilan barcha oraliqlar va chekkalarni o‘chiring. Ularni qayta yoqmaguningizcha o‘chiq qoladi.

### Ko‘rishni osonlashtirish

Ekranni o‘qish qiyin bo‘lganda yoki u haddan tashqari gavjum bo‘lganda Omarchy’da bir nechta sozlama mavjud:

- **Butun ekranni kattalashtirish.** `Super + Ctrl + Z` kursor turgan joyni kattalashtiradi va siz harakatlanganingizda ko‘rinish kursor ortidan ergashadi. Ko‘proq kattalashtirish uchun uni yana bosing, butunlay orqaga qaytish uchun esa `Super + Ctrl + Alt + Z` ni bosing.
- **Hamma joyda kattaroq matn.** Yuqori paneldagi displey panelida matn o‘lchami sozlamasi bor; u boshqa hamma narsani kattalashtirmasdan, Omarchy’ning o‘z menyulari va panellaridagi, ilovalardagi va terminallardagi matnni masshtablaydi. `omarchy display text size 16` buni terminaldan bajaradi, `omarchy display text size reset` esa orqaga qaytaradi.
- **Hamma narsani kattalashtirish.** `Super + /` displey masshtabini bir pog‘ona oshiradi, `Super + Alt + /` esa uni pasaytiradi. [monitorlar](34-monitors.md) bo‘limiga qarang.
- **Harakat yo‘q.** Omarchy menyusidagi _Appearance > Animations Off_ animatsiyalarni, xiralashtirishni va soyalarni o‘chiradi.
- **Yaxlit derazalar.** _Appearance > Windows > Opacity > Opaque_ o‘qiyotgan narsangiz orqasida biror narsa ko‘rinib turishini to‘xtatadi.
- **Yozish o‘rniga diktovka qilish.** `Right Alt` ni bosib turing va gapiring. [diktovka](15-text-extraction-dictation.md) bo‘limiga qarang.

Omarchy ekran o‘qigich, ekran klaviaturasi yoki yopishqoq tugmalar bilan birga kelmaydi.
