# ฮาร์ดแวร์ที่รองรับและเครื่องเสมือน

บน PC ที่มีโปรเซสเซอร์ Intel หรือ AMD คุณจะติดตั้ง Omarchy ด้วย x86 ISO ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md) บทนี้ครอบคลุมทุกอย่างที่เหลือ: เครื่อง ARM และ Mac ที่ Omarchy รองรับ วิธีลองใช้ในเครื่องเสมือน และโปรเจกต์ของชุมชนที่ต่อยอดไปไกลกว่านั้น

## เครื่องที่รองรับ

| เครื่อง | วิธีติดตั้ง | หมายเหตุ |
| --- | --- | --- |
| Mac ที่ใช้ Apple Silicon (M1, M2, M3 และ MacBook Neo) | จาก macOS ติดตั้งควบคู่กับ macOS | ดู [Omarchy สำหรับ Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac ที่ใช้ Intel | x86 ISO | แทนที่ macOS ดู [Mac ที่ใช้ Intel](05-mac-support.md#intel-macs) |
| แล็ปท็อป NVIDIA RTX Spark | ARM ISO | ดู [ด้านล่าง](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | ดู [ด้านล่าง](#nvidia-dgx-spark) |
| แล็ปท็อป Snapdragon | Snapdragon ISO | ดู [ด้านล่าง](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth และจอแสดงผลสูงสุด 1440p |

### แล็ปท็อป NVIDIA RTX Spark

ASUS ProArt P14 และ Dell XPS 16 Creator Edition ได้รับการรองรับอย่างเต็มรูปแบบ ติดตั้งด้วย ARM ISO ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md)

อัปเดตเฟิร์มแวร์ของแล็ปท็อปก่อน: บนเฟิร์มแวร์รุ่นก่อนวางจำหน่าย NVIDIA GPU จะเริ่มทำงานไม่ได้ และเดสก์ท็อปจะถูกวาดโดยโปรเซสเซอร์แทน

### NVIDIA DGX Spark

DGX Spark รันเดสก์ท็อป Omarchy แบบเต็มรูปแบบได้ จึงสามารถเป็นคอมพิวเตอร์สำหรับใช้ในชีวิตประจำวันของคุณได้ รวมถึงเป็นกล่องสำหรับ [โมเดลแบบโลคัล](32-ai.md#local-models) ติดตั้งด้วย ARM ISO ฟังก์ชันพักเครื่องและไฮเบอร์เนตถูกปิดไว้บนเครื่องนี้ ดู [พลังงาน การพักเครื่อง และไฮเบอร์เนต](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)

### แล็ปท็อป Snapdragon

ติดตั้งด้วย Snapdragon ISO Omarchy จะติดตั้งเฟิร์มแวร์เสียง แบตเตอรี่ และกราฟิกสำหรับรุ่นของคุณ ดังนั้นจึงใช้งานได้แม้บนเครื่องที่ไม่เคยมี Windows มาก่อน

| ระดับการรองรับ | รุ่น |
| --- | --- |
| รองรับดีที่สุด | ASUS Zenbook A14 และ Zenbook A16 |
| รองลงมาไม่ห่าง | Lenovo Yoga Slim 7x |
| ใช้งานได้เช่นกัน | ASUS Zenbook 14, Vivobook S 15 และ S 16 และ ProArt PZ13; Lenovo IdeaPad Slim 5x และ IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 และ Surface Pro 11; HP OmniBook X 14 และ OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

ดูข้อมูลเพิ่มเติมได้ที่ [Are We ARM Yet?](https://arewearmyet.com/)

### Raspberry Pi 4

Raspberry Pi 4 Model B รัน Omarchy จาก ARM ISO ได้ พร้อม Bluetooth และจอแสดงผลสูงสุด 1440p

## เครื่องเสมือน

เครื่องเสมือน (VM) ช่วยให้คุณลองใช้ Omarchy ภายในระบบปฏิบัติการที่คุณใช้อยู่แล้ว โดยไม่ต้องติดตั้งอะไรลงดิสก์ของคุณ

| ที่ไหน | อย่างไร |
| --- | --- |
| Mac ที่ใช้ Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) รัน Omarchy ในเครื่องเสมือนบน Mac ที่ใช้ Apple Silicon ทุกเครื่องที่ใช้ macOS 15 หรือใหม่กว่า โดยไม่ต้องแบ่งพาร์ติชันหรือติดตั้งอะไรควบคู่กับ macOS |
| VirtualBox | [คุณสามารถรัน Omarchy ในนั้นได้เช่นกัน](https://github.com/omacom/omarchy/discussions/176) แต่ประสิทธิภาพอาจไม่ดีนัก |
| VMware Workstation บน Windows 11 | [Omarchy เคยถูกติดตั้งใช้งานในนั้นได้เช่นกัน](https://github.com/omacom/omarchy/discussions/572) |

คุณยังสามารถลองใช้ Omarchy บน PC จริงโดยไม่ต้องติดตั้งได้: กด `Space` บนหน้าจอต้อนรับของตัวติดตั้ง ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md)

## โปรเจกต์ของชุมชน

สิ่งเหล่านี้สร้างโดยสมาชิกของชุมชน ไม่ใช่โดย Omarchy เอง

### Steam Deck

Steam Deck รันบน Arch ซึ่งหมายความว่าคุณสามารถรัน Omarchy บน Steam Deck ของคุณได้ Altynbek Orumbayev มี [สคริปต์การติดตั้งแบบครบถ้วนและคำอธิบายวิธีการทำ](https://github.com/aorumbayev/deckarchy) เจ๋งแค่ไหนกัน!

### NixOS

Omarchy จริง ๆ แล้วคือ Arch + Hyprland แต่ Henry Sipp ได้ [พอร์ตแก่นของชุดการติดตั้งนี้ไปยัง NixOS](https://github.com/henrysipp/omarchy-nix) ดังนั้นถ้าคุณโดนป้ายยา Nix มาแล้ว นี่คือจุดเริ่มต้นที่ดี มันอาจจะหรืออาจจะไม่ทันกับการเปลี่ยนแปลงล่าสุดของ Omarchy แต่ก็ยังเจ๋งมากอยู่ดี!

## อย่างอื่น!

หากคุณกำลังพยายามทำให้ Omarchy รันบนการตั้งค่าที่ไม่ได้ครอบคลุมไว้ที่นี่ เข้าร่วมช่อง #omarchy-on-other บน [Discord ของชุมชน](https://discord.gg/tXFUdasqhY)
