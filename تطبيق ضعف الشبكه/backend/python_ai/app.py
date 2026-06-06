from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route('/analyze', methods=['POST'])
def analyze():
    data = request.get_json() or {}
    download = data.get('download', 0)
    upload = data.get('upload', 0)
    ping = data.get('ping', 0)
    jitter = data.get('jitter', 0)
    packet_loss = data.get('packetLoss', 0)
    stability = data.get('stability', 0)

    advice = []
    if download < 20:
        advice.append('سرعة التنزيل منخفضة. تأكد من عدم وجود تطبيقات تستهلك النطاق الترددي.')
    if upload < 10:
        advice.append('سرعة الرفع تحتاج تحسين. قد يكون السبب إعدادات الراوتر أو الشبكة.')
    if ping > 80:
        advice.append('الـ Ping عالي، استخدم خادم أقرب أو اتصال سلكي إن أمكن.')
    if jitter > 30:
        advice.append('الـ Jitter غير مستقر. أعد تشغيل الراوتر وحاول تقليل التداخل.')
    if packet_loss > 5:
        advice.append('فقدان الحزم مرتفع. تحقق من جودة الكابلات و جهاز التوجيه.')
    if stability < 70:
        advice.append('الشبكة غير مستقرة. استخدم وضع الألعاب أو افصل الأجهزة غير الضرورية.')

    if not advice:
        advice.append('الشبكة تبدو جيدة. استمر في مراقبة الأداء.')

    return jsonify({
        'message': ' '.join(advice),
        'result': ' '.join(advice),
    })

@app.route('/dns', methods=['POST'])
def dns():
    return jsonify({'message': 'أفضل DNS: 1.1.1.1 أو 8.8.8.8 لتحسين الاستجابة وتقليل التأخير.'})

@app.route('/gaming', methods=['POST'])
def gaming():
    return jsonify({'message': 'للألعاب، يفضل اختيار خادم قريب، إيقاف الخلفيات، وتشغيل وضع الأداء في الراوتر.'})

@app.route('/router', methods=['POST'])
def router():
    return jsonify({'message': 'ضع الراوتر في مكان مركزي مرتفع وبعيد عن الأجهزة المعدنية لتقليل التشويش.'})

@app.route('/security', methods=['POST'])
def security():
    return jsonify({'message': 'قم بتغيير كلمة مرور الراوتر واستخدم تشفير WPA3 إن توفر. افصل الأجهزة غير المعروفة.'})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
