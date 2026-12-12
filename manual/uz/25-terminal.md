# Terminal

Terminal — bu buyruqlar yozadigan joyingiz, va Omarchy'da undan ko‘p foydalanasiz. Yangisini `Super + Return` bilan ochasiz.

[Foot](https://codeberg.org/dnkl/foot) — Omarchy uchun standart terminal. U tez, yengil va hatto eski kompyuterlar bilan ham mos keladi. Biroq u o‘zining yorliqlari yoki bo‘linmalarini qo‘llab-quvvatlamaydi.

Agar [Tmux](#tmux)dan foydalansangiz, bunga e’tibor bermasligingiz mumkin, lekin foydalanmasangiz, Omarchy _Alacritty_, _Ghostty_ va _Kitty_ni ham variantlar sifatida to‘liq qo‘llab-quvvatlaydi. Omarchy menyusida _Install > Terminal_ ostida o‘zingizga ma’qulini tanlang. `Super + Return` avtomatik ravishda shu usulda o‘rnatgan terminalingizga ishora qiladi, va o‘rnatilgan terminallar o‘rtasida _Setup > Defaults > Terminal_ ostida almashishingiz mumkin.

## Tmux

Tmux bitta terminalni panellar va oynalarga (ya’ni yorliqlarga) bo‘ladi, va terminalni yopganingizdan keyin ham ularni sessiyada ishlayotgan holda saqlaydi. U terminalingizdan qat’i nazar bir xil ishlaydi, hatto masofaviy hostlarda ham, shuning uchun serverga SSH orqali kirayotganingizda ham xuddi shu yondashuvdan foydalanishingiz mumkin.

`Super + Alt + Return` yangi terminalda Tmuxni ochadi. Birinchi marta u Work nomli sessiyani boshlaydi. O‘sha terminalni yopish sessiyani tugatmaydi, va xuddi shu tezkor tugma sizni to‘g‘ridan-to‘g‘ri unga qaytaradi.

Ko‘pchilik Tmux tezkor tugmalari prefiks tugmasidan boshlanadi: `Ctrl + Space`ni bosing, qo‘yib yuboring, keyin keyingi tugmani bosing. Shunday qilib, `Ctrl + Space`, so‘ng `s` barcha faol sessiyalaringizni ko‘rsatadi.

Omarchy ergonomik jihatdan optimallashtirilgan Tmux konfiguratsiyasi bilan keladi, unda o‘rganish kerak bo‘lgan tezkor tugmalar ko‘p, shuning uchun [shpargalkani qo‘l ostida tuting](10-hotkeys.md#tmux) (`Super + Alt + K` uni ekranda ko‘rsatadi).

## Tmux joylashuv funksiyalari

Tmux dasturlashtiriladigan bo‘lgani uchun bitta buyruq butun bir joylashuvni qurishi mumkin. Omarchy keng tarqalgan dasturchi joylashuvlari uchun to‘rtta funksiya bilan keladi. Ularni Tmux sessiyasi ichida ishga tushiring. Qisqa ro‘yxat [shell funksiyalari](28-shell-functions.md#dev-layouts)da keltirilgan.

`tdl [agent]` chapda muharriringiz, o‘ngda tanlagan [AI agent](32-ai.md)ingiz (masalan, opencode uchun `c` yoki Claude uchun `cx` yoki OpenAI uchun `codex`), va pastda terminal bilan uch qismga bo‘lingan IDEga o‘xshash interfeysni boshlaydi.

Muharrir — bu `$EDITOR` ishora qiladigan narsadir, shuning uchun avval _Setup > Defaults > Editor_ ostida Neovim (yoki boshqa terminal muharriri)ni tanlang. Plain, yangi o‘rnatishlardagi standart muharrir, panel o‘rniga o‘z oynasida ochiladi.

Shunday qilib, `tdl c` shuni boshlaydi (yoki shunchaki `ic`):

![tdl joylashuvi: chapda muharrir, o‘ngda agent va past bo‘ylab terminal](images/tmux-tdl.webp)

Ikkinchi agentni ham `tdl c cx` (opencode + claude) bilan boshlashingiz mumkin (yoki shunchaki `icx`):

![O‘ngda ikkita agent ustma-ust joylashgan tdl joylashuvi](images/tmux-tdl2.webp)

Yana `tds` ham bor, u Neovim yuqori chapda, jonli diff kuzatuvchisi yuqori o‘ngda, terminal pastki chapda va opencode pastki o‘ngda bo‘lgan to‘rt qismli kvadratni boshlaydi. Unga _Install > CLI_dan Hunk va _Install > AI > CLI_dan OpenCode kerak bo‘ladi.

Shuningdek, bu joylashuv konfiguratsiyasini joriy katalogdagi har bir pastki katalog uchun `tdlm [agent]` yordamida boshlashingiz mumkin, keyin `Alt + 1/2/3/4/5/...` yordamida harakatlanasiz:

![Har bir loyiha papkasi uchun bitta tmux oynasi bilan tdlm joylashuvi](images/tmux-tdlm.webp)

Va nihoyat, `tsl [panes] [command]` yordamida agentlar galasini boshlashingiz mumkin. Shunday qilib, `tsl 4 c` sizga opencode agentlarining to‘rt qismli panjarasini beradi:

![To‘rtta agent panjara shaklida joylashgan tsl joylashuvi](images/tmux-tsl.webp)
