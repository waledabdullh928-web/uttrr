# NetMind AI Ultra Backend

This workspace contains two sample backend services for NetMind AI Ultra.

## Python AI Backend
Service path: `backend/python_ai/app.py`

Run:
```bash
cd backend/python_ai
python -m pip install -r requirements.txt
python app.py
```

## Node.js Server
Service path: `backend/node_server/server.js`

Run:
```bash
cd backend/node_server
npm install
npm start
```

The mobile app uses the backend API at `http://10.0.2.2:5000` for emulator testing. Adjust base URL for real devices or hosted servers.
