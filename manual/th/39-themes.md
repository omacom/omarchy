# ธีม

ธีมหนึ่งชุดจะกำหนดสีและพื้นหลังของทั้งระบบในคราวเดียว Omarchy มาพร้อมธีมสวย ๆ ยี่สิบสามธีม คุณสามารถเลือกระหว่างธีมเหล่านี้ได้ผ่าน _ลักษณะที่ปรากฏ > ธีม > เลือก_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมด้วย `Super + Ctrl + T`

ธีมแต่ละชุดจะจัดแต่งเดสก์ท็อป, เทอร์มินัล, Neovim, Activity Monitor (btop), เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และ Omarchy shell ทั้งหมด: แถบด้านบน, เมนู, การแจ้งเตือน, ป๊อปอัประดับเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _ลักษณะที่ปรากฏ > ธีม_ ภายในแอป

ธีมมีชุดภาพพื้นหลังที่คุณเลือกสลับระหว่างกันได้ด้วย `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับการเพิ่มภาพของคุณเอง

คุณจะพบธีมเพิ่มเติมอีกได้ที่ [หน้าเว็บธีมเสริม](https://omarchy.org/themes/) หรือแม้แต่ [สร้างธีมของคุณเอง](43-making-your-own-theme.md)

### เคอร์เซอร์เมาส์

เปิด _ลักษณะที่ปรากฏ > เคอร์เซอร์ > เลือก_ เพื่อดูตัวอย่างชุดต่าง ๆ ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนหมุน **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายแบบพิกเซลเข้ากับไอคอน Arcade ทั้งสองชุดจะใช้สีตามคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมภาพตัวอย่างของตัวเอง ชุดเหล่านั้นจะคงสีของตัวเองไว้

คุณยังรัน `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้อีกด้วย ติดตั้งชุดจาก Git repository ได้ที่ _ลักษณะที่ปรากฏ > เคอร์เซอร์ > ติดตั้ง_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบออก ให้ใช้ _ลักษณะที่ปรากฏ > เคอร์เซอร์ > ลบออก_ หรือ `omarchy cursors remove <name>` การลบชุดที่ใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างใดยังแสดงตัวชี้ก่อนหน้าอยู่ ให้ปิดแล้วเปิดแอปนั้นใหม่จากตัวเปิดแอป แอป Qt, Electron, XWayland และ Flatpak อาจคงเคอร์เซอร์ที่โหลดไว้ตอนเริ่มต้นต่อไป เทอร์มินัลที่คุณเปิดไว้อยู่แล้วอาจส่งตัวเลือกก่อนหน้าไปให้โปรเซสลูกของมัน

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและ dock จะวาดด้วยสีของธีมของคุณ จึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านั้นมาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมได้ที่ _ลักษณะที่ปรากฏ > ไอคอน > เลือก_ จากภาพตัวอย่างของแต่ละชุด ในแบบเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมาจะวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ เช่น Chrome, HEY หรือ YouTube จะคงรูปทรงไว้และรับสีของธีมไปใช้
- _Arcade_ วาดแอปเดียวกันเป็นศิลปะพิกเซล 8-bit แบบที่เครื่องเกมคอนโซลยุคเก่าทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปให้มา

#### การติดตั้งและการสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นทำไว้ได้ด้วย _ลักษณะที่ปรากฏ > ไอคอน > ติดตั้ง_ (หรือ `omarchy icons install <git url>`) และลบออกได้อีกครั้งที่ _ลักษณะที่ปรากฏ > ไอคอน > ลบออก_ _ลักษณะที่ปรากฏ > ไอคอน > อัปเดต_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้

หากต้องการสร้างชุดของคุณเอง ให้ใส่ไอคอนไว้ใน `~/.config/omarchy/icons/<name>/` แอปละหนึ่งไฟล์ โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอป (รายการตัวเปิดแอปของแอป):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะวาดด้วยสีของธีม: เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่ควรเป็นสี
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดภาพตัวอย่างจากไอคอนของคุณ

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเดียวของชุดเริ่มต้น ให้ใส่เวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ถามรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ จะใช้ธีมตามไปด้วย ทุกครั้งที่คุณเปลี่ยนธีม หน้าจอเหล่านั้นจะรับพื้นหลัง, ข้อความ, สีเน้น และสีแดงของธีมไปใช้ จึงไม่มีดีไซน์ปลดล็อกแยกต่างหากให้เลือก บน Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ไม่ว่าจะใช้ธีมใดก็ตาม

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
