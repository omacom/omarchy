# คำสั่ง omarchy

โดยปกติแล้ว Omarchy จะควบคุมผ่านปุ่มลัดและเมนู Omarchy (`Super + Space`) แต่ทุกอย่างที่ปุ่มลัดและเมนูเหล่านั้นทำ ก็เป็นคำสั่งที่คุณพิมพ์ในเทอร์มินัลได้เช่นกัน: `omarchy` ซึ่งเป็น CLI (command-line interface) ของ Omarchy สิ่งนี้มีประโยชน์เป็นพิเศษสำหรับสคริปต์ สำหรับปุ่มลัดของคุณเอง และเมื่อคุณให้ AI agent ช่วยงานปรับแต่งหรือตั้งค่าต่าง ๆ ร่วมกับคุณ

คุณสามารถดูทุกอย่างที่มีให้ใช้ได้โดยการรัน `omarchy` ในเทอร์มินัล

หน้าตาของมันจะประมาณนี้:

```
~ ❯ omarchy
Omarchy command center

Usage:
  omarchy <command> [args...]
  omarchy commands [--all] [--json] [--check]
  omarchy <group> --help
  omarchy <group> <command> --help

Common commands:
  omarchy update              Update Omarchy and system packages
  omarchy theme list          List available themes
  omarchy theme set <name>    Apply a theme
  omarchy font list           List available fonts
  omarchy screenshot          Take a screenshot
  omarchy-debug               Print debugging information

Groups:
  agent          AI coding agents, their usage, and subscription accounts
  ascii          Text drawn as ASCII art
  audio          Audio input and output controls
  bar            Omarchy shell bar layout and settings
  battery        Battery status helpers
  bluetooth      Bluetooth device controls
  boot           Boot loader, boot images and snapshot boot entries
  branding       About and screensaver branding
  brightness     Display and keyboard brightness
  camera         Webcam relay and image tuning
  capture        Screenshots and screen recording
  channel        Omarchy release channel management
  cmd            Command and shortcut helpers
  crash          Crash notification controls
  ...
```

และคุณสามารถเจาะลึกลงไปในแต่ละกลุ่มได้ด้วย:

```
~ ❯ omarchy capture
Capture commands — Screenshots and screen recording:
  omarchy capture color              Pick a color from the screen and copy it to the clipboard
  omarchy capture qr                 Decode a QR code from a screenshot region
  omarchy capture screenrecording    Start or stop screen recording
  omarchy capture screenshot         Take a screenshot
  omarchy capture text               Extract text from a screenshot region with OCR
  omarchy capture webcam resize      Resize the active webcam recording overlay
  ...
```

ผลลัพธ์จริงยังแสดงตัวเลือกที่แต่ละคำสั่งรับได้อีกด้วย

ทุกคำสั่งรับ `--help` ได้ด้วยเช่นกัน ไม่ว่าคุณจะถามทั้งกลุ่ม (`omarchy capture --help`) หรือคำสั่งเดียว (`omarchy capture screenshot --help`)

### เปิดเมนูจากเทอร์มินัล

เมนู Omarchy ก็เขียนสคริปต์ควบคุมได้เช่นกัน ซึ่งสะดวกมากสำหรับปุ่มลัดของคุณเอง `omarchy menu` จะเปิดเมนูที่ระดับราก และคุณสามารถกระโดดตรงไปยังจุดใดก็ได้ในโครงสร้างต้นไม้โดยระบุชื่อของจุดนั้น: `omarchy menu summon appearance.theme` จะพาคุณตรงไปยังตัวเลือกธีมทันที `omarchy menu toggle system` จะเปิดเมนูระบบ และปิดเมนูนั้นอีกครั้งหากเปิดอยู่แล้ว และ `omarchy menu close` จะปิดเมนูไป

### การวินิจฉัยปัญหา

รัน `omarchy debug --no-sudo --print` เพื่อพิมพ์ข้อมูลการวินิจฉัยและเขียนไปยัง `/tmp/omarchy-debug.log` โดยไม่ต้องมีข้อความแจ้งขอ sudo ดูเพิ่มเติมได้ที่ [การแก้ปัญหา](50-troubleshooting.md)
