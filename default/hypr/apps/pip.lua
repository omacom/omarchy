-- Picture-in-picture overlays.
-- Browsers title the overlay in their UI language, so match every translation they ship:
-- Chromium's IDS_PICTURE_IN_PICTURE_TITLE_TEXT and Firefox's pictureinpicture-player-title.
-- Each is an exact title, so a browser window that merely shows one of them stays untouched.
local pip_titles = {
  "Picture.?in.?[Pp]icture",
  "Aslaɣ n uvidyu", -- kab
  "Attēls attēlā", -- lv
  "Attēls-attēlā", -- lv
  "Beeld-in-Beeld", -- af
  "Bideoa beste leiho batean", -- eu
  "Bild im Bild", -- de
  "Bild-i-bild", -- sv, sv-SE
  "Bild-im-Bild", -- de
  "Bilde i bilde", -- no
  "Bilde-i-bilde", -- nb-NO, nn-NO
  "Billede-i-billede", -- da
  "Dealbh am broinn deilbh", -- gd
  "Ecrã no ecrã", -- pt-PT
  "Figurë brenda figurës", -- sq
  "Gambar dalam gambar", -- ms
  "Gambar-dalam-Gambar", -- id
  "Görüntü içinde görüntü", -- tr
  "Hình trong hình", -- vi
  "Imachen sobre imachen", -- an
  "Imagen en imagen", -- es
  "Imagine în imagine", -- ro
  "Imagine-in-imagine", -- ia
  "Imatge sobre imatge", -- ca, ca-valencia
  "Imaxe en imaxe", -- gl
  "Imaxe sobre imaxe", -- ast
  "Immàgine-subra-immàgine", -- sc
  "Incrustation d'image", -- fr-CA
  "Incrustation vidéo", -- fr
  "Inkrustita video", -- eo
  "Integreret billede", -- da
  "Isithombe-esithombeni", -- zu
  "Kuva kuvassa", -- fi
  "Kép a képben", -- hu
  "Llun mewn llun", -- cy
  "Llun-mewn-Llun", -- cy
  "Maletg-en-maletg", -- rm
  "Mmàggini-nnâ-Mmàggini", -- scn
  "Mode\u{00A0}PIP \\(Picture-in-Picture\\)", -- fr
  "Mynd í mynd", -- is
  "Mynd-í-mynd", -- is
  "Obraz v obraze", -- cs, sk
  "Obraz v\u{00A0}obraze", -- cs, sk
  "Obraz w\u{00A0}obrazie", -- pl
  "Pantaila txiki gainjarria", -- eu
  "Pantalla en pantalla", -- es-419
  "Pantalla superposta", -- gl
  "Pencere içinde pencere", -- tr
  "Picha ndani ya picha", -- sw
  "Pictiúr i bPictiúr", -- ga-IE
  "Pictur-in-Pictur", -- sco
  "Pilt pildis", -- et
  "Pilt-pildis", -- et
  "PIP 모드", -- ko
  "Prent-in-prent", -- af
  "Sa ni'io' Riña sa ni'io'", -- trs
  "Scherm-in-scherm", -- nl
  "Skeudenn-ouzh-skeudenn", -- br
  "Slika u slici", -- bs, hr, sr-Latn
  "Slika v sliki", -- sl
  "Slika-u-slici", -- bs, hr
  "Tasvir ustida tasvir", -- uz
  "Vaizdas vaizde", -- lt
  "Vaizdas-vaizde", -- lt
  "Vatzib'al", -- ixl
  "Vidèo incrustada", -- oc
  "Vídeo em janela flutuante", -- pt-PT
  "Wobraz-we-wobrazu", -- dsb, hsb
  "Ôbroz w ôbrazie", -- szl
  "Şəkil içində şəkil", -- az
  "Şəkildə-Şəkil", -- az
  "Εικόνα εντός εικόνας", -- el
  "Выява ў выяве", -- be
  "Відарыс у відарысе", -- be
  "Дэлгэцэн доторх дэлгэц", -- mn
  "Зображення в зображенні", -- uk
  "Картина в картината", -- bg
  "Картинка в картинке", -- ru
  "Картинка в картинці", -- uk
  "Расм-дар-расм", -- tg
  "Слика во слика", -- mk
  "Слика у слици", -- sr
  "Суреттегі сурет", -- kk
  "Сүрөт ичиндеги сүрөт", -- ky
  "Նկար նկարի մեջ", -- hy
  "Նկարը նկարում", -- hy-AM
  "Նկար֊նկարում", -- hye
  "תמונה בתוך תמונה", -- he, iw
  "تصویر در تصویر", -- fa
  "تصویر میں تصویر", -- ur
  "تصویر وِچ تصویر", -- skr
  "تصویردرتصویر", -- fa
  "شؽوات من شؽوات", -- bqi
  "فديو معترِض", -- ar
  "نافذة ضمن النافذة", -- ar
  "وێنە-لەناو-وێنە", -- ckb
  "चित्रात-चित्र", -- mr
  "पिक्चर में पिक्चर", -- hi
  "पिक्चर-इन-पिक्चर", -- hi-IN, mr
  "सावगारि-गेजेरौ-सावगारि", -- brx
  "চিত্ৰৰ ভিতৰত চিত্ৰ", -- as
  "ছবির মধ্যে ছবি", -- bn
  "ছবির-মধ্যে-ছবি", -- bn
  "ছবিৰ-ওপৰত-ছবি", -- as
  "ਤਸਵੀਰ-ਚ-ਤਸਵੀਰ", -- pa-IN
  "ਤਸਵੀਰ-ਵਿੱਚ-ਤਸਵੀਰ", -- pa
  "ચિત્રમાં ચિત્ર", -- gu
  "ଛବି ମଧ୍ୟରେ ଛବି", -- or
  "பிக்ச்சர்-இன்-பிக்ச்சர்", -- ta
  "చిత్రంలో చిత్రం", -- te
  "ಚಿತ್ರದಲ್ಲಿ ಚಿತ್ರ", -- kn
  "ചിത്രത്തിനുള്ളിലെ ചിത്രം", -- ml
  "ചിത്രത്തിൽ ചിത്രം", -- ml
  "පින්තූරය-තුළ-පින්තූරය", -- si
  "රූපයෙන් රූපයට", -- si
  "การแสดงภาพซ้อนภาพ", -- th
  "ภาพซ้อนภาพ", -- th
  "ສະແດງຜົນຊ້ອນກັນ", -- lo
  "နှစ်ခုထပ်၍ကြည့်ခြင်း", -- my
  "ရုပ်ပုံ -ထဲမှ- ရုပ်ပုံ", -- my
  "გამოსახულება გამოსახულებაში", -- ka
  "ეკრანი-ეკრანში", -- ka
  "በሥዕል ውስጥ ሥዕል", -- am
  "រូបក្នុងរូប\u{200B}", -- km
  "ᱪᱤᱛᱟᱹᱨᱼᱵᱷᱤᱛᱨᱤᱼᱪᱤᱛᱟᱹᱨ", -- sat
  "ピクチャー イン ピクチャー", -- ja
  "ピクチャーインピクチャー", -- ja, ja-JP-mac
  "子母畫面", -- zh-TW
  "画中画", -- zh-CN
  "畫中畫", -- zh-HK
  "화면 속 화면", -- ko
}
-- Chromium web apps can have the same title as the overlay.
o.window({
  initial_class = "negative:^chrome-.*",
  title = "^(" .. table.concat(pip_titles, "|") .. ")$",
}, { tag = "+pip" })
o.window({ tag = "pip" }, {
  float = true,
  pin = true,
  size = { 600, 338 },
  keep_aspect_ratio = true,
  border_size = 0,
  move = { "(monitor_w-window_w-40)", "(monitor_h*0.04)" },
})

-- Google Meet PiP uses the meeting title instead of "Picture-in-Picture".
o.window({ tag = "chromium-based-browser", title = "^Meet - .+" }, {
  float = true,
  pin = true,
  size = { 600, 338 },
  keep_aspect_ratio = true,
  border_size = 0,
  move = { "(monitor_w-window_w-40)", "(monitor_h-window_h-40)" },
})

-- Discord pop-outs (a user tile or a screenshare) map as "Discord Popout" and
-- are renamed to the user or stream right after, so match the initial title.
-- Hyprland matches these regexes in full, hence the trailing wildcard. The main
-- window's initial title is its URL, so it stays tiled.
o.window({ class = "^chrome-discord\\.com.*$", initial_title = "^Discord Popout.*$" }, { tag = "+pip" })
