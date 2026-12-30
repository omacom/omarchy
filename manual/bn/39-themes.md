# থিম

একটি থিম একবারে পুরো সিস্টেমের রঙ আর ব্যাকগ্রাউন্ড ঠিক করে দেয়। Omarchy-র সঙ্গে ত্রিশটি সুন্দর থিম আসে। Omarchy মেনুতে (`Super + Space`) _চেহারা > থিম > বেছে নিন_ দিয়ে আপনি এগুলোর মধ্যে থেকে বেছে নিতে পারেন, কিংবা `Super + Ctrl + T` দিয়ে সরাসরি থিম নির্বাচকে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge বা Brave), আর পুরো Omarchy শেলের স্টাইল বদলে দেয়: উপরের বার, মেনু, নোটিফিকেশন, ভলিউম আর ব্রাইটনেসের পপআপ, এবং লক স্ক্রিন। Obsidian-এর জন্য, অ্যাপের ভিতরে _চেহারা > থিম_ দিয়ে আপনাকে নিজে Omarchy থিমটি বেছে নিতে হবে।

থিমগুলোর সঙ্গে একগুচ্ছ ব্যাকগ্রাউন্ড ছবি থাকে, যেগুলোর মধ্যে থেকে `Super + Ctrl + W` দিয়ে বেছে নিতে পারেন। নিজের ছবি যোগ করার জন্য [ব্যাকগ্রাউন্ড](40-backgrounds.md) দেখুন।

_Vintage Machines_ শেষের দিকে নিজের আলাদা একটি কার্ড। `Enter` চাপলে এটি খুলবে এবং সেখান থেকে _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ আর _Omac OS X_ বেছে নিতে পারবেন, যেগুলো পুরো ডেস্কটপকে আরেকটি কম্পিউটারে বদলে দেয়, নিজস্ব আইকন, পয়েন্টার, টাইটেলবার, বার, স্ক্রিনসেভার আর লক স্ক্রিনসহ। `Escape` চাপলে ফিরে যাবেন।

শেষ কার্ড, _আরও থিম_, [themes.omarchy.org](https://themes.omarchy.org)-এ কমিউনিটির বানানো থিমগুলো খোলে। খুঁজতে টাইপ করুন, আর বেছে নেওয়া থিমটি ইনস্টল করে তাতে বদলে যেতে `Enter` চাপুন। _চেহারা > থিম > হালনাগাদ_ দিয়ে সেগুলোর নতুন সংস্করণ পাবেন। আপনি [নিজের থিমও বানাতে পারেন](43-making-your-own-theme.md)।

### মাউস কার্সর

_চেহারা > কার্সর > বেছে নিন_ খুলে আপনার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখুন। **Kite**, ডিফল্টটি, এতে একটি ভাঁজ করা পয়েন্টার আর একটি ঘূর্ণায়মান রিং আছে। **Arcade** ধাপে ধাপে কাটা ধার আর একটি পিক্সেল বালিঘড়ি জুড়ে দেয় Arcade আইকনের সঙ্গে। **Monolith** গম্ভীরটি: লেজহীন একটি ওয়েজ, সোজা ধার আর সব জায়গায় কঠিন কোণ, আর অপেক্ষার জন্য ব্লকের একটি রিং। থিম বদলালে তিনটিই আপনার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নিন।

আপনি নিজে ইনস্টল করা কার্সর থিম, কোনো প্যাকেজ থেকে কিংবা `~/.local/share/icons`-এ, একই পিকারে নিজস্ব প্রিভিউসহ দেখা যাবে। সেগুলো নিজেদের রঙই ধরে রাখে।

আপনি `omarchy cursors list`, `omarchy cursors current` আর `omarchy cursors set Kite` চালাতেও পারেন। _চেহারা > কার্সর > ইনস্টল_-এর অধীনে একটি Git রিপোজিটরি থেকে একটি সেট ইনস্টল করুন কিংবা `omarchy cursors install <git-url>` দিয়ে করুন। কোনোটি সরাতে, _চেহারা > কার্সর > সরান_ কিংবা `omarchy cursors remove <name>` ব্যবহার করুন। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। যদি কোনো উইন্ডোতে এখনও আগের পয়েন্টার দেখায়, লঞ্চার থেকে অ্যাপটি বন্ধ করে আবার খুলুন। Qt, Electron, XWayland আর Flatpak অ্যাপগুলো স্টার্টআপে লোড করা কার্সরটিই ধরে রাখতে পারে। আগে থেকে খোলা একটি টার্মিনাল তার আগের পছন্দটি তার চাইল্ডদের কাছে পৌঁছে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার আর ডকের আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গে সেগুলোও বদলে যায়। এগুলো একটি আইকন সেট থেকে আসে, যা আপনি _চেহারা > আইকন > বেছে নিন_-এর অধীনে থিমের থেকে আলাদাভাবে বেছে নেন, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে একটি থিম বেছে নেন:

- _Papercraft_ ডিফল্ট: ইনস্টল করা সবকিছু, একই স্টাইলে আঁকা। Chrome, HEY, কিংবা YouTube-এর মতো লোগো দিয়ে পরিচিত অ্যাপগুলো তাদের আকার ধরে রাখে আর থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, যেমন একটি পুরোনো গেম কনসোল আঁকত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়ে দেখায়।

#### আইকন সেট ইনস্টল করা আর বানানো

অন্য কারও বানানো একটি আইকন সেট আপনি _চেহারা > আইকন > ইনস্টল_ দিয়ে (কিংবা `omarchy icons install <git url>`) ইনস্টল করতে পারেন, আর _চেহারা > আইকন > সরান_-এর অধীনে আবার সরাতেও পারেন। _চেহারা > আইকন > হালনাগাদ_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজেরটি বানাতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখুন, প্রতি অ্যাপে একটি ফাইল, অ্যাপের `.desktop` ফাইলের (তার লঞ্চার এন্ট্রি) `Icon=` লাইনের নাম অনুসারে নাম দিয়ে:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: যেখানে একটি রঙ যাবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` কিংবা `{{ icon_orange }}` লিখুন।
- আপনার সেটটি পিকারে দেখাতে একটি `preview.png` যোগ করুন। একটি ছাড়া, Omarchy আপনার আইকন থেকে একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/`-এ ডিফল্ট সেটটি শুরু করার জন্য একটি ভালো জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখুন।

### বুট আর লগইন

কম্পিউটার চালু হওয়ার সময় যে স্ক্রিন আপনার ড্রাইভের পাসওয়ার্ড চায়, আর লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। প্রতিবার থিম বদলালে, সেগুলো তার ব্যাকগ্রাউন্ড, টেক্সট, অ্যাকসেন্ট আর লাল রঙ গ্রহণ করে, আর থাকলে Omarchy লোগোর জায়গায় তার নিজের ছবি নেয়, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। একটি থিমে শাটডাউন স্ক্রিনের জন্য একটি ছবিও থাকতে পারে। Apple Silicon Mac-গুলোতে, ড্রাইভ পাসওয়ার্ডের স্ক্রিন থিম যাই হোক Omarchy-র ডিফল্ট চেহারাই ধরে রাখে।

![তিনটি থিমে ড্রাইভ পাসওয়ার্ডের স্ক্রিন, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো আর পাসওয়ার্ড ক্ষেত্র](images/themes-login.webp)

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
