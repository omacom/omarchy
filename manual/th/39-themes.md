# ธีม

ธีมหนึ่งชุดจะกำหนดสีและพื้นหลังของทั้งระบบพร้อมกันในคราวเดียว Omarchy มาพร้อมธีมสวย ๆ ยี่สิบสามธีม คุณสามารถเลือกระหว่างธีมเหล่านั้นได้ผ่าน _ลักษณะที่ปรากฏ > ธีม > เลือก_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมได้ด้วย `Super + Ctrl + T`

แต่ละธีมจะกำหนดสไตล์ให้เดสก์ท็อป เทอร์มินัล Neovim, Activity Monitor (btop), เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และ Omarchy shell ทั้งหมด: แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัประดับเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _ลักษณะที่ปรากฏ > ธีม_ ภายในแอป

ธีมแต่ละชุดมีชุดภาพพื้นหลังที่คุณเลือกสลับระหว่างกันได้ด้วย `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มภาพของคุณเอง

การ์ดใบสุดท้าย _ธีมเพิ่มเติม_ จะเปิดธีมที่ชุมชนสร้างไว้บน [themes.omarchy.org](https://themes.omarchy.org) พิมพ์เพื่อค้นหา แล้วกด `Enter` เพื่อติดตั้งธีมที่คุณเลือกและสลับไปใช้ธีมนั้น _ลักษณะที่ปรากฏ > ธีม > อัปเดต_ จะดึงเวอร์ชันล่าสุดของธีมเหล่านั้น คุณยัง [สร้างธีมของคุณเอง](43-making-your-own-theme.md) ได้ด้วย

### เคอร์เซอร์เมาส์

เปิด _ลักษณะที่ปรากฏ > เคอร์เซอร์ > เลือก_ เพื่อดูตัวอย่างชุดเคอร์เซอร์ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนหมุน **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายพิกเซลเข้ากับไอคอน Arcade **Monolith** เป็นชุดที่เรียบขรึม: รูปลิ่มไม่มีหาง ขอบตรงและมุมแข็งตลอดทั้งชุด และวงแหวนที่ทำจากบล็อกสำหรับการรอ ทั้งสามชุดจะตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมตัวอย่างของตัวเอง ชุดเหล่านั้นจะคงสีของตัวเองไว้

คุณยังเรียกใช้ `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้ด้วย ติดตั้งชุดหนึ่งจากที่เก็บ Git ภายใต้ _ลักษณะที่ปรากฏ > เคอร์เซอร์ > ติดตั้ง_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบออก ให้ใช้ _ลักษณะที่ปรากฏ > เคอร์เซอร์ > ลบ_ หรือ `omarchy cursors remove <name>` การลบชุดที่ใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างใดยังแสดงตัวชี้แบบก่อนหน้า ให้ออกจากแอปแล้วเปิดใหม่จากตัวเปิดแอป แอป Qt, Electron, XWayland และ Flatpak อาจเก็บเคอร์เซอร์ที่โหลดไว้ตั้งแต่ตอนเริ่มทำงานต่อไป เทอร์มินัลที่คุณเปิดค้างไว้แล้วอาจส่งตัวเลือกก่อนหน้าไปให้โปรเซสลูกของมัน

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและด็อกจะถูกวาดด้วยสีของธีมของคุณ ดังนั้นไอคอนจะเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมภายใต้ _ลักษณะที่ปรากฏ > ไอคอน > เลือก_ จากตัวอย่างของแต่ละชุด ในแบบเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมา วาดในสไตล์เดียว แอปที่เป็นที่รู้จักจากโลโก้ของตัวเอง เช่น Chrome, HEY หรือ YouTube จะคงรูปทรงไว้และรับสีของธีมไปใช้
- _Arcade_ วาดแอปเดียวกันเป็นศิลปะพิกเซล 8-bit เหมือนที่เครื่องเกมคอนโซลยุคเก่าจะทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปให้มา

#### การติดตั้งและการสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นสร้างได้ด้วย _ลักษณะที่ปรากฏ > ไอคอน > ติดตั้ง_ (หรือ `omarchy icons install <git url>`) และลบออกอีกครั้งภายใต้ _ลักษณะที่ปรากฏ > ไอคอน > ลบ_ _ลักษณะที่ปรากฏ > ไอคอน > อัปเดต_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้

หากต้องการสร้างชุดของคุณเอง ให้ใส่ไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอปนั้น (รายการในตัวเปิดแอปของแอป):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม: เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่ควรเป็นสี
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดตัวอย่างจากไอคอนของคุณ

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเพียงหนึ่งรายการของชุดเริ่มต้น ให้ใส่เวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ถามรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็ตามธีมเช่นกัน ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านั้นจะรับพื้นหลัง ข้อความ สีเน้น และสีแดงของธีมไปใช้ และใช้ภาพของธีมเองแทนโลโก้ Omarchy หากธีมมีภาพนั้น ดังนั้นจึงไม่มีการออกแบบหน้าจอปลดล็อกแยกต่างหากให้ต้องเลือก ธีมหนึ่งชุดยังสามารถมีภาพสำหรับหน้าจอปิดเครื่องได้ด้วย บน Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ ไม่ว่าจะใช้ธีมใดก็ตาม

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
