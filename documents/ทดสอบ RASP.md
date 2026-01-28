
## ✅ ระบุ device

### 👉 ดู serial ก่อน

```bash
adb devices
```

ได้:

```
RRCR700E8PK
emulator-5554
```

---

### 👉 เลือกมือถือจริง

```bash
adb -s RRCR700E8PK logcat | grep -i talsec
```

หรือ

```bash
adb -s RRCR700E8PK logcat | grep -i rasp
```

---

### 👉 ถ้าอยากดู emulator

```bash
adb -s emulator-5554 logcat | grep -i talsec
```

---

# ✅ วิธีที่ 2 — ปิด emulator

ถ้าไม่ได้ใช้ emulator:

1️⃣ ปิด emulator
2️⃣ รันใหม่

```bash
adb logcat | grep -i talsec
```

---

# 🎯 แนะนำสำหรับการทดสอบ RASP

ใช้ **มือถือจริงเท่านั้น** ✅

เพราะ:

* emulator → RASP ควรถูก block ทันที
* บาง callback จะไม่ fire ถ้า debug attach ตั้งแต่ start

---

### 1️⃣ รัน secure flavor

```bash
flutter run --flavor secure

```

หรือดีกว่า:

```bash
flutter build apk --flavor secure --release
adb install build/app/outputs/flutter-apk/app-secure-release.apk


flutter build apk --flavor secure --release --dart-define=SECURE_BUILD=true
adb -s RRCR700E8PK install -r build/app/outputs/flutter-apk/app-secure-release.apk
```

> ⚠️ สำคัญมาก: อย่ารันผ่าน Android Studio ตอนทดสอบ USB debugging

---

### 2️⃣ เปิด logcat

```bash
adb -s RRCR700E8PK logcat | grep -i talsec
```

หรือเปิดอีก terminal ไว้ดู

---

### 3️⃣ เปิด / ปิด USB debugging

* Settings → Developer options
* toggle USB debugging

ดูว่ามี log ขึ้นไหม

---

# ✅ ถ้า RASP ทำงานถูกต้อง คุณจะเห็นประมาณนี้

(ข้อความอาจไม่เหมือนเป๊ะ)

```
Talsec initialized
Threat detected: DEBUG
```

หรือ

```
onDebug callback triggered
```

---

# ❗ ถ้าไม่ขึ้นอะไรเลย

เช็ก 4 อย่างนี้ทันที:

1️⃣ คุณรัน **secure flavor จริงไหม**
2️⃣ `AppBuild.isSecure == true` ไหม
3️⃣ `RaspService.initialize()` ถูกเรียกไหม
4️⃣ เป็น APK release หรือยัง

---

# 🧠 Quick test ที่ง่ายสุด

## 🚀 Emulator test

รันทันที:

```bash
flutter run --flavor secure -d emulator-5554

```

ถ้าเข้าแอปได้ = ❌ RASP ไม่ทำงาน
ถ้าโดน block ทันที = ✅ ถูกต้อง

---

# สรุป

คุณ:

* setup adb ได้
* แยก device ได้
* เข้าใจ secure flavor
* ทดสอบ runtime จริง
