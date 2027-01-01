# ธีม

ธีมหนึ่งชุดจะกำหนดสีและพื้นหลังของทั้งระบบพร้อมกันในครั้งเดียว Omarchy มาพร้อมธีมสวย ๆ สามสิบธีม คุณสามารถเลือกระหว่างธีมเหล่านั้นได้ผ่าน _Appearance > Theme > Choose_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมได้เลยด้วย `Super + Ctrl + T`

แต่ละธีมจะตกแต่งเดสก์ท็อป เทอร์มินัล Neovim, Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และ Omarchy shell ทั้งหมด: แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัปปรับระดับเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _Appearance > Themes_ ภายในแอป

ธีมมีชุดภาพพื้นหลังให้คุณเลือกสลับใช้ได้ด้วย `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มภาพของคุณเอง

_Vintage Machines_ เป็นการ์ดแยกของตัวเองอยู่ใกล้ตอนท้าย กด `Enter` เพื่อเปิดและเลือกจาก _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ และ _Omac OS X_ ซึ่งจะเปลี่ยนเดสก์ท็อปทั้งหมดให้กลายเป็นคอมพิวเตอร์อีกเครื่อง พร้อมไอคอน ตัวชี้ แถบชื่อหน้าต่าง แถบ โปรแกรมพักหน้าจอ และหน้าจอล็อกของตัวเอง กด `Escape` เพื่อย้อนกลับ

การ์ดสุดท้าย _More themes_ จะเปิดธีมที่ชุมชนสร้างขึ้นบน [themes.omarchy.org](https://themes.omarchy.org) พิมพ์เพื่อค้นหา และกด `Enter` เพื่อติดตั้งธีมที่คุณเลือกและสลับไปใช้ธีมนั้น _Appearance > Theme > Update_ จะดึงเวอร์ชันล่าสุดของธีมเหล่านั้นมาให้ คุณยังสามารถ[สร้างธีมของคุณเอง](43-making-your-own-theme.md)ได้อีกด้วย

### เคอร์เซอร์เมาส์

เปิด _Appearance > Cursors > Choose_ เพื่อดูตัวอย่างชุดเคอร์เซอร์ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนที่หมุนอยู่ **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายแบบพิกเซลเข้ากับไอคอน Arcade **Monolith** คือชุดที่เรียบขรึม: ลิ่มไม่มีหาง ขอบตรงและมุมแข็งตลอดทั้งชุด และวงแหวนที่ทำจากบล็อกสำหรับการรอ ทั้งสามชุดจะเปลี่ยนตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมภาพตัวอย่างของตัวเอง ชุดเหล่านั้นจะคงสีของตัวเองไว้

คุณยังรัน `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้อีกด้วย ติดตั้งชุดจากที่เก็บ Git ได้ภายใต้ _Appearance > Cursors > Install_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบชุดใดชุดหนึ่ง ให้ใช้ _Appearance > Cursors > Remove_ หรือ `omarchy cursors remove <name>` การลบชุดที่ใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างยังแสดงตัวชี้เดิมอยู่ ให้ปิดแล้วเปิดแอปใหม่จากตัวเปิดแอป แอป Qt, Electron, XWayland และ Flatpak อาจคงเคอร์เซอร์ที่โหลดไว้ตั้งแต่ตอนเริ่มทำงานไว้ต่อไป เทอร์มินัลที่คุณเปิดค้างไว้อยู่แล้วอาจส่งตัวเลือกเดิมต่อไปยังโปรเซสลูกของมัน

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและด็อกจะวาดด้วยสีของธีมของคุณ จึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านั้นมาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมได้ภายใต้ _Appearance > Icons > Choose_ จากภาพตัวอย่างของแต่ละชุด ด้วยวิธีเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมาจะวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน เช่น Chrome, HEY หรือ YouTube จะคงรูปทรงของโลโก้ไว้และรับสีของธีมไปใช้
- _Arcade_ วาดแอปเดียวกันเป็นศิลปะพิกเซล 8-bit เหมือนที่เครื่องเกมคอนโซลรุ่นเก่าจะทำ
- _Cutout_ วาดแอปเหล่านั้นเป็นภาพพิมพ์ตัดมือที่คมชัดและมีขอบกระดาษ นี่คือชุดที่ _Bound_ มาพร้อมด้วย
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปให้มา

#### การติดตั้งและสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นสร้างไว้ได้ด้วย _Appearance > Icons > Install_ (หรือ `omarchy icons install <git url>`) และลบออกอีกครั้งได้ภายใต้ _Appearance > Icons > Remove_ ส่วน _Appearance > Icons > Update_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้มาให้

หากต้องการสร้างชุดของคุณเอง ให้ใส่ไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอปนั้น (รายการในตัวเปิดแอปของแอป):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะวาดด้วยสีของธีม: ให้เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ในตำแหน่งที่ควรเป็นสี
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดภาพตัวอย่างจากไอคอนของคุณให้

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเพียงอันเดียวของชุดเริ่มต้น ให้ใส่เวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ขอรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็เป็นไปตามธีมเช่นกัน ทุกครั้งที่คุณเปลี่ยนธีม หน้าจอเหล่านั้นจะรับพื้นหลัง สีข้อความ สีเน้น และสีแดงของธีมไปใช้ และใช้ภาพของธีมเองแทนโลโก้ Omarchy หากธีมมีภาพนั้น จึงไม่มีดีไซน์สำหรับปลดล็อกแยกต่างหากให้ต้องเลือก ธีมหนึ่งยังสามารถมีภาพสำหรับหน้าจอปิดเครื่องได้อีกด้วย บนเครื่อง Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ไม่ว่าจะใช้ธีมใดก็ตาม

![หน้าจอรหัสผ่านไดรฟ์ในสามธีม แต่ละธีมมีโลโก้ Omarchy และช่องรหัสผ่านในสีของธีมนั้น](images/themes-login.webp)

### ธีมทั้งหมด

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
