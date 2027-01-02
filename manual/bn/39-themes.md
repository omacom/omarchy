# থিম

একটি থিম একসাথে পুরো সিস্টেমের রঙ ও ব্যাকগ্রাউন্ড ঠিক করে দেয়। Omarchy-র সঙ্গে ত্রিশটি সুন্দর থিম আসে। Omarchy মেনুতে (`Super + Space`) _Appearance > Theme > Choose_ দিয়ে আপনি এগুলোর মধ্যে থেকে বেছে নিতে পারেন, অথবা `Super + Ctrl + T` দিয়ে সরাসরি থিম নির্বাচকে চলে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge বা Brave) এবং পুরো Omarchy শেলকে স্টাইল করে: টপ বার, মেনু, নোটিফিকেশন, ভলিউম ও ব্রাইটনেস পপআপ এবং লক স্ক্রিন। Obsidian-এর জন্য, অ্যাপের ভিতরে _Appearance > Themes_ দিয়ে আপনাকে নিজে হাতে Omarchy থিমটি নির্বাচন করতে হবে।

থিমের সঙ্গে একগুচ্ছ ব্যাকগ্রাউন্ড ছবি থাকে, যেগুলোর মধ্যে থেকে `Super + Ctrl + W` দিয়ে বেছে নিতে পারেন। নিজের ব্যাকগ্রাউন্ড যোগ করার জন্য [ব্যাকগ্রাউন্ড](40-backgrounds.md) দেখুন।

_Vintage Machines_ শেষের দিকে নিজের আলাদা একটি কার্ড। `Enter` চাপলে এটি খুলবে এবং সেখান থেকে _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ ও _Omarchy XP_ বেছে নিতে পারবেন, যেগুলো পুরো ডেস্কটপকে অন্য একটি কম্পিউটারে বদলে দেয়, নিজস্ব আইকন, পয়েন্টার, টাইটেলবার, বার, স্ক্রিনসেভার ও লক স্ক্রিনসহ। `Escape` চাপলে ফিরে যাওয়া যায়।

