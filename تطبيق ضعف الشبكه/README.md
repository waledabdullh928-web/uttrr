# NetMind AI Ultra

NetMind AI Ultra هو تطبيق ذكي لتحليل الإنترنت والشبكات باستخدام الذكاء الاصطناعي وفحص الشبكة من الهاتف.

Features:
- قياس سرعة التحميل والرفع الحقيقي
- اختبار ping و jitter و latency و packet loss و stability
- كشف الأجهزة المتصلة بالواي فاي
- تحليل AI لأسباب ضعف الإنترنت واقتراح DNS
- وضع ألعاب لتحسين تجربة اللعب
- صفحة حماية لمراقبة الشبكة
- صفحة إعدادات مع الوضع الليلي والعربية/الإنجليزية

## Setup
1. ثبت Flutter في جهازك.
2. ضع مشروع Firebase الخاص بك إذا أردت تسجيل دخول Google/email.
3. شغل:
```bash
flutter pub get
flutter run
```

## Backend APIs
- `backend/python_ai/app.py` : تحليل AI و DNS.
- `backend/node_server/server.js` : REST API للاتصال السريع.

## Run Backend
1. Python backend:
```bash
cd backend/python_ai
python -m pip install -r requirements.txt
python app.py
```
2. Node backend:
```bash
cd backend/node_server
npm install
npm start
```

## Deploy Flutter Web via GitHub Actions

To publish the app to the web and open it in a browser immediately, push this repository to GitHub and the included GitHub Actions workflow will build and deploy the web app to GitHub Pages.

Steps:

1. Create a new repository on GitHub and push the project:
```bash
git init
git add .
git commit -m "Initial commit - NetMind AI Ultra"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
```

2. Wait for the Actions workflow (`Build and Deploy Flutter Web to GitHub Pages`) to finish.

3. After the workflow completes, the site will be available at:
```
https://<your-username>.github.io/<your-repo>/
```

Notes:
- If your repo is private, enable GitHub Pages in the repo settings and choose the `gh-pages` branch as the source.
- You can monitor the Actions run in the GitHub Actions tab of your repo.

