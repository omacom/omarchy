# থিম

একটি থিম একসাথে পুরো সিস্টেমের রঙ আর ব্যাকগ্রাউন্ড ঠিক করে দেয়। Omarchy-র সঙ্গে আসে তেইশটি সুন্দর থিম। Omarchy মেনুতে (`Super + Space`) _Appearance > Theme_ দিয়ে তুমি এগুলোর মধ্যে থেকে বেছে নিতে পারো, অথবা `Super + Ctrl + T` ব্যবহার করে সরাসরি থিম নির্বাচকে চলে যেতে পারো।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), তোমার ব্রাউজার (Chrome, Chromium, Edge বা Brave) এবং পুরো Omarchy শেলকে স্টাইল করে: টপ বার, মেনু, নোটিফিকেশন, ভলিউম ও ব্রাইটনেস পপআপ, আর লক স্ক্রিন। Obsidian-এর জন্য, অ্যাপের ভিতরে _Appearance > Themes_ দিয়ে তোমাকে নিজে Omarchy থিমটি বেছে নিতে হবে।

থিমগুলোর সঙ্গে এক সেট ব্যাকগ্রাউন্ড ছবি থাকে, যেগুলোর মধ্যে থেকে তুমি `Super + Ctrl + W` ব্যবহার করে বেছে নিতে পারো। নিজের ছবি যোগ করার জন্য [ব্যাকগ্রাউন্ড](40-backgrounds.md) দেখো।

আরও থিম তুমি [অতিরিক্ত থিমের পেজে](https://omarchy.org/themes/) পাবে, এমনকি [নিজের থিমও বানাতে](43-making-your-own-theme.md) পারো।

### মাউস কার্সর

তোমার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _Appearance > Cursors_ খোলো। **Kite**-এ আছে ভাঁজ করা পয়েন্টার আর ঘূর্ণায়মান রিং। **Arcade**-এ ধাপকাটা কিনারা আর পিক্সেল বালিঘড়ি জুড়ে দেওয়া হয়েছে Arcade আইকনগুলোর সঙ্গে। তুমি থিম বদলালে দুটোই তোমার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নাও।

তুমি নিজে যেসব কার্সর থিম ইনস্টল করবে, কোনো প্যাকেজ থেকে হোক বা `~/.local/share/icons`-এ রেখে হোক, সেগুলো একই পিকারে নিজস্ব প্রিভিউসহ দেখা যাবে। সেগুলো নিজেদের রঙই ধরে রাখে।

তুমি `omarchy cursors list`, `omarchy cursors current` আর `omarchy cursors set Kite`-ও চালাতে পারো। _Install > Style > Cursors_ দিয়ে কোনো Git রিপোজিটরি থেকে একটি সেট ইনস্টল করো, অথবা `omarchy cursors install <git-url>` ব্যবহার করো। কোনোটি সরাতে _Remove > Cursors_ বা `omarchy cursors remove <name>` ব্যবহার করো। সক্রিয় সেটটি সরিয়ে দিলে Adwaita ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। কোনো উইন্ডোতে এখনও আগের পয়েন্টার দেখা গেলে, অ্যাপটি বন্ধ করে লঞ্চার থেকে আবার খোলো। Qt, Electron, XWayland আর Flatpak অ্যাপগুলো স্টার্টআপের সময় লোড করা কার্সরটিই ধরে রাখতে পারে। আগে থেকে খোলা কোনো টার্মিনাল তার চাইল্ডদের কাছে আগের পছন্দটাই পাঠিয়ে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার আর ডকের আইকনগুলো তোমার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গে সঙ্গে সেগুলোও বদলে যায়। এগুলো আসে একটি আইকন সেট থেকে, যেটি তুমি থিম থেকে আলাদাভাবে _Appearance > Icons_-এর অধীনে বেছে নাও, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে তুমি থিম বেছে নাও:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল হয়ে আসা সবকিছু, একই স্টাইলে আঁকা। Chrome, HEY বা YouTube-এর মতো যেসব অ্যাপ তাদের লোগো দিয়ে চেনা যায়, সেগুলো নিজের আকার ধরে রাখে আর থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, পুরনো গেম কনসোল যেমন করত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়েই দেখায়।

#### আইকন সেট ইনস্টল করা ও বানানো

অন্য কারো বানানো আইকন সেট তুমি _Install > Style > Icons_ দিয়ে ইনস্টল করতে পারো (অথবা `omarchy icons install <git url>` দিয়ে), আর _Remove > Icons_-এর অধীনে আবার সরিয়েও দিতে পারো। _Update > Extra Icons_ তোমার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ এনে দেয়।

নিজের সেট বানাতে, তোমার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখো, প্রতি অ্যাপের জন্য একটি করে ফাইল, নাম দাও অ্যাপের `.desktop` ফাইলের (তার লঞ্চার এন্ট্রি) `Icon=` লাইন অনুসারে:

- `.svg` দিয়ে শেষ হওয়া ফাইল ঠিক যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া ফাইল থিমের রঙে আঁকা হয়: যেখানে রঙ বসবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` বা `{{ icon_orange }}` লেখো।
- পিকারে তোমার সেট দেখাতে একটি `preview.png` যোগ করো। সেটি না থাকলে, Omarchy তোমার আইকনগুলো থেকেই একটি প্রিভিউ এঁকে নেয়।

`/usr/share/omarchy/icons/papercraft/`-এ থাকা ডিফল্ট সেটটি শুরু করার জন্য ভালো জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, তোমার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখো।

### বুট ও লগইন

কম্পিউটার চালু হওয়ার সময় যে স্ক্রিন তোমার ড্রাইভের পাসওয়ার্ড চায়, আর লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। প্রতিবার থিম বদলালেই সেগুলো তার ব্যাকগ্রাউন্ড, টেক্সট, অ্যাকসেন্ট আর লাল রঙগুলো নিয়ে নেয়, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। Apple Silicon Mac-গুলোতে, থিম যাই হোক না কেন, ড্রাইভ পাসওয়ার্ডের স্ক্রিন Omarchy-র ডিফল্ট চেহারাই ধরে রাখে।

![তিনটি থিমে ড্রাইভ পাসওয়ার্ডের স্ক্রিন, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো ও পাসওয়ার্ড ফিল্ড](images/themes-login.webp)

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
