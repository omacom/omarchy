# ธีม

ธีมกำหนดสีและพื้นหลังของทั้งระบบในคราวเดียว Omarchy มาพร้อมธีมสวย ๆ ยี่สิบแปดธีม คุณสามารถเลือกระหว่างธีมเหล่านี้ได้ผ่าน _รูปลักษณ์ > ธีม > เลือก_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมด้วย `Super + Ctrl + T`

แต่ละธีมกำหนดสไตล์ให้เดสก์ท็อป เทอร์มินัล Neovim Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และเชลล์ Omarchy ทั้งหมด: แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัปเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _รูปลักษณ์ > ธีม_ ภายในแอป

ธีมมีชุดภาพพื้นหลังที่คุณเลือกสลับได้โดยใช้ `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มของคุณเอง

_Vintage Machines_ เป็นการ์ดเฉพาะของมันเองใกล้ตอนท้าย กด `Enter` เพื่อเปิดและเลือกจาก _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ และ _Omac OS X_ ซึ่งเปลี่ยนเดสก์ท็อปทั้งหมดให้เป็นคอมพิวเตอร์อีกเครื่อง พร้อมไอคอน ตัวชี้ แถบชื่อเรื่อง แถบ และภาพพักหน้าจอของตัวเอง `Escape` จะย้อนกลับ

การ์ดสุดท้าย _More themes_ เปิดธีมที่ชุมชนสร้างไว้บน [themes.omarchy.org](https://themes.omarchy.org) พิมพ์เพื่อค้นหา และกด `Enter` เพื่อติดตั้งธีมที่คุณเลือกและสลับไปใช้ธีมนั้น _รูปลักษณ์ > ธีม > อัปเดต_ จะดึงเวอร์ชันล่าสุดของธีมเหล่านั้น คุณยังสามารถ[สร้างธีมของคุณเอง](43-making-your-own-theme.md)ได้

### เคอร์เซอร์เมาส์

เปิด _รูปลักษณ์ > เคอร์เซอร์ > เลือก_ เพื่อดูตัวอย่างชุดต่าง ๆ ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนหมุน **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายพิกเซลเข้ากับไอคอน Arcade **Monolith** เป็นแบบเรียบขรึม: ลิ่มไม่มีหาง ขอบตรงและมุมแข็งตลอดทั้งชุด และวงแหวนบล็อกสำหรับสถานะรอ ทั้งสามแบบเปลี่ยนตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมตัวอย่างของตัวเอง โดยยังคงใช้สีของตัวเอง

คุณยังสามารถรัน `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้ ติดตั้งชุดจากที่เก็บ Git ภายใต้ _รูปลักษณ์ > เคอร์เซอร์ > ติดตั้ง_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบออก ให้ใช้ _รูปลักษณ์ > เคอร์เซอร์ > ลบ_ หรือ `omarchy cursors remove <name>` การลบชุดที่ใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างยังแสดงตัวชี้เดิมอยู่ ให้ปิดแล้วเปิดแอปจากตัวเรียกใช้ใหม่ แอป Qt, Electron, XWayland และ Flatpak อาจยังคงใช้เคอร์เซอร์ที่โหลดไว้ตอนเริ่มต้นต่อไป เทอร์มินัลที่คุณเปิดค้างไว้แล้วอาจส่งตัวเลือกเดิมต่อไปยังกระบวนการลูกของมัน

### ไอคอนแอป

ไอคอนในตัวเรียกใช้แอปและด็อกจะวาดด้วยสีของธีมของคุณ จึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมภายใต้ _รูปลักษณ์ > ไอคอน > เลือก_ จากตัวอย่างของแต่ละชุด ในแบบเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมา จะวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน เช่น Chrome, HEY หรือ YouTube จะคงรูปร่างเดิมไว้และใช้สีของธีม
- _Arcade_ วาดแอปเดียวกันเป็นศิลปะพิกเซล 8 บิต เหมือนที่เครื่องเล่นเกมคอนโซลรุ่นเก่าจะทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างของมันให้มา

#### การติดตั้งและสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นทำไว้ด้วย _รูปลักษณ์ > ไอคอน > ติดตั้ง_ (หรือ `omarchy icons install <git url>`) และลบออกอีกครั้งภายใต้ _รูปลักษณ์ > ไอคอน > ลบ_ _รูปลักษณ์ > ไอคอน > อัปเดต_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้

หากต้องการสร้างของคุณเอง ให้ใส่ไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอป (รายการในตัวเรียกใช้ของมัน):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะวาดด้วยสีของธีม: เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่สีควรอยู่
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดตัวอย่างจากไอคอนของคุณ

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเดียวของชุดเริ่มต้น ให้ใส่เวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ขอรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็เป็นไปตามธีมเช่นกัน ทุกครั้งที่คุณเปลี่ยนธีม หน้าจอเหล่านี้จะรับสีพื้นหลัง ข้อความ สีเน้น และสีแดงของธีมนั้นมาใช้ และใช้ภาพของธีมเองแทนโลโก้ Omarchy หากธีมมีภาพดังกล่าว จึงไม่มีดีไซน์ปลดล็อกแยกต่างหากให้เลือก ธีมยังสามารถมีภาพสำหรับหน้าจอปิดเครื่องได้อีกด้วย บน Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ ไม่ว่าจะใช้ธีมใดก็ตาม

![หน้าจอรหัสผ่านไดรฟ์ในสามธีม แต่ละธีมมีโลโก้ Omarchy และช่องรหัสผ่านในสีของธีมนั้น](images/themes-login.webp)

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
