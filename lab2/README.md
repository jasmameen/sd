# نظام تسجيل الحضور (Flask)

تطبيق ويب مبني بـ Flask لإدارة الطلبة وتسجيل الحضور وتصدير التقارير.

## ملاحظة مهمة عن GitHub

رفع المشروع إلى GitHub **لا يعني تشغيله**.  
GitHub يحفظ الكود فقط، ولا يشغّل تطبيقات Flask على GitHub Pages.

لتشغيل التطبيق أونلاين استخدم Render أو Railway.

---

## التشغيل محليًا

1. إنشاء بيئة افتراضية:

```powershell
python -m venv .venv
.venv\Scripts\activate
```

2. تثبيت المتطلبات:

```powershell
pip install -r requirements.txt
```

3. تشغيل التطبيق:

```powershell
python run.py
```

4. افتح المتصفح: `http://127.0.0.1:5000`

---

## النشر النهائي — اختر شكل المستودع

### أ) الأفضل: جذر المستودع = محتويات هذا المجلد

ارفع **كل الملفات هنا** (`run.py`، `webapp/`، `Dockerfile`، …) بحيث يكون **`render.yaml` و`Dockerfile` في جذر المستودع** وليس داخل مجلد إضافي.

- **Railway:** Settings → **Root Directory** = فارغ أو `.`  
- **Render:** استخدم `render.yaml` الموجود في المشروع.

### ب) إن كان المستودع يحتوي مجلدًا مثل `lab2/` فقط

Railway/Render يبحثان عن المشروع في **جذر المستودع**؛ إن كان الكود داخل `lab2/` فقط سيظهر خطأ مثل:

- `Railpack could not determine how to build the app`
- `Script start.sh not found`

**على Railway (اختر واحدًا):**

1. **Settings** → **Root Directory** = `lab2` ثم **Redeploy**  
   أو  
2. انسخ كل الملفات من المجلد `deployment/monorepo-root/` إلى **جذر المستودع** (بجانب مجلد `lab2`)، ثم ارفع إلى GitHub و**Redeploy**.  
   اترك **Root Directory** فارغًا لأن `Dockerfile` أصبح في الجذر ويستورد من `lab2/`.

**على Render:** استخدم الملف `render.monorepo.yaml` (يضبط `rootDir: lab2`) أو عيّن **Root Directory** = `lab2` من لوحة التحكم.

---

## الملفات المهمة للنشر

| الملف | الغرض |
|--------|--------|
| `Dockerfile` | بناء صورة التشغيل (Gunicorn + عامل واحد مناسب لـ SQLite) |
| `railway.json` / `railway.toml` | Railway: بناء عبر Dockerfile دون تعارض مع `CMD` |
| `Procfile` | منصات تستخدم Procfile (Heroku-style) |
| `render.yaml` | Render عندما يكون المشروع في جذر المستودع |
| `render.monorepo.yaml` | Render عندما يكون المشروع تحت `lab2/` |
| `runtime.txt` | إصدار Python للمنصات التي تعتمدها |
| `deployment/monorepo-root/` | نسخ إلى جذر Git عند وجود مجلد فرعي للتطبيق |

---

## بعد النشر

- أنشئ **Public Domain** في Railway إذا ظهرت الخدمة كـ Unexposed.
- عيّن `SECRET_KEY` قويًا في متغيرات البيئة على المنصة.

---

## قاعدة البيانات (SQLite)

- الملف `attendance.db` **لا يُرفع** إلى GitHub (موجود في `.gitignore`).
- على الاستضافة السحابية قد تُفقد البيانات عند إعادة النشر أو إعادة تشغيل الحاوية ما لم تُضف قرصًا دائمًا؛ لذلك يُعتبر SQLite مناسبًا للتجارب أو الاستخدام الخفيف.

---

## متغيرات البيئة

- `SECRET_KEY`: مطلوب في الإنتاج (قيمة عشوائية طويلة).
- `PORT`: تضبطه المنصة تلقائيًا.
