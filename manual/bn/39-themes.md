# থিম

একটি থিম একবারে পুরো সিস্টেমের রঙ আর ব্যাকগ্রাউন্ড সেট করে দেয়। Omarchy-র সঙ্গে তেইশটি সুন্দর থিম আসে। Omarchy মেনুতে (`Super + Space`) _Appearance > Theme_ থেকে তুমি এগুলোর মধ্যে থেকে বেছে নিতে পারো, কিংবা `Super + Ctrl + T` ব্যবহার করে সরাসরি থিম সিলেক্টরে চলে যেতে পারো।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), তোমার ব্রাউজার (Chrome, Chromium, Edge বা Brave), আর পুরো Omarchy শেলকে স্টাইল করে: টপ বার, মেনু, নোটিফিকেশন, ভলিউম আর ব্রাইটনেস পপআপ, আর লক স্ক্রিন। Obsidian-এর জন্য, অ্যাপের ভিতরে _Appearance > Themes_ থেকে তোমাকে হাতে করে Omarchy থিম বেছে নিতে হবে।

থিমগুলোর সঙ্গে ব্যাকগ্রাউন্ড ছবির একটি সেট থাকে, যেগুলোর মধ্যে থেকে তুমি `Super + Ctrl + W` ব্যবহার করে বেছে নিতে পারো। নিজের ছবি যোগ করার জন্য [ব্যাকগ্রাউন্ড](40-backgrounds.md) দেখো।

[অতিরিক্ত থিমের পেজে](https://omarchy.org/themes/) তুমি আরও থিম পাবে, কিংবা [নিজের থিম তৈরি করতেও](43-making-your-own-theme.md) পারো।

### মাউস কার্সর

তোমার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _Appearance > Cursors_ খোলো। **Kite**, ডিফল্টটি, এতে একটি ভাঁজ করা পয়েন্টার আর একটি ঘূর্ণায়মান রিং আছে। **Arcade**-এ ধাপকাটা প্রান্ত আর একটি পিক্সেল বালিঘড়ির সঙ্গে Arcade আইকনগুলো জুড়ে দেওয়া হয়েছে। থিম বদলালে দুটোই তোমার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরে যেতে **Adwaita** বেছে নাও।

তুমি নিজে যেসব কার্সর থিম ইনস্টল করো, কোনো প্যাকেজ থেকে বা `~/.local/share/icons`-এ, সেগুলো একই পিকারে নিজস্ব প্রিভিউসহ দেখা যায়। সেগুলো নিজেদের রঙই ধরে রাখে।

তুমি `omarchy cursors list`, `omarchy cursors current` আর `omarchy cursors set Kite` চালাতেও পারো। কোনো Git রিপোজিটরি থেকে একটি সেট ইনস্টল করতে _Install > Style > Cursors_ ব্যবহার করো, কিংবা `omarchy cursors install <git-url>` ব্যবহার করো। একটি সরাতে _Remove > Cursors_ বা `omarchy cursors remove <name>` ব্যবহার করো। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। কোনো উইন্ডোতে যদি আগের পয়েন্টারই দেখতে থাকে, তাহলে লঞ্চার থেকে অ্যাপটি বন্ধ করে আবার খোলো। Qt, Electron, XWayland আর Flatpak অ্যাপগুলো স্টার্টআপে লোড করা কার্সরটাই ধরে রাখতে পারে। আগে থেকে খোলা কোনো টার্মিনাল তার আগের পছন্দটি তার চাইল্ডদের কাছে পৌঁছে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার আর ডকের আইকনগুলো তোমার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গেই সেগুলো বদলে যায়। এগুলো একটি আইকন সেট থেকে আসে, যেটি তুমি থিম থেকে আলাদাভাবে _Appearance > Icons_ থেকে বেছে নাও, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে তুমি থিম বেছে নাও:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল করা যা কিছু আসে, সব এক স্টাইলে আঁকা। Chrome, HEY, বা YouTube-এর মতো লোগো দিয়ে পরিচিত অ্যাপগুলো তাদের আকৃতি ধরে রাখে আর থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, পুরোনো গেম কনসোল যেমন আঁকত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়েই দেখায়।

#### আইকন সেট ইনস্টল করা আর তৈরি করা

অন্য কারও তৈরি করা আইকন সেট তুমি _Install > Style > Icons_ দিয়ে (বা `omarchy icons install <git url>` দিয়ে) ইনস্টল করতে পারো, আর _Remove > Icons_-এর অধীনে তা আবার সরিয়েও দিতে পারো। _Update > Extra Icons_ তোমার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজের সেট তৈরি করতে, তোমার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখো, প্রতি অ্যাপের জন্য একটি ফাইল, অ্যাপের `.desktop` ফাইলের (এর লঞ্চার এন্ট্রি) `Icon=` লাইন অনুযায়ী নাম দিয়ে:

- `.svg` দিয়ে শেষ হওয়া ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া ফাইল থিমের রঙে আঁকা হয়: যেখানে রঙ যাবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` বা `{{ icon_orange }}` লেখো।
- পিকারে তোমার সেট দেখাতে একটি `preview.png` যোগ করো। তা না থাকলে, Omarchy তোমার আইকনগুলো থেকে একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/`-এ থাকা ডিফল্ট সেটটি শুরু করার জন্য ভালো জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, তোমার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখো।

### বুট আর লগইন

কম্পিউটার চালু হওয়ার সময় যে স্ক্রিন তোমার ড্রাইভের পাসওয়ার্ড চায়, আর লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। প্রতিবার থিম বদলালেই সেগুলো এর ব্যাকগ্রাউন্ড, টেক্সট, অ্যাকসেন্ট, আর লাল রঙগুলো নিয়ে নেয়, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। Apple Silicon Mac-গুলোতে, থিম যাই হোক না কেন, ড্রাইভ পাসওয়ার্ড স্ক্রিন Omarchy-র ডিফল্ট চেহারাই ধরে রাখে।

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
