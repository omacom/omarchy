# ธีม

ธีมหนึ่งชุดกำหนดสีและพื้นหลังของทั้งระบบในคราวเดียว Omarchy มาพร้อมธีมสวย ๆ ยี่สิบเก้าธีม คุณสามารถเลือกสลับระหว่างธีมเหล่านี้ได้ผ่าน _Appearance > Theme > Choose_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมได้เลยด้วย `Super + Ctrl + T`

แต่ละธีมตกแต่งเดสก์ท็อป เทอร์มินัล Neovim Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และเชลล์ทั้งหมดของ Omarchy ทั้งแถบบน เมนู การแจ้งเตือน ป๊อปอัปเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _Appearance > Themes_ ภายในแอป

ธีมมีชุดภาพพื้นหลังที่คุณเลือกสลับได้ด้วย `Super + Ctrl + W` ดูวิธีเพิ่มพื้นหลังของคุณเองได้ที่ [พื้นหลัง](40-backgrounds.md)

_Vintage Machines_ เป็นการ์ดแยกของตัวเองใบหนึ่งใกล้ตอนท้าย กด `Enter` เพื่อเปิดแล้วเลือกจาก _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ และ _Omac OS X_ ซึ่งจะเปลี่ยนเดสก์ท็อปทั้งหมดให้กลายเป็นคอมพิวเตอร์อีกเครื่องหนึ่ง พร้อมไอคอน ตัวชี้ แถบชื่อเรื่อง แถบ พักหน้าจอ และหน้าจอล็อกของตัวเอง กด `Escape` เพื่อย้อนกลับ

การ์ดใบสุดท้าย _More themes_ จะเปิดธีมที่ชุมชนสร้างไว้บน [themes.omarchy.org](https://themes.omarchy.org) พิมพ์เพื่อค้นหา แล้วกด `Enter` เพื่อติดตั้งธีมที่คุณเลือกและสลับไปใช้ธีมนั้น _Appearance > Theme > Update_ จะดึงเวอร์ชันล่าสุดของธีมเหล่านั้นมาให้ คุณยัง [สร้างธีมของคุณเอง](43-making-your-own-theme.md) ได้ด้วย

### เคอร์เซอร์เมาส์

เปิด _Appearance > Cursors > Choose_ เพื่อดูตัวอย่างชุดต่าง ๆ ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนหมุน **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายพิกเซลเข้ากับไอคอน Arcade **Monolith** คือตัวที่เรียบขรึม ตัวชี้รูปทรงลิ่มไร้หาง ขอบตรงและมุมเหลี่ยมแข็งตลอดทั้งชุด และวงแหวนก้อนบล็อกสำหรับตอนรอ ทั้งสามชุดปรับตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมตัวอย่างของตัวเอง ชุดเหล่านั้นจะคงสีของตัวเองไว้

คุณยังรัน `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้ด้วย ติดตั้งชุดจาก Git repository ได้ใน _Appearance > Cursors > Install_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบชุดหนึ่ง ให้ใช้ _Appearance > Cursors > Remove_ หรือ `omarchy cursors remove <name>` การลบชุดที่กำลังใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปเปลี่ยนทันที หากหน้าต่างยังแสดงตัวชี้ก่อนหน้าอยู่ ให้ปิดแล้วเปิดแอปนั้นใหม่จากตัวเรียกใช้แอป แอป Qt, Electron, XWayland และ Flatpak อาจเก็บเคอร์เซอร์ที่โหลดไว้ตอนเริ่มทำงานเอาไว้ต่อไป เทอร์มินัลที่คุณเปิดค้างไว้แล้วอาจส่งตัวเลือกก่อนหน้านี้ต่อไปยังโพรเซสลูกของมัน

### ไอคอนแอป

ไอคอนในตัวเรียกใช้แอปและด็อกวาดขึ้นด้วยสีของธีมของคุณ จึงเปลี่ยนตามธีมไปด้วย ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมได้ใน _Appearance > Icons > Choose_ จากตัวอย่างของแต่ละชุด ด้วยวิธีเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น ทุกอย่างที่ติดตั้งมาจะวาดในสไตล์เดียวกัน แอปที่รู้จักกันจากโลโก้ของมัน อย่าง Chrome, HEY หรือ YouTube จะคงรูปทรงของโลโก้ไว้และรับสีของธีมไปใช้
- _Arcade_ วาดแอปเดียวกันออกมาเป็นศิลปะพิกเซล 8 บิต อย่างที่เครื่องเล่นเกมคอนโซลเก่า ๆ จะทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปนั้นให้มา

#### การติดตั้งและสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นทำไว้ได้ด้วย _Appearance > Icons > Install_ (หรือ `omarchy icons install <git url>`) และลบออกได้อีกครั้งใน _Appearance > Icons > Remove_ ส่วน _Appearance > Icons > Update_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้มาให้

หากต้องการสร้างชุดของคุณเอง ให้ใส่ไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอปนั้น (รายการในตัวเรียกใช้แอปของมัน):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะวาดขึ้นด้วยสีของธีม ให้เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ไว้ตรงตำแหน่งที่ควรเป็นสี
- เพิ่มไฟล์ `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดตัวอย่างจากไอคอนของคุณให้เอง

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเดียวของชุดเริ่มต้น ให้ใส่วอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ถามรหัสผ่านไดรฟ์ของคุณตอนคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ จะปรับตามธีมเช่นกัน ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านี้จะรับเอาสีพื้นหลัง สีข้อความ สีเน้น และสีแดงของธีมนั้นไปใช้ รวมถึงใช้รูปของธีมนั้นเองแทนโลโก้ Omarchy หากธีมนั้นมีรูปดังกล่าว คุณจึงไม่ต้องเลือกดีไซน์ปลดล็อกแยกต่างหากอีก ธีมหนึ่งยังสามารถมีรูปสำหรับหน้าจอปิดเครื่องได้ด้วย บน Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะยังคงหน้าตาเริ่มต้นของ Omarchy ไว้ ไม่ว่าจะใช้ธีมใดก็ตาม

![หน้าจอรหัสผ่านไดรฟ์ในสามธีม โดยแต่ละธีมมีโลโก้ Omarchy และช่องรหัสผ่านเป็นสีของธีมนั้น](images/themes-login.webp)

### ธีมต่าง ๆ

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
