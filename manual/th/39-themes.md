# ธีม

ธีมหนึ่งชุดจะกำหนดสีและพื้นหลังของทั้งระบบในคราวเดียว Omarchy มาพร้อมธีมสวย ๆ ยี่สิบสามธีม คุณสามารถเลือกสลับระหว่างธีมเหล่านี้ได้ผ่าน _Appearance > Theme_ ในเมนู Omarchy (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมโดยใช้ `Super + Ctrl + T`

ธีมแต่ละชุดจะกำหนดสไตล์ให้กับเดสก์ท็อป เทอร์มินัล Neovim, Activity Monitor (btop), เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และเชลล์ Omarchy ทั้งหมด ไม่ว่าจะเป็นแถบบน เมนู การแจ้งเตือน ป๊อปอัปปรับระดับเสียงและความสว่าง และหน้าจอล็อก สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตัวเองผ่าน _Appearance > Themes_ ภายในแอป

ธีมต่าง ๆ มีชุดภาพพื้นหลังที่คุณสามารถเลือกสลับได้โดยใช้ `Super + Ctrl + W` ดู [พื้นหลัง](40-backgrounds.md) สำหรับวิธีเพิ่มภาพของคุณเอง

คุณสามารถค้นหาธีมเพิ่มเติมได้อีกบน [หน้าธีมพิเศษ](https://omarchy.org/themes/) หรือแม้แต่ [สร้างธีมของคุณเอง](43-making-your-own-theme.md)

### เคอร์เซอร์ของเมาส์

เปิด _Appearance > Cursors_ เพื่อดูตัวอย่างชุดต่าง ๆ ในสีปัจจุบันของคุณ **Kite** มีตัวชี้แบบพับและวงแหวนหมุน **Arcade** จับคู่ขอบแบบขั้นบันไดและนาฬิกาทรายแบบพิกเซลเข้ากับไอคอน Arcade ทั้งสองชุดจะเปลี่ยนตามสีของคุณเมื่อคุณเปลี่ยนธีม เลือก **Adwaita** เพื่อกลับไปใช้เคอร์เซอร์มาตรฐาน

ธีมเคอร์เซอร์ที่คุณติดตั้งเอง จากแพ็กเกจ หรือลงใน `~/.local/share/icons` จะปรากฏในตัวเลือกเดียวกันพร้อมตัวอย่างของตัวเอง โดยจะคงสีของตัวเองไว้

คุณยังสามารถรัน `omarchy cursors list`, `omarchy cursors current` และ `omarchy cursors set Kite` ได้อีกด้วย ติดตั้งชุดหนึ่งจาก Git repository ภายใต้ _Install > Style > Cursors_ หรือด้วย `omarchy cursors install <git-url>` หากต้องการลบออก ให้ใช้ _Remove > Cursors_ หรือ `omarchy cursors remove <name>` การลบชุดที่ใช้งานอยู่จะนำ Adwaita กลับมา

ตัวชี้บนเดสก์ท็อปจะเปลี่ยนทันที หากหน้าต่างใดยังแสดงตัวชี้เดิมอยู่ ให้ปิดแล้วเปิดแอปนั้นใหม่จากตัวเปิดแอป แอป Qt, Electron, XWayland และ Flatpak อาจคงเคอร์เซอร์ที่โหลดไว้ตอนเริ่มต้นเอาไว้ต่อไป เทอร์มินัลที่คุณเปิดค้างไว้อยู่แล้วอาจส่งต่อตัวเลือกเดิมไปยังกระบวนการลูกของมันได้

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและในด็อกจะถูกวาดด้วยสีของธีมของคุณ จึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านี้มาจากชุดไอคอน ซึ่งคุณเลือกแยกต่างหากจากธีมภายใต้ _Appearance > Icons_ จากตัวอย่างของแต่ละชุด ด้วยวิธีเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมาจะถูกวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของตัวเอง อย่าง Chrome, HEY หรือ YouTube จะคงรูปร่างไว้และรับสีของธีมมาใช้
- _Arcade_ วาดแอปเดียวกันเหล่านั้นเป็นพิกเซลอาร์ต 8-bit เหมือนอย่างที่เครื่องเกมคอนโซลรุ่นเก่าทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปให้มา

#### การติดตั้งและการสร้างชุดไอคอน

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นสร้างไว้ได้ด้วย _Install > Style > Icons_ (หรือ `omarchy icons install <git url>`) และลบออกอีกครั้งภายใต้ _Remove > Icons_ ส่วน _Update > Extra Icons_ จะดึงเวอร์ชันล่าสุดของชุดต่าง ๆ ที่คุณติดตั้งไว้

หากต้องการสร้างชุดของคุณเอง ให้วางไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` โดยใช้หนึ่งไฟล์ต่อหนึ่งแอป และตั้งชื่อตามบรรทัด `Icon=` ในไฟล์ `.desktop` ของแอปนั้น (รายการตัวเปิดแอปของแอป):

- ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามสภาพที่เป็นอยู่
- ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม: เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ตรงตำแหน่งที่ควรใส่สี
- เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดภาพตัวอย่างขึ้นจากไอคอนของคุณ

ชุดเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดี หากต้องการเปลี่ยนไอคอนเพียงอันเดียวของชุดเริ่มต้น ให้วางเวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ขอรหัสผ่านไดรฟ์ของคุณตอนเครื่องเริ่มทำงาน และหน้าจอเข้าสู่ระบบ จะเปลี่ยนตามธีมด้วย ทุกครั้งที่คุณสลับธีม หน้าจอเหล่านั้นจะรับพื้นหลัง ข้อความ สีเน้น และสีแดงของธีมมาใช้ จึงไม่มีดีไซน์สำหรับการปลดล็อกแยกต่างหากให้ต้องเลือก บน Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ไม่ว่าจะใช้ธีมใดก็ตาม

![หน้าจอรหัสผ่านไดรฟ์ในสามธีม โดยแต่ละธีมมีโลโก้ Omarchy และช่องกรอกรหัสผ่านในสีของธีมนั้น](images/themes-login.webp)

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
