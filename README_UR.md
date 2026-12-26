# Echoes of the Ruins — Android Auto-Build

یہ Godot 4.4.1 کا single-room 3D puzzle prototype ہے۔ کمرہ، ستون، آبشار، شیشے، تین گیئرز اور دروازہ code سے بنائے جاتے ہیں۔ ZIP میں APK پہلے سے موجود نہیں۔

## APK خودکار بنائیں (موبائل سے بھی)
1. ZIP Extract کریں۔
2. GitHub پر نیا repository بنائیں۔
3. اس فولڈر کی تمام فائلیں repository میں اپلوڈ کریں۔ `.github` hidden folder اور اس کے اندر workflow لازمی شامل کریں۔
4. GitHub repository میں Actions کھولیں۔
5. `Build Echoes of the Ruins APK` منتخب کرکے `Run workflow` دبائیں۔
6. کامیاب run کھولیں اور Artifacts میں `Echoes-of-the-Ruins-Android-APK` ڈاؤنلوڈ کریں۔
7. Artifact ZIP Extract کرکے APK انسٹال کریں۔

Build cloud runner میں ہوگا؛ Termux میں Android SDK نصب کرنے کی ضرورت نہیں۔ GitHub account، repository upload اور internet درکار ہیں۔

## Godot میں مقامی طور پر
`project.godot` کو Godot 4.4.1 میں Import کریں۔ Android export کے لیے templates اور SDK/JDK کی ترتیب درکار ہوسکتی ہے۔ سرکاری گائیڈ:
https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

## موبائل بٹن
▲ ▼ ◀ ▶ حرکت، STOP رکنا، RUN دوڑ، JUMP چھلانگ، ROTATE شیشہ، CYAN/AMBER توانائی، VAULT دروازہ۔

## حقیقت پسندانہ حد
یہ playable prototype ہے، مکمل تجارتی یا فوٹوریئلسٹک گیم نہیں۔ اس میں ابھی حقیقی کردار ماڈل/اینیمیشن، مکمل دشمن AI، آوازیں اور اعلیٰ معیار کے بیرونی آرٹ اثاثے شامل نہیں۔ GitHub Actions build کی کامیابی پہلی execution کے بعد ہی تصدیق ہوگی۔
