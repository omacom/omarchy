# การเล่นเกม

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่มีไว้เพื่อความสนุกด้วย และจะมีอะไรสนุกไปกว่าการเล่นเกมอีกล่ะ? Omarchy มาพร้อมชุดตัวเลือกสำหรับการเล่นเกมครบชุด — Steam และ RetroArch สำหรับการเล่นแบบเนทีฟและแบบเรโทร, Epic Games Launcher, Battle.net, Lutris และ Heroic สำหรับร้านค้าที่ไม่ใช่ Steam, Moonlight สำหรับการสตรีมจาก PC, Xbox Cloud Gaming + NVIDIA GeForce NOW สำหรับการเล่นบนคลาวด์, แถมด้วย Minecraft ที่อยู่ยงคงกระพัน

ขอบคุณผลงานอันน่าทึ่งของ Valve กับ [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้บน Linux หลายหมื่นเกม อ้อ แล้วรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) จริง ๆ แล้วรัน Arch!

ตัวติดตั้งสำหรับเกมทั้งหมดอยู่ภายใต้ _ติดตั้ง > การเล่นเกม_ ในเมนู Omarchy (`Super + Space`) หากเมื่อใดคุณต้องการยกเลิกการติดตั้ง ให้ใช้ _ลบออก > การเล่นเกม_ Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris และ Heroic มีให้เฉพาะบนเครื่อง x86 เท่านั้น

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > Steam_ จากเมนู Omarchy (`Super + Space`)

หลังจากติดตั้งแล้ว คุณจะเปิด Steam ได้ด้วย `Super + Space`

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และจะไม่มีสัญญาณภาพใด ๆ ให้เห็นว่ากำลังโหลดอยู่

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > Epic Games Launcher_ จากเมนู Omarchy (`Super + Space`) นี่คือตัวเปิดเกม Linux แบบเนทีฟของ Epic เอง ซึ่งยังอยู่ในช่วงพรีวิว และจะตั้งค่า Proton ให้เองในครั้งแรกที่เกม Windows ต้องการใช้ เกมที่ต้องพึ่งระบบป้องกันการโกง เช่น Fortnite ยังรันบน Linux ไม่ได้

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > RetroArch_ จากเมนู Omarchy (`Super + Space`) มันมาพร้อมคอร์ libretro ครบชุด ดังนั้นระบบคลาสสิกทั้งหมดจึงครอบคลุมเรียบร้อย

RetroArch ได้รับการตั้งค่ามาอย่างสมบูรณ์ล่วงหน้าด้วยเชเดอร์ CRT Royale อันสวยงาม เพื่อลุคเรโทรที่สมบูรณ์แบบ

เริ่มต้นใช้งาน:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROM ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch ด้วย `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังให้เกมโปรดมีรายการของตัวเองในตัวเปิดแอปได้ด้วย _ติดตั้ง > การเล่นเกม > RetroArch Game Launcher_ ซึ่งให้คุณเลือกคอร์และ ROM และกระโดดเข้าเกมได้โดยตรงจาก `Super + Space`

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming โดยเลือก _ติดตั้ง > การเล่นเกม > Xbox Cloud Gaming_ จากเมนู Omarchy (`Super + Space`) มันเป็น "แค่" เว็บแอปสำหรับบริการนี้ แต่เริ่มทำงานได้เร็วและรันได้เยี่ยมที่ 1080p

หากคุณมี Xbox Game Pass อยู่แล้ว นี่เป็นวิธีที่ยอดเยี่ยมในการเล่น Fortnite และเกมอื่น ๆ ที่คุณรันแบบเนทีฟบน Linux ไม่ได้

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ติดตั้งบริการเกมบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) โดยเลือก _ติดตั้ง > การเล่นเกม > NVIDIA GeForce NOW_ จากเมนู Omarchy (`Super + Space`) อีกวิธีที่ยอดเยี่ยมในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ติดตั้ง Minecraft โดยเลือก _ติดตั้ง > การเล่นเกม > Minecraft_ จากเมนู Omarchy (`Super + Space`)

เช่นเดียวกับ Steam โปรดทราบว่าอาจใช้เวลาสักพักหลังจากเข้าสู่ระบบหรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่มีสัญญาณตอบรับใด ๆ ขณะรอ

 ![gaming-minecraft](images/gaming-minecraft.webp)

## จอย Xbox

ติดตั้งการรองรับจอย Bluetooth Xbox โดยเลือก _ติดตั้ง > การเล่นเกม > Xbox Controllers_ จากเมนู Omarchy (`Super + Space`) จับคู่จอยผ่าน Bluetooth (`Super + Ctrl + B`) แล้วจอยจะใช้ได้ในทุกเกมของคุณ คุณไม่จำเป็นต้องใช้สิ่งนี้หากคุณแค่ต่อจอยแบบมีสายด้วยสาย USB-C

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอนต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) โดยเลือก _ติดตั้ง > การเล่นเกม > Moonlight_ จากเมนู Omarchy (`Super + Space`) และคุณสามารถสตรีมเกมจาก PC Windows ที่รัน [Sunshine](https://app.lizardbyte.dev/Sunshine/)

หากทั้งเครื่อง Omarchy ของคุณและ PC สำหรับเล่นเกมระยะไกลต่อแบบมีสาย ประสบการณ์ที่ได้จะแยกไม่ออกจากการเล่นในเครื่องเลย ดันความละเอียดขึ้นไปถึงระดับเนทีฟ ตั้งค่าอัตรารีเฟรชเป็น 120Hz และดันบิตเรตให้สุด — นี่คือวิธีที่ดีที่สุดในการเล่นเกมยิงปืนแข่งขันอย่าง Fortnite บน Linux

คุณยังเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้ด้วยการรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตสตรีมมิงของ Moonlight สำหรับ LAN และ Tailscale ของคุณ

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) โดยเลือก _ติดตั้ง > การเล่นเกม > Battle.net_ จากเมนู Omarchy (`Super + Space`) สิ่งนี้ให้เกมอย่าง Diablo, Starcraft และ World of Warcraft แก่คุณในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton — ไม่ต้องใช้ Steam, Lutris หรือ Heroic

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) โดยเลือก _ติดตั้ง > การเล่นเกม > Lutris_ จากเมนู Omarchy (`Super + Space`) Lutris คือวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีตัวติดตั้งของตัวเองตามด้านบน

การติดตั้งค่อนข้างตะกุกตะกักและดูเหมือนไม่มีอะไรเกิดขึ้นในบางช่วง — อดทนไว้หน่อย มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) โดยเลือก _ติดตั้ง > การเล่นเกม > Heroic Launcher_ จากเมนู Omarchy (`Super + Space`) Heroic เป็นตัวเปิดเกมแบบโอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และยังรันคลัง Epic Games ของคุณได้ด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและตะกุกตะกักขณะติดตั้งเกม ให้เวลามันหน่อย
