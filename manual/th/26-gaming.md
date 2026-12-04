# การเล่นเกม

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่มีไว้เพื่อความสนุกด้วย และอะไรจะสนุกไปกว่าการเล่นเกม? Omarchy มาพร้อมชุดตัวเลือกสำหรับการเล่นเกมครบครัน — Steam และ RetroArch สำหรับการเล่นแบบเนทีฟและแบบเรโทร, Epic Games Launcher, Battle.net, Lutris และ Heroic สำหรับร้านค้าที่ไม่ใช่ Steam, Moonlight สำหรับการสตรีมจาก PC, Xbox Cloud Gaming + NVIDIA GeForce NOW สำหรับคลาวด์ แถมด้วย Minecraft ที่อยู่ยงคงกระพัน

ต้องขอบคุณผลงานอันน่าทึ่งของ Valve บน [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้บน Linux หลายหมื่นเกมแล้ว อ้อ แล้วรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) จริง ๆ แล้วรัน Arch!

โปรแกรมติดตั้งเกมทั้งหมดอยู่ภายใต้ _Install > Gaming_ ในเมนู Omarchy (`Super + Space`) หากเมื่อใดคุณต้องการยกเลิกการติดตั้ง ให้ใช้ _Remove > Gaming_ ส่วน Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris และ Heroic มีให้เฉพาะบนเครื่อง x86 เท่านั้น

ขณะที่เกมมีโฟกัส เคอร์เซอร์เมาส์จะหลบทางให้: มันจะซ่อนหลังจากนิ่งอยู่สองสามวินาที และจะกลับมาเมื่อคุณขยับเมาส์ สะดวกดีเวลาคุณเล่นด้วยคอนโทรลเลอร์

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) โดยเลือก _Install > Gaming > Steam_ จากเมนู Omarchy (`Super + Space`)

หลังจากติดตั้งแล้ว คุณจะสามารถเปิด Steam ด้วย `Super + Space` ได้

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และมันจะไม่แสดงสัญญาณภาพใด ๆ ให้เห็นเลยว่ากำลังโหลดอยู่

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) โดยเลือก _Install > Gaming > Epic Games_ จากเมนู Omarchy (`Super + Space`)

### Fortnite

Fortnite รันบน Omarchy ในเวอร์ชัน Linux beta ของ Epic บน PC ที่ใช้ Intel และ AMD ที่ตั้งค่า Secure Boot ไว้:

