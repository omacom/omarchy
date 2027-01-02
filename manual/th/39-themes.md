# ธีม

ธีมหนึ่งชุดจะกำหนดสีและพื้นหลังของทั้งระบบพร้อมกันในครั้งเดียว Omarchy มาพร้อมธีมที่สวยงามสามสิบธีม คุณสามารถเลือกระหว่างธีมเหล่านี้ได้ผ่าน _Appearance > Theme > Choose_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมได้โดยใช้ `Super + Ctrl + T`

แต่ละธีมจะกำหนดสไตล์ให้กับเดสก์ท็อป เทอร์มินัล Neovim Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และ Omarchy shell ทั้งหมด ได้แก่ แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัปเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _Appearance > Themes_ ภายในแอป

ธีมต่าง ๆ มีชุดภาพพื้นหลังที่คุณสามารถสลับเลือกได้โดยใช้ `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มภาพของคุณเอง

_Vintage Machines_ เป็นการ์ดเฉพาะของมันเองที่อยู่ใกล้ตอนท้าย กด `Enter` เพื่อเปิดการ์ดนี้และเลือกจาก _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ และ _Omarchy XP_ ซึ่งจะเปลี่ยนเดสก์ท็อปทั้งหมดให้กลายเป็นคอมพิวเตอร์อีกเครื่องหนึ่ง โดยมีไอคอน ตัวชี้ แถบชื่อเรื่อง แถบ โปรแกรมรักษาหน้าจอ และหน้าจอล็อกเป็นของตัวเอง กด `Escape` เพื่อย้อนกลับ

การ์ดสุดท้าย _More themes_ จะเปิดธีมที่ชุมชนสร้างไว้บน [themes.omarchy.org](https://themes.omarchy.org) พิมพ์เพื่อค้นหา และกด `Enter` เพื่อติดตั้งธีมที่คุณเลือกและสลับไปใช้ธีมนั้น _Appearance > Theme > Update_ จะดึงเวอร์ชันล่าสุดของธีมเหล่านั้นมาให้ คุณยังสามารถ [สร้างธีมของคุณเอง](43-making-your-own-theme.md) ได้อีกด้วย

### เคอร์เซอร์เมาส์

เปิด _Appearance > Cursors > Choose_ เพื่อดูตัวอย่างชุดเคอร์เซอร์ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนที่หมุนได้ **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายแบบพิกเซลเข้ากับไอคอน Arcade **Monolith** เป็นชุดที่เรียบขรึม คือลิ่มที่ไม่มีหาง ขอบตรงและมุมแข็งตลอดทั้งชุด และวงแหวนที่ทำจากบล็อกสำหรับการรอ ทั้งสามชุดจะเปลี่ยนตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมตัวอย่างของตัวเอง ชุดเหล่านั้นจะคงสีของตัวเองไว้

คุณยังสามารถเรียกใช้ `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้อีกด้วย ติดตั้งชุดหนึ่งจาก Git repository ภายใต้ _Appearance > Cursors > Install_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบออก ให้ใช้ _Appearance > Cursors > Remove_ หรือ `omarchy cursors remove <name>` การลบชุดที่กำลังใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างใดยังแสดงตัวชี้แบบเดิมอยู่ ให้ปิดแอปแล้วเปิดใหม่จากตัวเรียกใช้แอป แอป Qt, Electron, XWayland และ Flatpak อาจคงเคอร์เซอร์ที่โหลดไว้ตอนเริ่มต้นเอาไว้ เทอร์มินัลที่คุณเปิดค้างไว้อยู่แล้วอาจส่งตัวเลือกเดิมต่อไปยังโปรเซสลูกของมัน

### ไอคอนแอป

ไอคอนในตัวเรียกใช้แอปและด็อกจะถูกวาดด้วยสีของธีมของคุณ ดังนั้นไอคอนจะเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมภายใต้ _Appearance > Icons > Choose_ จากตัวอย่างของแต่ละชุด ด้วยวิธีเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น คือทุกอย่างที่ติดตั้งมาจะถูกวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน เช่น Chrome, HEY หรือ YouTube จะคงรูปทรงเดิมไว้และรับสีของธีมไปใช้
- _Arcade_ วาดแอปเดียวกันเหล่านั้นเป็นศิลปะพิกเซล 8-bit เหมือนที่เครื่องเกมคอนโซลรุ่นเก่าจะวาด
- _Cutout_ วาดแอปเหล่านั้นเป็นงานพิมพ์แบบตัดด้วยมือที่โดดเด่นพร้อมขอบกระดาษ นี่คือชุดที่ _Bound_ มาพร้อมด้วย
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปให้มา

#### การติดตั้งและสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นสร้างไว้ได้ด้วย _Appearance > Icons > Install_ (หรือ `omarchy icons install <git url>`) และลบออกได้อีกครั้งภายใต้ _Appearance > Icons > Remove_ ส่วน _Appearance > Icons > Update_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้มาให้

หากต้องการสร้างชุดของคุณเอง ให้ใส่ไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอปนั้น (รายการในตัวเรียกใช้แอปของแอป):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม ให้เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่ควรเป็นสี
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดตัวอย่างจากไอคอนของคุณ

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเพียงอันเดียวของชุดเริ่มต้น ให้ใส่เวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ขอรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็เป็นไปตามธีมเช่นกัน ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านั้นจะรับพื้นหลัง ข้อความ สีเน้น และสีแดงของธีมนั้นไปใช้ รวมถึงภาพของธีมเองแทนโลโก้ Omarchy หากธีมนั้นมีภาพดังกล่าว ดังนั้นจึงไม่มีดีไซน์ปลดล็อกแยกต่างหากให้ต้องเลือก ธีมหนึ่งยังสามารถมีภาพสำหรับหน้าจอปิดเครื่องได้อีกด้วย บนเครื่อง Apple Silicon Mac หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ไม่ว่าจะใช้ธีมใดก็ตาม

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
