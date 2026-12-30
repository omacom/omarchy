# ফন্ট

Omarchy সবকিছুর জন্য একটাই monospace font ব্যবহার করে: terminal, top bar, আর একটা চাওয়া অন্য যেকোনো কিছু। শুরু থেকেই সেটা হলো JetBrainsMono Nerd Font, তবে সরলীকৃত চীনা ভাষায় করা install-এর ক্ষেত্রে ব্যতিক্রম, সেখানে শুরু হয় Maple Mono CN দিয়ে (নিচে দেখুন)।

![Neovim-এ JetBrainsMono Nerd Font-এ Ruby code দেখা যাচ্ছে](images/fonts-jetbrainsmono.webp)

Omarchy menu-তে (`Super + Space`) _Appearance > Font_-এর অধীনে এটা বদলান।

_Appearance > Font > Install_-এর মাধ্যমে অন্যান্য জনপ্রিয় programming font install করুন: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, এবং Maple Mono CN — সবই এক click দূরে। এগুলো তাদের Nerd Font version-এ আসে, যা top bar এবং terminal-এর নির্ভর করা icon glyph যোগ করে। একটা install করলে পুরো system-ও সেটাতেই switch হয়ে যায়, আর আপনি যেকোনো সময় _Appearance > Font_-এর অধীনে ফিরে যেতে পারেন।

## চীনা, জাপানি, এবং কোরিয়ান

চীনা, জাপানি, এবং কোরিয়ান অনেক character ভাগ করে নেয়, কিন্তু সেগুলোর কিছু কিছু তারা আলাদাভাবে আঁকে, তাই একই character এক পাঠকের কাছে ঠিক মনে হয়, অন্যের কাছে বিদেশি মনে হয়। _Setup > Region > Language_-এর অধীনে এই ভাষাগুলোর একটা বেছে নিলে, বা এর input method বেছে নিলে, আপনার জন্য মিলে যাওয়া রূপগুলো set হয়ে যায়।

নিজে বেছে নিতে, terminal-এ এগুলোর একটা দিয়ে `omarchy font cjk` চালান:

| আর্গুমেন্ট | রূপ |
| --- | --- |
| `jp` | জাপানি |
| `kr` | কোরিয়ান |
| `sc` | সরলীকৃত চীনা |
| `tc` | প্রথাগত চীনা (তাইওয়ান) |
| `hk` | প্রথাগত চীনা (হংকং) |
| `default` | system-এর পছন্দ, যা হলো জাপানি রূপ |

আপনি যা-ই set করুন না কেন, দুটো জিনিস তাদের নিজের রূপই ধরে রাখে: কোনো web page বা document তার নিজের ভাষা দিয়ে চিহ্নিত করা text, এবং পুরো desktop যখন এর ভাষা এই তিনটের একটা।

চীনা দেখায় এমন terminal-এর জন্য Maple Mono CN ব্যবহার করুন। এটা নিজেই Han character আঁকে, প্রতিটা ঠিক দুই cell চওড়া, এর Latin অক্ষর আর icon-এর একই style-এ। সরলীকৃত চীনা ভাষায় install করা Omarchy এটা দিয়েই শুরু হয়, আর পরে ভাষা বদলালে font বদলায় না।

Maple Mono CN সবসময় মূল ভূখণ্ডের চীনের রূপে Han character আঁকে। তাই যেখানেই এটা আপনার monospace font, monospace Han text তার মতো করেই দেখাবে, আর উপরের রূপের setting কিংবা কোনো page-এর নিজের language tag কোনোটাই সেটা বদলায় না। ওগুলো শুধু অন্য font-গুলোকেই প্রভাবিত করে।