1. ตั้งค่า [Secure Boot](48-security.md#secure-boot)
2. ติดตั้ง Epic Games Launcher, ลงชื่อเข้าใช้ และติดตั้ง Fortnite
3. เริ่ม Fortnite และทำตามข้อความแจ้งของ Easy Anti-Cheat ที่ปรากฏ

ทัวร์นาเมนต์ยังใช้ไม่ได้ใน Linux beta ในขณะนี้ ดู [คำถามที่พบบ่อยเกี่ยวกับ Linux beta ของ Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) โดยเลือก _Install > Gaming > RetroArch_ จากเมนู Omarchy (`Super + Space`) มันมาพร้อมชุด libretro cores ครบถ้วน ดังนั้นระบบคลาสสิกทั้งหมดจึงครอบคลุมหมด

RetroArch ได้รับการกำหนดค่าล่วงหน้าอย่างสมบูรณ์ด้วยเชเดอร์ CRT Royale ที่สวยงาม เพื่อลุคเรโทรที่สมบูรณ์แบบ เมนูของมันคือภาพพระอาทิตย์ตกแบบพิกเซลอาร์ตเหนือกริดนีออน วาดด้วยสีของธีมปัจจุบันของคุณ พร้อมภาพหน้ากล่องอยู่ข้างแต่ละเกมเมื่อคุณสแกน ROMs ของคุณแล้ว สลับธีม แล้วเมนูจะตามไปด้วยในครั้งถัดไปที่คุณเริ่ม RetroArch

วิธีเริ่มต้น:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROMs ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch ด้วย `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังทำให้เกมโปรดมีรายการของตัวเองในตัวเปิดแอปได้ด้วย _Install > Gaming > RetroArch Game Launcher_ ซึ่งให้คุณเลือก core และ ROM และกระโดดเข้าสู่เกมโดยตรงจาก `Super + Space`

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming โดยเลือก _Install > Gaming > Xbox Cloud Gaming_ จากเมนู Omarchy (`Super + Space`) มัน "แค่" เป็นเว็บแอปสำหรับบริการนี้ แต่มันเริ่มทำงานได้เร็วและรันได้ยอดเยี่ยมที่ 1080p

ในพื้นที่ที่บริการนี้ให้บริการ Fortnite สตรีมฟรีด้วยบัญชี Microsoft และแผน Game Pass ที่มีการเล่นผ่านคลาวด์จะเปิดแค็ตตาล็อกที่เหลือให้เล่น

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ติดตั้งบริการเกมบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) โดยเลือก _Install > Gaming > NVIDIA GeForce NOW_ จากเมนู Omarchy (`Super + Space`) อีกหนึ่งวิธีที่ยอดเยี่ยมในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ติดตั้ง Minecraft โดยเลือก _Install > Gaming > Minecraft_ จากเมนู Omarchy (`Super + Space`)

เช่นเดียวกับ Steam โปรดทราบว่าอาจใช้เวลาสักพักหลังจากลงชื่อเข้าใช้หรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่ได้รับสัญญาณใด ๆ ขณะที่กำลังรอ

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

คอนโทรลเลอร์ Xbox ใช้งานได้เลย เสียบด้วยสาย USB หรือจับคู่ผ่าน Bluetooth (`Super + Ctrl + B`)

หากคอนโทรลเลอร์ไร้สายยังคงกะพริบหลังจับคู่ ให้รัน _Install > Gaming > Xbox Controllers_ จากเมนู Omarchy (`Super + Space`) หากมีรายการนั้นอยู่ จากนั้นลืมคอนโทรลเลอร์แล้วจับคู่ใหม่อีกครั้ง อุปกรณ์ Bluetooth อื่น ๆ อาจต้องจับคู่ใหม่เช่นกัน

หากคุณติดตั้งเคอร์เนลอื่นหรือระงับเคอร์เนลของ Omarchy ไม่ให้อัปเดต _Install > Gaming > Xbox Controllers_ จะเพิ่มการรองรับ Bluetooth สำหรับใช้เมื่อปิด Secure Boot หากต้องการสลับไปใช้ไดรเวอร์ที่ลงนาม ให้กลับไปใช้เพียงเคอร์เนลของ Omarchy ปล่อยให้มันอัปเดต จากนั้นรัน `omarchy install gaming xbox-controllers`

## Gaming Tools

ติดตั้ง MangoHud, Gamescope และ GameMode ในคราวเดียวโดยเลือก _Install > Gaming > Gaming Tools_ จากเมนู Omarchy (`Super + Space`) ใช้พวกมันจากตัวเลือกการเปิดเกมของเกมใน Steam หรือตัวเปิดเกมอื่น: `MANGOHUD=1 %command%` แสดงโอเวอร์เลย์พร้อม FPS และเวลาเฟรม, `gamemoderun %command%` ให้ความสำคัญด้าน CPU แก่เกม และ `gamescope -f -- %command%` รันเกมในไมโครคอมโพซิเตอร์ของตัวเอง ออกจากระบบแล้วเข้าสู่ระบบอีกครั้งหลังติดตั้ง เพื่อให้ GameMode สามารถใช้การเพิ่มลำดับความสำคัญได้

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอนต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) โดยเลือก _Install > Gaming > Moonlight_ จากเมนู Omarchy (`Super + Space`) แล้วคุณจะสามารถสตรีมเกมจาก PC ที่ใช้ Windows ซึ่งรัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

หากเครื่องทั้งสองเชื่อมต่อแบบมีสาย สตรีมจะให้ความรู้สึกเหมือนเล่นในเครื่อง ตั้งค่าความละเอียดแบบเนทีฟ, 120Hz และบิตเรตสูงสุด แล้วคุณจะสามารถเล่นเกมที่มีเฉพาะบน Windows อย่าง Valorant หรือ Call of Duty จากเดสก์ท็อป Omarchy ของคุณได้

คุณยังเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้ด้วยการรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตการสตรีม Moonlight สำหรับ LAN และ Tailscale ของคุณ

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) โดยเลือก _Install > Gaming > Battle.net_ จากเมนู Omarchy (`Super + Space`) สิ่งนี้มอบเกมอย่าง Diablo, Starcraft และ World of Warcraft ให้คุณในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton — ไม่ต้องใช้ Steam, Lutris หรือ Heroic

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) โดยเลือก _Install > Gaming > Lutris_ จากเมนู Omarchy (`Super + Space`) Lutris คือวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีโปรแกรมติดตั้งของตัวเองอยู่ข้างต้น

การติดตั้งค่อนข้างไม่ราบรื่นนักและดูเหมือนไม่มีอะไรเกิดขึ้นในบางช่วง — แค่ใจเย็น ๆ มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) โดยเลือก _Install > Gaming > Heroic Launcher_ จากเมนู Omarchy (`Super + Space`) Heroic เป็นตัวเปิดเกมแบบโอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และมันสามารถรันคลัง Epic Games ของคุณได้เช่นกัน

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและไม่ราบรื่นขณะติดตั้งเกม ให้เวลามันหน่อย
