# ฮาร์ดแวร์ที่รองรับและเครื่องเสมือน

บน PC ที่มีโปรเซสเซอร์ Intel หรือ AMD คุณจะติดตั้ง Omarchy ด้วย x86 ISO ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md) บทนี้ครอบคลุมทุกอย่างที่เหลือ: เครื่อง ARM และ Mac ที่ Omarchy รองรับ วิธีลองใช้ในเครื่องเสมือน และโปรเจกต์จากชุมชนที่พามันไปไกลกว่านั้น

## เครื่องที่รองรับ

| เครื่อง | วิธีติดตั้ง | หมายเหตุ |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, และ MacBook Neo) | จาก macOS ข้าง macOS | ดู [Omarchy สำหรับ Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | แทนที่ macOS ดู [Intel Macs](05-mac-support.md#intel-macs) |
| แล็ปท็อป NVIDIA RTX Spark | ARM ISO | ดู [ด้านล่าง](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | ดู [ด้านล่าง](#nvidia-dgx-spark) |
| แล็ปท็อป Snapdragon | Snapdragon ISO | ดู [ด้านล่าง](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth และจอแสดงผลสูงสุด 1440p |

### แล็ปท็อป NVIDIA RTX Spark

ASUS ProArt P14 และ Dell XPS 16 Creator Edition รองรับอย่างเต็มรูปแบบ ติดตั้งด้วย ARM ISO ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md)

อัปเดต firmware ของแล็ปท็อปก่อน: บน firmware รุ่นก่อนวางจำหน่าย NVIDIA GPU จะเริ่มทำงานไม่ได้ และเดสก์ท็อปจะถูกวาดโดยโปรเซสเซอร์แทน

### NVIDIA DGX Spark

DGX Spark รันเดสก์ท็อป Omarchy แบบเต็มรูปแบบได้ จึงเป็นคอมพิวเตอร์ใช้งานประจำวันของคุณได้ รวมถึงเป็นเครื่องสำหรับ [โมเดลแบบ local](32-ai.md#local-models) ด้วย ติดตั้งด้วย ARM ISO บนเครื่องนี้ Suspend และ hibernation ถูกปิดไว้ ดู [พลังงาน การพักเครื่อง และ hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)

### แล็ปท็อป Snapdragon

ติดตั้งด้วย Snapdragon ISO Omarchy จะติดตั้ง firmware สำหรับเสียง แบตเตอรี่ และกราฟิกให้ตรงกับรุ่นของคุณ จึงใช้งานได้แม้บนเครื่องที่ไม่เคยมี Windows มาก่อน

ตัวเลือกเรือธงคือ **ASUS Zenbook A14** และ **Zenbook A16** โดยมี **Lenovo Yoga Slim 7x** ตามมาติด ๆ รุ่นที่ผ่านการตรวจสอบแล้วทั้งหมด:

| เจเนอเรชัน | รุ่น |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) และ Zenbook A16; HP OmniBook Ultra 14 และ OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), และ IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" และ 15") และ Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, และ S 16, และ ProArt PZ13; Dell XPS 13 9345 (รวมถึง Googlebook) และ Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, และ OmniBook 3 (14-hz0 และ 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, และ IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" และ 15"), Surface Pro 11, และ Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" และ 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

ดูรายละเอียดเพิ่มเติมที่ [Are We ARM Yet?](https://arewearmyet.com/)

### Raspberry Pi 4

Raspberry Pi 4 Model B รัน Omarchy ได้จาก ARM ISO พร้อม Bluetooth และจอแสดงผลสูงสุด 1440p

## เครื่องเสมือน

เครื่องเสมือน (VM) ช่วยให้คุณลองใช้ Omarchy ภายในระบบปฏิบัติการที่คุณใช้งานอยู่ได้ โดยไม่ต้องติดตั้งอะไรลงดิสก์ของคุณ

| ที่ไหน | วิธี |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) รัน Omarchy ในเครื่องเสมือนบน Apple Silicon Mac เครื่องใดก็ได้ที่ใช้ macOS 15 หรือใหม่กว่า โดยไม่ต้องแบ่ง partition หรือติดตั้งอะไรข้าง macOS |
| VirtualBox | [คุณสามารถรัน Omarchy ในนั้นได้เช่นกัน](https://github.com/omacom/omarchy/discussions/176), แต่ประสิทธิภาพอาจจะไม่ค่อยดีนัก |
| VMware Workstation บน Windows 11 | [Omarchy เคยถูกติดตั้งภายในนั้นแล้วเช่นกัน](https://github.com/omacom/omarchy/discussions/572) |

คุณยังสามารถลองใช้ Omarchy บน PC เครื่องจริงโดยไม่ต้องติดตั้งได้: กด `Space` บนหน้าจอต้อนรับของตัวติดตั้ง ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md)

## โปรเจกต์จากชุมชน

โปรเจกต์เหล่านี้สร้างโดยสมาชิกในชุมชน ไม่ใช่โดย Omarchy เอง

### Steam Deck

Steam Deck รันบน Arch ซึ่งหมายความว่าคุณสามารถรัน Omarchy บน Steam Deck ของคุณได้ Altynbek Orumbayev มี [สคริปต์ติดตั้งแบบเต็มรูปแบบและคำอธิบายวิธีทำ](https://github.com/aorumbayev/deckarchy) เจ๋งแค่ไหนกัน!

### NixOS

Omarchy จริง ๆ แล้วคือ Arch + Hyprland แต่ Henry Sipp ได้ [ย้ายแก่นของการตั้งค่านี้ไปยัง NixOS](https://github.com/henrysipp/omarchy-nix) ดังนั้นถ้าคุณโดน nix-pilled มาแล้ว นี่คือจุดเริ่มต้นที่ดี มันอาจจะตามการเปลี่ยนแปลงล่าสุดของ Omarchy ทันหรือไม่ก็ได้ แต่ก็ยังค่อนข้างเจ๋งอยู่ดี!

## อย่างอื่น!

หากคุณกำลังพยายามทำให้ Omarchy รันบนการตั้งค่าที่ไม่ได้ครอบคลุมไว้ที่นี่ เข้าร่วมช่อง #omarchy-on-other บน [Discord ของชุมชน](https://discord.gg/tXFUdasqhY)
