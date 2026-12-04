# เกมมิ่ง

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่ยังเอาไว้สนุกด้วย แล้วจะมีอะไรสนุกไปกว่าการเล่นเกมอีกล่ะ? Omarchy มาพร้อมกับตัวเลือกด้านเกมมิ่งครบชุด — Steam และ RetroArch สำหรับการเล่นแบบเนทีฟและเกมเรโทร, Epic Games Launcher, Battle.net, Lutris และ Heroic สำหรับร้านค้าอื่นนอกเหนือจาก Steam, Moonlight สำหรับการสตรีมจาก PC, Xbox Cloud Gaming + NVIDIA GeForce NOW สำหรับการเล่นบนคลาวด์ และที่ขาดไม่ได้เลยคือ Minecraft

ต้องขอบคุณผลงานอันน่าทึ่งของ Valve กับ [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้บน Linux หลายหมื่นเกม อ้อ แล้วรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) จริง ๆ แล้วรัน Arch!

ตัวติดตั้งสำหรับเกมมิ่งทั้งหมดอยู่ภายใต้ _ติดตั้ง > เกมมิ่ง_ ในเมนู Omarchy (`Super + Space`) ถ้าอยากเลิกติดตั้งรายการไหนในภายหลัง ให้ใช้ _ลบ > เกมมิ่ง_ โดย Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris และ Heroic จะมีให้เฉพาะบนเครื่อง x86 เท่านั้น

ขณะที่เกมกำลังเป็นหน้าต่างที่โฟกัสอยู่ เคอร์เซอร์เมาส์จะหลบไปให้พ้นทาง โดยจะซ่อนตัวหลังจากอยู่นิ่ง ๆ สองสามวินาที และกลับมาอีกครั้งเมื่อขยับเมาส์ สะดวกมากเวลาเล่นด้วยจอยควบคุม

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) โดยเลือก _ติดตั้ง > เกมมิ่ง > Steam_ จากเมนู Omarchy (`Super + Space`)

หลังจากติดตั้งแล้ว จะเปิด Steam ได้ด้วย `Super + Space`

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และจะไม่มีสัญญาณภาพใด ๆ ให้เห็นเลยว่ากำลังโหลดอยู่

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) โดยเลือก _ติดตั้ง > เกมมิ่ง > Epic Games_ จากเมนู Omarchy (`Super + Space`) นี่คือตัวเปิดเกม Linux แบบเนทีฟของ Epic เอง ซึ่งยังอยู่ในช่วงพรีวิว และจะตั้งค่า Proton ให้เองในครั้งแรกที่เกม Windows ต้องการใช้ ส่วนเกมที่ต้องพึ่งระบบป้องกันการโกงอย่าง Fortnite ยังรันบน Linux ไม่ได้

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) โดยเลือก _ติดตั้ง > เกมมิ่ง > RetroArch_ จากเมนู Omarchy (`Super + Space`) โดยมาพร้อมกับคอร์ libretro ครบชุด ดังนั้นระบบคลาสสิกทั้งหมดจึงครอบคลุมเรียบร้อย

RetroArch ถูกตั้งค่ามาให้พร้อมใช้กับเชเดอร์ CRT Royale อันสวยงาม เพื่อลุคเกมเรโทรที่สมบูรณ์แบบ

