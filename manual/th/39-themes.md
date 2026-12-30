# ธีม

ธีมจะกำหนดสีและพื้นหลังของทั้งระบบพร้อมกันในคราวเดียว Omarchy มาพร้อมธีมที่สวยงามถึงยี่สิบแปดธีม คุณสามารถเลือกระหว่างธีมเหล่านี้ได้ผ่าน _รูปลักษณ์ > ธีม > เลือก_ ในเมนู Omarchy (`Super + Space`) หรือตรงไปที่ตัวเลือกธีมได้โดยตรงด้วย `Super + Ctrl + T`

แต่ละธีมจะจัดแต่งเดสก์ท็อป เทอร์มินัล Neovim Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และเชลล์ Omarchy ทั้งหมด ได้แก่ แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัปเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _รูปลักษณ์ > ธีม_ ภายในแอป

ธีมมีชุดภาพพื้นหลังให้คุณเลือกสลับได้ด้วย `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มพื้นหลังของคุณเอง

_Vintage Machines_ เป็นการ์ดเฉพาะของตัวเองที่อยู่ใกล้ตอนท้าย กด `Enter` เพื่อเปิดและเลือกจาก _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ และ _Omac OS X_ ซึ่งจะเปลี่ยนเดสก์ท็อปทั้งหมดให้กลายเป็นคอมพิวเตอร์อีกเครื่องหนึ่ง พร้อมไอคอน ตัวชี้ แถบชื่อเรื่อง แถบ โปรแกรมพักหน้าจอ และหน้าจอล็อกของตัวเอง กด `Escape` เพื่อย้อนกลับ

การ์ดสุดท้าย _More themes_ จะเปิดธีมที่ชุมชนสร้างไว้บน [themes.omarchy.org](https://themes.omarchy.org) พิมพ์เพื่อค้นหา และกด `Enter` เพื่อติดตั้งธีมที่คุณเลือกและสลับไปใช้ธีมนั้น _รูปลักษณ์ > ธีม > อัปเดต_ จะรับเวอร์ชันใหม่ล่าสุดของธีมเหล่านั้น คุณยังสามารถ [สร้างธีมของคุณเอง](43-making-your-own-theme.md) ได้อีกด้วย

### เคอร์เซอร์ของเมาส์

เปิด _รูปลักษณ์ > เคอร์เซอร์ > เลือก_ เพื่อดูตัวอย่างชุดเคอร์เซอร์ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนที่หมุนอยู่ **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายแบบพิกเซลเข้ากับไอคอน Arcade **Monolith** เป็นแบบที่เรียบง่ายที่สุด คือลิ่มไม่มีหาง ขอบตรง และมุมแข็งตลอดทั้งชุด และวงแหวนบล็อกสำหรับสถานะรอ ทั้งสามชุดจะตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมตัวอย่างของตัวเอง ชุดเหล่านั้นจะคงสีของตัวเองไว้

คุณยังสามารถรัน `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้อีกด้วย ติดตั้งชุดเคอร์เซอร์จากที่เก็บ Git ภายใต้ _รูปลักษณ์ > เคอร์เซอร์ > ติดตั้ง_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบชุดหนึ่งออก ให้ใช้ _รูปลักษณ์ > เคอร์เซอร์ > ลบ_ หรือ `omarchy cursors remove <name>` การลบชุดที่ใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างยังคงแสดงตัวชี้แบบก่อนหน้า ให้ออกจากแอปและเปิดแอปอีกครั้งจากตัวเปิดแอป แอป Qt, Electron, XWayland และ Flatpak อาจคงเคอร์เซอร์ที่โหลดไว้ตอนเริ่มต้นเอาไว้ต่อไป เทอร์มินัลที่คุณเปิดค้างไว้อยู่แล้วอาจส่งตัวเลือกก่อนหน้าไปยังโปรเซสลูกของมันได้

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและด็อกจะถูกวาดด้วยสีของธีมของคุณ ดังนั้นไอคอนจะเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมภายใต้ _รูปลักษณ์ > ไอคอน > เลือก_ จากตัวอย่างของแต่ละชุด ในแบบเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น คือทุกอย่างที่ติดตั้งมาจะถูกวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน เช่น Chrome, HEY หรือ YouTube จะคงรูปร่างของโลโก้ไว้และรับสีของธีมมาใช้
- _Arcade_ วาดแอปเดียวกันเป็นศิลปะพิกเซล 8-bit เหมือนที่เครื่องเล่นเกมคอนโซลรุ่นเก่าจะทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปให้มา

#### การติดตั้งและการสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นสร้างไว้ได้ด้วย _รูปลักษณ์ > ไอคอน > ติดตั้ง_ (หรือ `omarchy icons install <git url>`) และลบออกอีกครั้งได้ภายใต้ _รูปลักษณ์ > ไอคอน > ลบ_ ส่วน _รูปลักษณ์ > ไอคอน > อัปเดต_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้

หากต้องการสร้างชุดของคุณเอง ให้ใส่ไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอป (รายการในตัวเปิดแอปของแอป):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม ให้เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่ควรเป็นสี
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มีไฟล์นี้ Omarchy จะวาดตัวอย่างจากไอคอนของคุณ

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเพียงรายการเดียวของชุดเริ่มต้น ให้ใส่เวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ขอรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ จะตามธีมเช่นกัน ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านี้จะรับพื้นหลัง สีข้อความ สีเน้น และสีแดงของธีมมาใช้ และใช้ภาพของธีมเองแทนโลโก้ Omarchy หากธีมมีภาพนั้น ดังนั้นจึงไม่มีดีไซน์การปลดล็อกแยกต่างหากให้เลือก ธีมยังสามารถมีภาพสำหรับหน้าจอปิดเครื่องได้อีกด้วย บนเครื่อง Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ไม่ว่าจะใช้ธีมใดก็ตาม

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
