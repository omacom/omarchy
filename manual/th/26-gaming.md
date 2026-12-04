# การเล่นเกม

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่ยังมีไว้เพื่อความสนุกด้วย และจะมีอะไรสนุกไปกว่าการเล่นเกมล่ะ? Omarchy มาพร้อมกับตัวเลือกสำหรับการเล่นเกมครบชุด — Steam และ RetroArch สำหรับการเล่นแบบ native และเกมเรโทร, Epic Games Launcher, Battle.net, Lutris และ Heroic สำหรับร้านค้าอื่นที่ไม่ใช่ Steam, Moonlight สำหรับการสตรีมจาก PC, Xbox Cloud Gaming + NVIDIA GeForce NOW สำหรับการเล่นบนคลาวด์ และยังมี Minecraft ที่อยู่ยงคงกระพันอีกด้วย

ต้องขอบคุณผลงานอันน่าทึ่งของ Valve กับ [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้บน Linux หลายหมื่นเกม อ้อ แล้วคุณรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) นั้นรัน Arch จริง ๆ!

โปรแกรมติดตั้งสำหรับเกมทั้งหมดอยู่ใน _Install > Gaming_ ในเมนูของ Omarchy (`Super + Space`) หากเมื่อใดคุณต้องการยกเลิกการติดตั้ง ให้ใช้ _Remove > Gaming_ Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris และ Heroic มีให้เฉพาะบนเครื่อง x86 เท่านั้น

ขณะที่เกมกำลังมีโฟกัส เคอร์เซอร์ของเมาส์จะหลบไปให้พ้นทาง โดยจะซ่อนตัวหลังจากอยู่นิ่ง ๆ สักสองสามวินาที และกลับมาเมื่อคุณขยับเมาส์ สะดวกมากเวลาคุณเล่นด้วยคอนโทรลเลอร์

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) โดยเลือก _Install > Gaming > Steam_ จากเมนูของ Omarchy (`Super + Space`)

หลังจากติดตั้งเสร็จ คุณจะเปิด Steam ได้ด้วย `Super + Space`

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และจะไม่มีสัญญาณภาพใด ๆ ให้เห็นเลยว่ากำลังโหลดอยู่

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) โดยเลือก _Install > Gaming > Epic Games_ จากเมนูของ Omarchy (`Super + Space`)

### Fortnite

Fortnite รันบน Omarchy ได้ใน Linux beta ของ Epic บน PC ที่ใช้ Intel และ AMD ที่ตั้งค่า Secure Boot ไว้แล้ว:

1. ตั้งค่า [Secure Boot](48-security.md#secure-boot)
2. ติดตั้ง Epic Games Launcher, ลงชื่อเข้าใช้ และติดตั้ง Fortnite
3. เริ่ม Fortnite และทำตามข้อความแจ้งของ Easy Anti-Cheat ที่ปรากฏ

ทัวร์นาเมนต์ยังเล่นใน Linux beta ไม่ได้ในตอนนี้ ดู [คำถามที่พบบ่อยเกี่ยวกับ Linux beta ของ Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) โดยเลือก _Install > Gaming > RetroArch_ จากเมนูของ Omarchy (`Super + Space`) มันมาพร้อมกับชุดคอร์ libretro ครบชุด จึงครอบคลุมระบบคลาสสิกทั้งหมด

RetroArch ได้รับการตั้งค่าล่วงหน้ามาอย่างสมบูรณ์พร้อมเชเดอร์ CRT Royale ที่สวยงาม เพื่อลุคเรโทรที่สมบูรณ์แบบ เมนูของมันเป็นภาพอาทิตย์ตกแบบ pixel-art เหนือกริดนีออน วาดด้วยสีของธีมปัจจุบันของคุณ พร้อมภาพหน้าปกอยู่ข้างแต่ละเกมเมื่อคุณสแกน ROM ของคุณแล้ว เปลี่ยนธีม แล้วเมนูจะเปลี่ยนตามในครั้งถัดไปที่คุณเริ่ม RetroArch

ในการเริ่มใช้งาน:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROM ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch ด้วย `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังสามารถกำหนดรายการเฉพาะของตัวเองในตัวเปิดแอปให้กับเกมโปรดได้ด้วย _Install > Gaming > RetroArch Game Launcher_ ซึ่งให้คุณเลือกคอร์และ ROM แล้วกระโดดเข้าเกมได้ทันทีจาก `Super + Space`

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming โดยเลือก _Install > Gaming > Xbox Cloud Gaming_ จากเมนูของ Omarchy (`Super + Space`) มันเป็น "แค่" เว็บแอปสำหรับบริการนี้ แต่เริ่มทำงานได้เร็วและรันได้ยอดเยี่ยมที่ 1080p

ในพื้นที่ที่มีบริการนี้ Fortnite สตรีมได้ฟรีด้วยบัญชี Microsoft และแพ็กเกจ Game Pass ที่มีการเล่นบนคลาวด์จะเปิดแค็ตตาล็อกส่วนที่เหลือให้เล่น

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ติดตั้งบริการเกมบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) โดยเลือก _Install > Gaming > NVIDIA GeForce NOW_ จากเมนูของ Omarchy (`Super + Space`) เป็นอีกวิธีที่ยอดเยี่ยมในการเล่นเกมที่เล่นแบบ native บน Linux ไม่ได้

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ติดตั้ง Minecraft โดยเลือก _Install > Gaming > Minecraft_ จากเมนูของ Omarchy (`Super + Space`)

เช่นเดียวกับ Steam โปรดทราบว่าอาจใช้เวลาสักพักหลังจากลงชื่อเข้าใช้หรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่มีสัญญาณตอบสนองใด ๆ ให้เห็นระหว่างที่รอ

 ![gaming-minecraft](images/gaming-minecraft.webp)

## คอนโทรลเลอร์ Xbox

คอนโทรลเลอร์ Xbox ใช้ได้เลยทันที เสียบด้วยสาย USB หรือจับคู่ผ่าน Bluetooth (`Super + Ctrl + B`)

หากคอนโทรลเลอร์ไร้สายยังคงกะพริบหลังจากจับคู่แล้ว ให้รัน _Install > Gaming > Xbox Controllers_ จากเมนูของ Omarchy (`Super + Space`) หากมีรายการนั้นอยู่ จากนั้นให้ลืมคอนโทรลเลอร์แล้วจับคู่ใหม่อีกครั้ง อุปกรณ์ Bluetooth อื่น ๆ อาจต้องจับคู่ใหม่ด้วยเช่นกัน

หากคุณติดตั้งเคอร์เนลอื่นหรือระงับการอัปเดตเคอร์เนลของ Omarchy ไว้ _Install > Gaming > Xbox Controllers_ จะเพิ่มการรองรับ Bluetooth สำหรับใช้งานโดยปิด Secure Boot ในการเปลี่ยนไปใช้ไดรเวอร์ที่ลงนามแล้ว ให้กลับไปใช้แค่เคอร์เนลของ Omarchy, ปล่อยให้มันอัปเดต แล้วรัน `omarchy install gaming xbox-controllers`

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอนต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) โดยเลือก _Install > Gaming > Moonlight_ จากเมนูของ Omarchy (`Super + Space`) แล้วคุณจะสามารถสตรีมเกมจาก PC ที่ใช้ Windows ซึ่งกำลังรัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

หากเครื่องทั้งสองเครื่องเชื่อมต่อแบบใช้สาย สตรีมจะให้ความรู้สึกเหมือนเล่นในเครื่องเลย ตั้งค่าความละเอียดแบบ native, 120Hz และบิตเรตสูงสุด แล้วคุณจะเล่นเกมที่มีเฉพาะบน Windows อย่าง Valorant หรือ Call of Duty จากเดสก์ท็อป Omarchy ของคุณได้

คุณยังสามารถเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้โดยรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตสำหรับการสตรีมของ Moonlight สำหรับ LAN และ Tailscale ของคุณ

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) โดยเลือก _Install > Gaming > Battle.net_ จากเมนูของ Omarchy (`Super + Space`) คุณจะได้เกมอย่าง Diablo, Starcraft และ World of Warcraft เป็นการติดตั้งแบบแยกเดี่ยวที่รันภายใต้ GE-Proton — ไม่ต้องใช้ Steam, Lutris หรือ Heroic เลย

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) โดยเลือก _Install > Gaming > Lutris_ จากเมนูของ Omarchy (`Super + Space`) Lutris เป็นวิธีในการเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีโปรแกรมติดตั้งของตัวเองข้างต้น

การติดตั้งจะดูติดขัดเล็กน้อยและบางครั้งเหมือนไม่มีอะไรเกิดขึ้นเลย — อดทนไว้หน่อย มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) โดยเลือก _Install > Gaming > Heroic Launcher_ จากเมนูของ Omarchy (`Super + Space`) Heroic เป็นตัวเปิดเกมแบบโอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และยังรันไลบรารี Epic Games ของคุณได้ด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและติดขัดขณะติดตั้งเกม ให้เวลามันหน่อย
