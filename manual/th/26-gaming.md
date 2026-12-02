# การเล่นเกม

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่ยังมีไว้เพื่อความสนุกด้วย และจะมีอะไรสนุกไปกว่าการเล่นเกม? Omarchy มาพร้อมชุดตัวเลือกสำหรับการเล่นเกมครบชุด — Steam และ RetroArch สำหรับการเล่นแบบเนทีฟและแบบเรโทร, Epic Games Launcher, Battle.net, Lutris และ Heroic สำหรับร้านค้าอื่นนอกเหนือจาก Steam, Moonlight สำหรับการสตรีมจาก PC, Xbox Cloud Gaming + NVIDIA GeForce NOW สำหรับคลาวด์, บวกกับ Minecraft ที่ฮิตตลอดกาล

ต้องขอบคุณผลงานอันน่าทึ่งของ Valve กับ [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้บน Linux หลายหมื่นเกมแล้ว อ้อ แล้วคุณรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) จริง ๆ แล้วรัน Arch!

ตัวติดตั้งสำหรับการเล่นเกมทั้งหมดอยู่ภายใต้ _ติดตั้ง > การเล่นเกม_ ในเมนู Omarchy (`Super + Space`) หากเมื่อใดคุณต้องการยกเลิกการติดตั้งอย่างใดอย่างหนึ่ง ให้ใช้ _ลบออก > การเล่นเกม_ Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris และ Heroic มีให้เฉพาะบนเครื่อง x86 เท่านั้น

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > Steam_ จากเมนู Omarchy (`Super + Space`)

หลังติดตั้งแล้ว คุณจะสามารถเปิด Steam ด้วย `Super + Space` ได้

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และมันจะไม่แสดงผลตอบรับทางภาพใด ๆ ให้เห็นว่ากำลังโหลดอยู่

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > Epic Games_ จากเมนู Omarchy (`Super + Space`) นี่คือลันเชอร์ Linux แบบเนทีฟของ Epic เอง ซึ่งยังอยู่ในช่วงพรีวิว และมันจะตั้งค่า Proton ให้เองในครั้งแรกที่เกม Windows ต้องการใช้ เกมที่ต้องพึ่ง anti-cheat อย่าง Fortnite ยังรันบน Linux ไม่ได้

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > RetroArch_ จากเมนู Omarchy (`Super + Space`) มันมาพร้อมชุด libretro cores ครบทั้งหมด ดังนั้นระบบคลาสสิกทั้งหมดจึงครอบคลุมแล้ว

RetroArch ได้รับการกำหนดค่าล่วงหน้าอย่างสมบูรณ์ด้วยเชดเดอร์ CRT Royale ที่สวยงาม เพื่อลุคเรโทรที่สมบูรณ์แบบ

ในการเริ่มต้น:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROMs ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch ด้วย `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังสามารถให้เกมโปรดมีรายการของตัวเองในตัวเปิดแอปได้ด้วย _ติดตั้ง > การเล่นเกม > RetroArch Game Launcher_ ซึ่งช่วยให้คุณเลือก core และ ROM และกระโดดเข้าสู่เกมได้โดยตรงจาก `Super + Space`

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming โดยเลือก _ติดตั้ง > การเล่นเกม > Xbox Cloud Gaming_ จากเมนู Omarchy (`Super + Space`) มันเป็น "แค่" เว็บแอปสำหรับบริการนี้ แต่มันเริ่มทำงานได้รวดเร็วและทำงานได้ยอดเยี่ยมที่ 1080p

หากคุณมี Xbox Game Pass อยู่แล้ว นี่คือวิธีที่ดีมากในการเล่น Fortnite และเกมอื่น ๆ ที่คุณไม่สามารถรันแบบเนทีฟบน Linux ได้

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ติดตั้งบริการเกมบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) โดยเลือก _ติดตั้ง > การเล่นเกม > NVIDIA GeForce NOW_ จากเมนู Omarchy (`Super + Space`) อีกหนึ่งวิธีที่ยอดเยี่ยมในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ติดตั้ง Minecraft โดยเลือก _ติดตั้ง > การเล่นเกม > Minecraft_ จากเมนู Omarchy (`Super + Space`)

เช่นเดียวกับ Steam โปรดทราบว่าอาจใช้เวลาสักพักหลังลงชื่อเข้าใช้หรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่ได้รับผลตอบรับใด ๆ ขณะที่คุณรออยู่

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

ติดตั้งการรองรับคอนโทรลเลอร์ Xbox แบบ Bluetooth โดยเลือก _ติดตั้ง > การเล่นเกม > Xbox Controllers_ จากเมนู Omarchy (`Super + Space`) จับคู่คอนโทรลเลอร์ผ่าน Bluetooth (`Super + Ctrl + B`) แล้วคอนโทรลเลอร์จะทำงานในเกมทั้งหมดของคุณ คุณไม่จำเป็นต้องใช้สิ่งนี้หากคุณเพียงเชื่อมต่อคอนโทรลเลอร์แบบมีสายด้วยสาย USB-C

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอ็นต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) โดยเลือก _ติดตั้ง > การเล่นเกม > Moonlight_ จากเมนู Omarchy (`Super + Space`) แล้วคุณจะสามารถสตรีมเกมจาก PC ที่ใช้ Windows และรัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

หากทั้งเครื่อง Omarchy ของคุณและ PC สำหรับเล่นเกมระยะไกลต่างก็เชื่อมต่อแบบมีสาย ประสบการณ์ที่ได้จะแยกไม่ออกจากการเล่นในเครื่องเลย ปรับความละเอียดขึ้นไปจนถึงระดับเนทีฟ ตั้งค่าอัตรารีเฟรชเป็น 120Hz และปรับ bitrate ให้สูงสุด — นี่คือวิธีที่ดีที่สุดในการเล่นเกมยิงปืนแนวแข่งขันอย่าง Fortnite บน Linux

คุณยังสามารถเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้ด้วยการรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตการสตรีมของ Moonlight สำหรับ LAN และ Tailscale ของคุณ

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) โดยเลือก _ติดตั้ง > การเล่นเกม > Battle.net_ จากเมนู Omarchy (`Super + Space`) นี่จะให้เกมอย่าง Diablo, Starcraft และ World of Warcraft แก่คุณในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton — ไม่ต้องใช้ Steam, Lutris หรือ Heroic

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) โดยเลือก _ติดตั้ง > การเล่นเกม > Lutris_ จากเมนู Omarchy (`Super + Space`) Lutris คือวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีตัวติดตั้งของตัวเองข้างต้น

การติดตั้งค่อนข้างไม่ราบรื่นนักและดูเหมือนไม่มีอะไรเกิดขึ้นในบางช่วง — แค่อดทนรอไว้ มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > Heroic Launcher_ จากเมนู Omarchy (`Super + Space`) Heroic เป็นลันเชอร์โอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และมันสามารถรันคลังเกม Epic Games ของคุณได้ด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและไม่ราบรื่นขณะติดตั้งเกม ให้เวลามันหน่อย