শেষ কার্ডটি, _More themes_, [themes.omarchy.org](https://themes.omarchy.org)-এ কমিউনিটির তৈরি থিমগুলো খোলে। খুঁজতে টাইপ করুন, এবং যেটি বেছেছেন সেটি ইনস্টল করে তাতে স্যুইচ করতে `Enter` চাপুন। _Appearance > Theme > Update_ দিলে এগুলোর সবচেয়ে নতুন সংস্করণ পাওয়া যায়। আপনি [নিজের থিমও তৈরি করতে পারেন](43-making-your-own-theme.md)।

### মাউস কার্সর

আপনার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _Appearance > Cursors > Choose_ খুলুন। **Kite**, যা ডিফল্ট, তাতে আছে ভাঁজ করা একটি পয়েন্টার ও ঘূর্ণায়মান একটি রিং। **Arcade**-এ Arcade আইকনগুলোর সঙ্গে আছে ধাপে ধাপে কাটা কিনারা ও একটি পিক্সেল বালিঘড়ি। **Monolith** হলো গম্ভীরটি: লেজহীন একটি কীলক, সর্বত্র সোজা কিনারা ও শক্ত কোণ, এবং অপেক্ষার জন্য ব্লকের একটি রিং। আপনি থিম বদলালে তিনটিই আপনার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নিন।

আপনি নিজে ইনস্টল করা কার্সর থিমগুলো, কোনো প্যাকেজ থেকে বা `~/.local/share/icons`-এ রাখা হলে, একই পিকারে নিজস্ব প্রিভিউসহ দেখা যাবে। সেগুলো নিজস্ব রঙই ধরে রাখে।

আপনি `omarchy cursors list`, `omarchy cursors current` ও `omarchy cursors set Kite`-ও চালাতে পারেন। _Appearance > Cursors > Install_ দিয়ে বা `omarchy cursors install <git-url>` দিয়ে একটি Git রিপোজিটরি থেকে একটি সেট ইনস্টল করুন। একটি সরাতে, _Appearance > Cursors > Remove_ বা `omarchy cursors remove <name>` ব্যবহার করুন। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। কোনো উইন্ডোতে তখনও আগের পয়েন্টার দেখালে, অ্যাপটি বন্ধ করে লঞ্চার থেকে আবার খুলুন। Qt, Electron, XWayland ও Flatpak অ্যাপ শুরু হওয়ার সময় লোড করা কার্সরই ধরে রাখতে পারে। আগে থেকে খোলা কোনো টার্মিনাল তার চাইল্ডদের কাছে আগের পছন্দই পৌঁছে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার ও ডকের আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গে সঙ্গে সেগুলোও বদলায়। এগুলো আসে একটি আইকন সেট থেকে, যেটি আপনি থিম থেকে আলাদাভাবে _Appearance > Icons > Choose_-এর অধীনে বেছে নেন, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে আপনি একটি থিম বেছে নেন:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল করা অবস্থায় যা যা আসে, সবই একই স্টাইলে আঁকা। Chrome, HEY বা YouTube-এর মতো লোগো দিয়ে পরিচিত অ্যাপগুলো তাদের আকৃতি ধরে রাখে এবং থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, যেমনটা কোনো পুরোনো গেম কনসোল করত।
- _Cutout_ সেগুলোকে কাগজের কিনারাসহ গাঢ় হাতে-কাটা প্রিন্ট হিসেবে আঁকে। _Bound_-এর সঙ্গে এই সেটটিই আসে।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়েই দেখায়।

#### আইকন সেট ইনস্টল করা ও তৈরি করা

অন্য কারো তৈরি একটি আইকন সেট আপনি _Appearance > Icons > Install_ দিয়ে (বা `omarchy icons install <git url>` দিয়ে) ইনস্টল করতে পারেন, এবং _Appearance > Icons > Remove_-এর অধীনে আবার সরিয়েও দিতে পারেন। _Appearance > Icons > Update_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজের সেট তৈরি করতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখুন, প্রতি অ্যাপের জন্য একটি করে ফাইল, যার নাম হবে অ্যাপের `.desktop` ফাইলের (এর লঞ্চার এন্ট্রি) `Icon=` লাইনের নাম অনুযায়ী:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: যেখানে একটি রঙ বসবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` বা `{{ icon_orange }}` লিখুন।
- পিকারে আপনার সেট দেখাতে একটি `preview.png` যোগ করুন। সেটি না থাকলে, Omarchy আপনার আইকনগুলো থেকে একটি প্রিভিউ এঁকে নেয়।

`/usr/share/omarchy/icons/papercraft/`-এ থাকা ডিফল্ট সেটটি শুরু করার জন্য ভালো জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখুন।

### বুট ও লগইন

কম্পিউটার চালু হওয়ার সময় যে স্ক্রিনটি আপনার ড্রাইভের পাসওয়ার্ড চায়, এবং লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। প্রতিবার আপনি থিম বদলালে, সেগুলো তার ব্যাকগ্রাউন্ড, টেক্সট, অ্যাকসেন্ট ও লাল রঙ গ্রহণ করে, এবং থিমের নিজস্ব ছবি থাকলে Omarchy লোগোর জায়গায় সেটি বসে, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। একটি থিমের শাটডাউন স্ক্রিনের জন্যও ছবি থাকতে পারে। Apple Silicon Mac-এ, থিম যাই হোক না কেন, ড্রাইভ পাসওয়ার্ড স্ক্রিনটি Omarchy-র ডিফল্ট রূপই ধরে রাখে।

![তিনটি থিমে ড্রাইভ পাসওয়ার্ড স্ক্রিন, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো ও পাসওয়ার্ড ফিল্ড](images/themes-login.webp)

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
