# থিম

একটি থিম একসাথে পুরো সিস্টেমের রঙ আর ব্যাকগ্রাউন্ড ঠিক করে দেয়। Omarchy-র সঙ্গে ঊনত্রিশটি সুন্দর থিম আসে। Omarchy মেনুতে (`Super + Space`) _Appearance > Theme > Choose_ দিয়ে আপনি এগুলোর মধ্যে থেকে বেছে নিতে পারেন, অথবা `Super + Ctrl + T` ব্যবহার করে সরাসরি থিম সিলেক্টরে চলে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge বা Brave) এবং পুরো Omarchy শেলকে স্টাইল করে: টপ বার, মেনু, নোটিফিকেশন, ভলিউম ও ব্রাইটনেস পপআপ, আর লক স্ক্রিন। Obsidian-এর জন্য, অ্যাপের ভিতরে _Appearance > Themes_ দিয়ে আপনাকে নিজে হাতে Omarchy থিমটি বেছে নিতে হবে।

থিমগুলোর সঙ্গে এক সেট ব্যাকগ্রাউন্ড ছবি থাকে, `Super + Ctrl + W` দিয়ে আপনি সেগুলোর মধ্যে থেকে বেছে নিতে পারেন। নিজেরগুলো যোগ করার জন্য [ব্যাকগ্রাউন্ড](40-backgrounds.md) দেখুন।

_Vintage Machines_ শেষের দিকে নিজে আলাদা একটি কার্ড। `Enter` চাপলে এটি খুলবে এবং আপনি _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ আর _Omac OS X_ থেকে বেছে নিতে পারবেন, যেগুলো পুরো ডেস্কটপকে অন্য একটি কম্পিউটারে বদলে দেয়, তাদের নিজস্ব আইকন, পয়েন্টার, টাইটেলবার, বার, স্ক্রিনসেভার আর লক স্ক্রিনসহ। `Escape` চাপলে ফিরে যাবেন।

শেষ কার্ডটি, _More themes_, [themes.omarchy.org](https://themes.omarchy.org)-এ কমিউনিটির তৈরি থিমগুলো খোলে। খুঁজতে টাইপ করুন, আর `Enter` চেপে আপনার বেছে নেওয়া থিমটি ইনস্টল করে সেটিতে চলে যান। _Appearance > Theme > Update_ সেগুলোর সবচেয়ে নতুন সংস্করণ এনে দেয়। আপনি [নিজের থিমও তৈরি করতে পারেন](43-making-your-own-theme.md)।

### মাউস কার্সর

আপনার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _Appearance > Cursors > Choose_ খুলুন। **Kite**, ডিফল্টটি, এতে আছে একটি ভাঁজ করা পয়েন্টার আর একটি ঘূর্ণায়মান রিং। **Arcade**-এ Arcade আইকনগুলোর সঙ্গে ধাপযুক্ত কিনারা আর একটি পিক্সেল বালিঘড়ি জোড়া দেওয়া হয়েছে। **Monolith** হলো গম্ভীরটি: লেজহীন একটি ওয়েজ, সোজা কিনারা আর পুরো জুড়ে কঠিন কোণ, আর অপেক্ষার জন্য ব্লকের একটি রিং। থিম বদলালে তিনটিই আপনার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নিন।

আপনি নিজে যেসব কার্সর থিম ইনস্টল করেন, কোনো প্যাকেজ থেকে বা `~/.local/share/icons`-এ, সেগুলো একই পিকারে তাদের নিজস্ব প্রিভিউসহ দেখা যায়। সেগুলো তাদের নিজস্ব রঙই রাখে।

আপনি `omarchy cursors list`, `omarchy cursors current` আর `omarchy cursors set Kite`-ও চালাতে পারেন। _Appearance > Cursors > Install_ থেকে বা `omarchy cursors install <git-url>` দিয়ে একটি Git রিপোজিটরি থেকে একটি সেট ইনস্টল করুন। কোনোটি সরাতে, _Appearance > Cursors > Remove_ বা `omarchy cursors remove <name>` ব্যবহার করুন। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। কোনো উইন্ডোতে এখনো আগের পয়েন্টার দেখালে, লঞ্চার থেকে অ্যাপটি বন্ধ করে আবার খুলুন। Qt, Electron, XWayland আর Flatpak অ্যাপগুলো স্টার্টআপে লোড করা কার্সরটিই ধরে রাখতে পারে। আগে থেকে খোলা একটি টার্মিনাল তার আগের পছন্দটি তার চাইল্ড প্রসেসগুলোর কাছে পাঠিয়ে দিতে পারে।

### অ্যাপের আইকন

অ্যাপ লঞ্চার আর ডকের আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গে সঙ্গে সেগুলোও বদলে যায়। এগুলো একটি আইকন সেট থেকে আসে, যা আপনি _Appearance > Icons > Choose_ থেকে থিমের থেকে আলাদাভাবে বেছে নেন, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে আপনি একটি থিম বেছে নেন:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল হয়ে আসা সবকিছু, একই স্টাইলে আঁকা। Chrome, HEY, বা YouTube-এর মতো যেসব অ্যাপ তাদের লোগো দিয়ে পরিচিত, সেগুলো তাদের আকৃতি ধরে রাখে আর থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, পুরনো গেম কনসোল যেমন করত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকনসহ দেখায়।

#### আইকন সেট ইনস্টল করা ও তৈরি করা

আপনি _Appearance > Icons > Install_ দিয়ে (বা `omarchy icons install <git url>` দিয়ে) অন্য কারো তৈরি একটি আইকন সেট ইনস্টল করতে পারেন, আর _Appearance > Icons > Remove_ থেকে সেটি আবার সরাতেও পারেন। _Appearance > Icons > Update_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ এনে দেয়।

নিজেরটি তৈরি করতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখুন, প্রতি অ্যাপের জন্য একটি ফাইল, অ্যাপের `.desktop` ফাইলের (এর লঞ্চার এন্ট্রি) `Icon=` লাইনের নাম অনুযায়ী নাম দিয়ে:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: যেখানে রঙ যাবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` বা `{{ icon_orange }}` লিখুন।
- পিকারে আপনার সেট দেখাতে একটি `preview.png` যোগ করুন। এটি না থাকলে, Omarchy আপনার আইকনগুলো থেকে একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/`-এ থাকা ডিফল্ট সেটটি শুরু করার জন্য ভালো জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখুন।

### বুট ও লগইন

কম্পিউটার চালু হওয়ার সময় যে স্ক্রিনটি আপনার ড্রাইভের পাসওয়ার্ড চায়, আর লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। যতবারই আপনি থিম বদলান, সেগুলো সেই থিমের ব্যাকগ্রাউন্ড, টেক্সট, অ্যাকসেন্ট আর লাল রঙ নিয়ে নেয়, আর থিমটির নিজস্ব ছবি থাকলে Omarchy লোগোর জায়গায় সেটিই বসে, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। একটি থিমের শাটডাউন স্ক্রিনের জন্যও ছবি থাকতে পারে। Apple Silicon Mac-গুলোতে, থিম যাই হোক না কেন ড্রাইভ পাসওয়ার্ডের স্ক্রিনটি Omarchy-র ডিফল্ট চেহারাই ধরে রাখে।

![ড্রাইভ পাসওয়ার্ডের স্ক্রিন তিনটি থিমে, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো আর পাসওয়ার্ডের ঘর](images/themes-login.webp)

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
