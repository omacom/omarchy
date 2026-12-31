# থিম

একটি থিম একবারে পুরো সিস্টেমের রঙ আর ব্যাকগ্রাউন্ড ঠিক করে দেয়। Omarchy-র সঙ্গে ত্রিশটি সুন্দর থিম আসে। আপনি Omarchy মেনুতে (`Super + Space`) _Appearance > Theme > Choose_ দিয়ে সেগুলোর মধ্য থেকে বেছে নিতে পারেন, বা `Super + Ctrl + T` দিয়ে সরাসরি থিম নির্বাচকে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge বা Brave) আর পুরো Omarchy শেলকে সাজায়: উপরের বার, মেনু, বিজ্ঞপ্তি, ভলিউম আর উজ্জ্বলতার পপআপ, আর লক স্ক্রিন। Obsidian-এর ক্ষেত্রে, অ্যাপের ভিতরে _Appearance > Themes_ দিয়ে আপনাকে নিজে Omarchy থিমটি বেছে নিতে হবে।

থিমগুলোর সঙ্গে একগুচ্ছ ব্যাকগ্রাউন্ড ছবি থাকে, যেগুলোর মধ্য থেকে আপনি `Super + Ctrl + W` দিয়ে বেছে নিতে পারেন। নিজের ছবি যোগ করার জন্য [ব্যাকগ্রাউন্ড](40-backgrounds.md) দেখুন।

_Vintage Machines_ হল শেষের দিকে নিজের আলাদা একটি কার্ড। `Enter` চেপে এটি খুলুন আর _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ আর _Omac OS X_ থেকে বেছে নিন, যেগুলো পুরো ডেস্কটপকে অন্য একটি কম্পিউটারে বদলে দেয়, তাদের নিজস্ব আইকন, পয়েন্টার, টাইটেলবার, বার, স্ক্রিনসেভার আর লক স্ক্রিনসহ। `Escape` দিলে ফিরে যাওয়া যায়।

শেষ কার্ডটি, _More themes_, [themes.omarchy.org](https://themes.omarchy.org)-এ সম্প্রদায়ের তৈরি থিমগুলো খোলে। খুঁজতে টাইপ করুন, আর যেটি বেছেছেন সেটি ইনস্টল করে তাতে স্যুইচ করতে `Enter` চাপুন। _Appearance > Theme > Update_ সেগুলোর নতুন সংস্করণ নিয়ে আসে। আপনি [নিজের থিমও তৈরি করতে পারেন](43-making-your-own-theme.md)।

### মাউস কার্সর

আপনার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _Appearance > Cursors > Choose_ খুলুন। **Kite**, ডিফল্টটি, এতে আছে একটি ভাঁজ করা পয়েন্টার আর একটি ঘূর্ণায়মান রিং। **Arcade**-এ ধাপে ধাপে কাটা কিনারা আর একটি পিক্সেল বালিঘড়ি আছে Arcade আইকনগুলোর সঙ্গে। **Monolith** হল গম্ভীরটি: লেজ ছাড়া একটি কীলক, সোজা কিনারা আর সর্বত্র কঠিন কোণ, আর অপেক্ষার জন্য ব্লকের একটি রিং। আপনি থিম বদলালে তিনটিই আপনার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নিন।

আপনি নিজে ইনস্টল করা কার্সর থিম, কোনো প্যাকেজ থেকে বা `~/.local/share/icons`-এ, একই পিকারে তাদের নিজস্ব প্রিভিউসহ দেখা যায়। সেগুলো নিজেদের রঙই ধরে রাখে।

আপনি `omarchy cursors list`, `omarchy cursors current` আর `omarchy cursors set Kite`-ও চালাতে পারেন। _Appearance > Cursors > Install_-এর অধীনে বা `omarchy cursors install <git-url>` দিয়ে একটি Git রিপোজিটরি থেকে একটি সেট ইনস্টল করুন। একটি সরাতে _Appearance > Cursors > Remove_ বা `omarchy cursors remove <name>` ব্যবহার করুন। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। কোনো উইন্ডোতে এখনও আগের পয়েন্টার দেখালে, লঞ্চার থেকে অ্যাপটি বন্ধ করে আবার খুলুন। Qt, Electron, XWayland আর Flatpak অ্যাপগুলো স্টার্টআপে লোড করা কার্সরটিই ধরে রাখতে পারে। আগে থেকে খোলা কোনো টার্মিনাল তার চাইল্ডদের কাছে আগের পছন্দটি পৌঁছে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার আর ডকের আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গে সেগুলোও বদলায়। সেগুলো আসে একটি আইকন সেট থেকে, যা আপনি থিম থেকে আলাদাভাবে _Appearance > Icons > Choose_-এর অধীনে প্রতিটি সেটের প্রিভিউ থেকে বেছে নেন, ঠিক যেভাবে একটি থিম বেছে নেন:

- _Papercraft_ হল ডিফল্ট: ইনস্টল হয়ে আসা সবকিছু, একই স্টাইলে আঁকা। Chrome, HEY বা YouTube-এর মতো লোগো দিয়ে চেনা অ্যাপগুলো তাদের আকৃতি ধরে রাখে আর থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, পুরোনো গেম কনসোল যেমন করত।
- _Cutout_ সেগুলোকে কাগজের কিনারাসহ গাঢ়, হাতে কাটা ছাপা হিসেবে আঁকে। _Bound_-এর সঙ্গে এই সেটটিই আসে।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়েই দেখায়।

#### আইকন সেট ইনস্টল করা আর তৈরি করা

অন্য কারও তৈরি একটি আইকন সেট আপনি _Appearance > Icons > Install_ দিয়ে (বা `omarchy icons install <git url>` দিয়ে) ইনস্টল করতে পারেন, আর _Appearance > Icons > Remove_-এর অধীনে আবার সরিয়েও দিতে পারেন। _Appearance > Icons > Update_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজে তৈরি করতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখুন, প্রতি অ্যাপের জন্য একটি করে ফাইল, অ্যাপের `.desktop` ফাইলের (তার লঞ্চার এন্ট্রি) `Icon=` লাইন অনুযায়ী নাম দিয়ে:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: রঙ যেখানে যাবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` বা `{{ icon_orange }}` লিখুন।
- পিকারে আপনার সেট দেখাতে একটি `preview.png` যোগ করুন। সেটি না থাকলে, Omarchy আপনার আইকনগুলো থেকেই একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/`-এ থাকা ডিফল্ট সেটটি শুরু করার জন্য একটি ভালো জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখুন।

### বুট আর লগইন

কম্পিউটার চালু হলে যে স্ক্রিনটি আপনার ড্রাইভের পাসওয়ার্ড চায়, আর লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। আপনি যতবার থিম বদলান, সেগুলো তার ব্যাকগ্রাউন্ড, টেক্সট, অ্যাকসেন্ট আর লাল রঙ গ্রহণ করে, আর থাকলে Omarchy লোগোর জায়গায় তার নিজের ছবিও নেয়, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। একটি থিমের শাটডাউন স্ক্রিনের জন্য একটি ছবিও থাকতে পারে। Apple Silicon Mac-গুলোতে, থিম যাই হোক, ড্রাইভ পাসওয়ার্ড স্ক্রিন Omarchy-র ডিফল্ট চেহারাই ধরে রাখে।

![তিনটি থিমে ড্রাইভ পাসওয়ার্ড স্ক্রিন, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো আর পাসওয়ার্ড ফিল্ড](images/themes-login.webp)

### থিমগুলো

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