วิธีเริ่มต้นใช้งาน:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROMs ลงใน `~/Games/roms`
2. เปิด RetroArch ด้วย `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วก็พร้อมเล่นได้เลย

คุณยังสร้างรายการเฉพาะให้เกมโปรดในตัวเปิดแอปได้ด้วย _ติดตั้ง > เกมมิ่ง > RetroArch Game Launcher_ ซึ่งให้เลือกคอร์และ ROM แล้วกระโดดเข้าเกมได้ทันทีจาก `Super + Space`

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming โดยเลือก _ติดตั้ง > เกมมิ่ง > Xbox Cloud Gaming_ จากเมนู Omarchy (`Super + Space`) มันก็เป็น "แค่" เว็บแอปสำหรับบริการนี้ แต่เริ่มทำงานได้รวดเร็วและรันได้ดีเยี่ยมที่ 1080p

ถ้าคุณมี Xbox Game Pass อยู่แล้ว นี่คือวิธีที่ยอดเยี่ยมในการเล่น Fortnite และเกมอื่น ๆ ที่รันแบบเนทีฟบน Linux ไม่ได้

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ติดตั้งบริการเกมมิ่งบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) โดยเลือก _ติดตั้ง > เกมมิ่ง > NVIDIA GeForce NOW_ จากเมนู Omarchy (`Super + Space`) อีกหนึ่งวิธีที่ยอดเยี่ยมในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ติดตั้ง Minecraft โดยเลือก _ติดตั้ง > เกมมิ่ง > Minecraft_ จากเมนู Omarchy (`Super + Space`)

เช่นเดียวกับ Steam โปรดทราบว่าอาจต้องใช้เวลาสักพักหลังจากเข้าสู่ระบบหรือเริ่มโปรแกรม กว่าหน้าจอถัดไปจะปรากฏ และจะไม่มีสัญญาณใด ๆ ให้เห็นเลยในระหว่างที่รออยู่

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

ติดตั้งการรองรับจอย Xbox แบบ Bluetooth โดยเลือก _ติดตั้ง > เกมมิ่ง > Xbox Controllers_ จากเมนู Omarchy (`Super + Space`) จับคู่จอยผ่าน Bluetooth (`Super + Ctrl + B`) แล้วจะใช้งานได้ในทุกเกมของคุณ คุณไม่จำเป็นต้องใช้ตัวเลือกนี้ถ้าแค่เสียบจอยแบบมีสายด้วยสาย USB-C

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอนต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) โดยเลือก _ติดตั้ง > เกมมิ่ง > Moonlight_ จากเมนู Omarchy (`Super + Space`) แล้วคุณจะสตรีมเกมจาก PC ที่ใช้ Windows และรัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

ถ้าทั้งเครื่อง Omarchy และ PC สำหรับเล่นเกมระยะไกลเสียบสายไว้ทั้งคู่ ประสบการณ์ที่ได้จะแยกไม่ออกจากการเล่นในเครื่องเลย ดันความละเอียดขึ้นไปจนถึงระดับเนทีฟ ตั้งค่ารีเฟรชเป็น 120Hz และดันบิตเรตให้สุด — นี่คือวิธีที่ดีที่สุดในการเล่นเกมยิงมุมมองบุคคลที่หนึ่งแบบแข่งขันอย่าง Fortnite บน Linux

คุณยังเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้ด้วยการรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตสำหรับการสตรีม Moonlight ให้กับ LAN และ Tailscale ของคุณ

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) โดยเลือก _ติดตั้ง > เกมมิ่ง > Battle.net_ จากเมนู Omarchy (`Super + Space`) คุณจะได้เกมอย่าง Diablo, Starcraft และ World of Warcraft ในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton — ไม่ต้องใช้ Steam, Lutris หรือ Heroic เลย

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) โดยเลือก _ติดตั้ง > เกมมิ่ง > Lutris_ จากเมนู Omarchy (`Super + Space`) Lutris คือวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีตัวติดตั้งของตัวเองข้างต้น

การติดตั้งจะดูตะกุกตะกักอยู่บ้าง และบางครั้งจะเหมือนไม่มีอะไรเกิดขึ้นเลย — อดทนไว้หน่อย มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) โดยเลือก _ติดตั้ง > เกมมิ่ง > Heroic Launcher_ จากเมนู Omarchy (`Super + Space`) Heroic คือตัวเปิดเกมแบบโอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และยังรันไลบรารี Epic Games ของคุณได้ด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและตะกุกตะกักในระหว่างติดตั้งเกม ให้เวลามันหน่อย
