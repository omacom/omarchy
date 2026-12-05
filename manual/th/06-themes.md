# ธีม

Omarchy มาพร้อมกับธีมที่สวยงามถึงยี่สิบสามธีม คุณสามารถเลือกสลับระหว่างธีมเหล่านี้ได้ผ่าน _ลักษณะที่ปรากฏ > ธีม_ ใน Omarchy Menu (`Super + Space`) หรือกระโดดตรงไปยังตัวเลือกธีมได้เลยโดยใช้ `Super + Ctrl + T`

แต่ละธีมกำหนดสไตล์ให้กับเดสก์ท็อป เทอร์มินัล neovim หน้าจอกิจกรรม (btop) เบราว์เซอร์ของคุณ (Chrome, Chromium, Edge หรือ Brave) และ Omarchy shell ทั้งหมด ได้แก่ แถบด้านบน เมนู การแจ้งเตือน OSD และหน้าจอล็อก (สำหรับ Obsidian คุณต้องเลือกธีม Omarchy ด้วยตนเองผ่าน _ลักษณะที่ปรากฏ > ธีม_ ภายในแอป)

ธีมต่าง ๆ มีชุดภาพพื้นหลังที่คุณสามารถเลือกสลับระหว่างภาพเหล่านั้นได้โดยใช้ `Super + Ctrl + W`

คุณสามารถค้นหาธีมเพิ่มเติมได้ที่ [หน้า extra themes](https://omarchy.org/themes/) หรือแม้แต่ [สร้างธีมของคุณเอง](43-making-your-own-theme.md)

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### ไอคอนแอป

ไอคอนในตัวเปิดแอปและ dock ถูกวาดด้วยสีของธีมของคุณ ดังนั้นไอคอนจึงเปลี่ยนไปพร้อมกับธีม ไอคอนเหล่านั้นมาจากชุดไอคอน ซึ่งคุณเลือกแยกต่างหากจากธีมภายใต้ _ลักษณะที่ปรากฏ > ไอคอน_ จากภาพตัวอย่างของแต่ละชุด ด้วยวิธีเดียวกับที่คุณเลือกธีม:

- _Papercraft_ เป็นค่าเริ่มต้น: ทุกอย่างที่ติดตั้งมาจะถูกวาดในสไตล์เดียวกัน แอปที่เป็นที่รู้จักจากโลโก้ของมัน เช่น Chrome, HEY หรือ YouTube จะคงรูปทรงของโลโก้ไว้และนำสีของธีมไปใช้
- _Arcade_ วาดแอปเดียวกันเป็นศิลปะพิกเซล 8-bit ราวกับที่เครื่องเกมคอนโซลรุ่นเก่าจะทำ
- _Original_ แสดงทุกแอปด้วยไอคอนที่ผู้สร้างแอปนั้นให้มา

คุณสามารถติดตั้งชุดไอคอนที่คนอื่นสร้างขึ้นได้ด้วย _ติดตั้ง > สไตล์ > ไอคอน_ (หรือ `omarchy icons install <git url>`) และลบออกอีกครั้งภายใต้ _ลบออก > ไอคอน_ _อัปเดต > ไอคอนเสริม_ จะดึงเวอร์ชันล่าสุดของชุดต่าง ๆ ที่คุณติดตั้งไว้มาให้

ในการสร้างชุดของคุณเอง ให้วางไอคอนของคุณไว้ใน `~/.config/omarchy/icons/<name>/` หนึ่งไฟล์ต่อหนึ่งแอป โดยตั้งชื่อตามบรรทัด `Icon=` ของไฟล์ `.desktop` ของแอปนั้น ไฟล์ที่ลงท้ายด้วย `.svg` จะแสดงตามที่เป็นอยู่ทุกประการ ไฟล์ที่ลงท้ายด้วย `.svg.tpl` จะถูกวาดด้วยสีของธีม: เขียน `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` หรือ `{{ icon_orange }}` ในตำแหน่งที่ควรใส่สี ชุดค่าเริ่มต้นใน `/usr/share/omarchy/icons/papercraft/` เป็นจุดเริ่มต้นที่ดีสำหรับการต่อยอด เพิ่ม `preview.png` เพื่อแสดงชุดของคุณในตัวเลือก หากไม่มี Omarchy จะวาดภาพตัวอย่างจากไอคอนของคุณเอง ในการเปลี่ยนไอคอนเพียงอันเดียวของชุดค่าเริ่มต้น ให้วางเวอร์ชันของคุณไว้ใน `~/.config/omarchy/icons/papercraft/`

### การบูตและการเข้าสู่ระบบ

หน้าจอที่ขอรหัสผ่านไดรฟ์ของคุณเมื่อคอมพิวเตอร์เริ่มทำงาน และหน้าจอเข้าสู่ระบบ ก็ตามธีมไปด้วยเช่นกัน ทุกครั้งที่คุณเปลี่ยนธีม หน้าจอเหล่านั้นจะรับภาพพื้นหลัง ข้อความ สีเน้น และสีแดงของธีมไปใช้ ดังนั้นจึงไม่มีดีไซน์สำหรับปลดล็อกแยกต่างหากให้ต้องเลือก บน Mac ที่ใช้ Apple Silicon หน้าจอรหัสผ่านไดรฟ์จะคงรูปลักษณ์เริ่มต้นของ Omarchy ไว้ ไม่ว่าจะใช้ธีมใดก็ตาม
