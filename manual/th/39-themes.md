# ธีม

ธีมหนึ่งชุดจะกำหนดสีและพื้นหลังของทั้งระบบในครั้งเดียว Omarchy มาพร้อมธีมที่สวยงามยี่สิบสามธีม คุณสามารถเลือกระหว่างธีมเหล่านี้ได้ผ่าน _ลักษณะที่ปรากฏ > ธีม > เลือก_ ในเมนู Omarchy (`Super + Space`) หรือตรงไปที่ตัวเลือกธีมได้โดยตรงด้วย `Super + Ctrl + T`

แต่ละธีมจะกำหนดสไตล์ให้กับเดสก์ท็อป เทอร์มินัล Neovim Activity Monitor (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และ Omarchy shell ทั้งหมด ได้แก่ แถบด้านบน เมนู การแจ้งเตือน ป๊อปอัปเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _ลักษณะที่ปรากฏ > ธีม_ ภายในแอป

ธีมมีชุดภาพพื้นหลังที่คุณสามารถเลือกสลับได้โดยใช้ `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) เพื่อเพิ่มภาพของคุณเอง

คุณสามารถค้นหาธีมเพิ่มเติมได้ที่ [หน้า extra themes](https://omarchy.org/themes/) หรือแม้แต่ [สร้างธีมของคุณเอง](43-making-your-own-theme.md)

### เคอร์เซอร์เมาส์

เปิด _ลักษณะที่ปรากฏ > เคอร์เซอร์ > เลือก_ เพื่อดูตัวอย่างชุดเคอร์เซอร์ในสีปัจจุบันของคุณ **Kite** ซึ่งเป็นค่าเริ่มต้น มีตัวชี้แบบพับและวงแหวนหมุน **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายพิกเซลเข้ากับไอคอน Arcade **Monolith** เป็นแบบที่ดูสุขุม เป็นทรงลิ่มไม่มีหาง ขอบตรงและมุมแข็งตลอดทั้งชุด และมีวงแหวนที่ทำจากบล็อกสำหรับการรอ ทั้งสามชุดจะตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจหรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมตัวอย่างของตัวเอง ชุดเหล่านั้นจะคงสีของตัวเองไว้

คุณสามารถรัน `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้เช่นกัน ติดตั้งชุดเคอร์เซอร์จาก Git repository ได้ภายใต้ _ลักษณะที่ปรากฏ > เคอร์เซอร์ > ติดตั้ง_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบออก ให้ใช้ _ลักษณะที่ปรากฏ > เคอร์เซอร์ > ลบ_ หรือ `omarchy cursors remove <name>` การลบชุดที่ใช้งานอยู่จะนำ Kite กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างยังคงแสดงตัวชี้อันก่อน ให้ปิดแล้วเปิดแอปใหม่จากตัวเปิดแอป แอป Qt, Electron, XWayland และ Flatpak อาจเก็บเคอร์เซอร์ที่โหลดไว้ตอนเริ่มต้นเอาไว้ เทอร์มินัลที่คุณเปิดไว้ก่อนแล้วอาจส่งตัวเลือกก่อนหน้าไปให้โปรเซสลูกของมัน

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและ dock จะถูกวาดด้วยสีของธีมของคุณ พวกมันจึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกจากธีมได้ภายใต้ _ลักษณะที่ปรากฏ > ไอคอน > เลือก_ จากตัวอย่างของแต่ละชุด ในแบบเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น ทุกอย่างที่ติดตั้งมาจะถูกวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน เช่น Chrome, HEY หรือ YouTube จะคงรูปร่างไว้และรับสีของธีมมาใช้
- _Arcade_ วาดแอปเดียวกันออกมาเป็นศิลปะพิกเซลแบบ 8-bit เหมือนที่เครื่องเกมคอนโซลสมัยเก่าจะทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปให้มา

#### การติดตั้งและสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นทำไว้ได้ด้วย _ลักษณะที่ปรากฏ > ไอคอน > ติดตั้ง_ (หรือ `omarchy icons install <git url>`) และลบออกได้อีกครั้งภายใต้ _ลักษณะที่ปรากฏ > ไอคอน > ลบ_ _ลักษณะที่ปรากฏ > ไอคอน > อัปเดต_ จะดึงเวอร์ชันล่าสุดของชุดที่คุณติดตั้งไว้

หากต้องการสร้างชุดของคุณเอง ให้วางไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ในไฟล์ `.desktop` ของแอป (รายการในตัวเปิดแอปของแอปนั้น):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม ให้เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่ต้องใส่สี
- เพิ่มไฟล์ `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดตัวอย่างจากไอคอนของคุณเอง

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเพียงอันเดียวของชุดเริ่มต้น ให้วางเวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ถามรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็ตามธีมเช่นกัน ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านั้นจะรับพื้นหลัง ข้อความ สีเน้น และสีแดงของธีมมาใช้ จึงไม่มีรูปแบบการปลดล็อกแยกต่างหากให้ต้องเลือก บนเครื่อง Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ ไม่ว่าจะใช้ธีมใดก็ตาม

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
