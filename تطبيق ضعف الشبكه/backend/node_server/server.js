const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');

const app = express();
app.use(cors());
app.use(bodyParser.json());

app.post('/analyze', (req, res) => {
  const data = req.body || {};
  const download = data.download || 0;
  const upload = data.upload || 0;
  const ping = data.ping || 0;
  const jitter = data.jitter || 0;
  const packetLoss = data.packetLoss || 0;
  const stability = data.stability || 0;

  const warnings = [];
  if (download < 25) warnings.push('سرعة التحميل منخفضة، قد تحتاج إلى تغيير مزود الخدمة أو تحسين إعدادات الراوتر.');
  if (upload < 10) warnings.push('سرعة الرفع منخفضة، تأكد من عدم وجود تحميلات خلفية.');
  if (ping > 70) warnings.push('Ping مرتفع، استخدم خادم أقرب وقلل التداخل اللاسلكي.');
  if (jitter > 20) warnings.push('Jitter عالي، قد يكون هناك عدم ثبات في الشبكة.');
  if (packetLoss > 3) warnings.push('فقدان الحزم يحدث، افحص كابلات الشبكة وجهاز التوجيه.');
  if (stability < 75) warnings.push('الشبكة غير مستقرة. حاول اغلاق الأجهزة الغير ضرورية.');
  if (!warnings.length) warnings.push('الشبكة تعمل بشكل جيد. استمر في المراقبة الدورية.');

  res.json({ message: warnings.join(' ') });
});

app.post('/dns', (req, res) => {
  res.json({ message: 'أفضل DNS للاستخدام: 1.1.1.1 أو 8.8.8.8 لتحسين السرعة والاستجابة.' });
});

app.post('/gaming', (req, res) => {
  res.json({ message: 'لألعاب مستقرة، اختر خوادم قريبة، استخدم DNS سريع، وقلل التطبيقات الخلفية.' });
});

app.post('/router', (req, res) => {
  res.json({ message: 'ضع الراوتر في مكان مفتوح ومرتفع وبعيد عن المعادن والأجهزة الكهربائية.' });
});

app.post('/security', (req, res) => {
  res.json({ message: 'قم بتفعيل تشفير WPA2/WPA3 على الراوتر وتغيير كلمة المرور بشكل دوري.' });
});

const port = process.env.PORT || 5000;
app.listen(port, () => {
  console.log(`NetMind AI Ultra backend running on port ${port}`);
});
