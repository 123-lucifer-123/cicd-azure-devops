from flask import Flask, jsonify
import datetime

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({
        "message": "CI/CD Pipeline App is running!",
        "status": "healthy",
        "timestamp": str(datetime.datetime.now())
    })

@app.route('/health')
def health():
    return jsonify({
        "status": "healthy",
        "uptime": "99.9%",
        "timestamp": str(datetime.datetime.now())
    }), 200

@app.route('/info')
def info():
    return jsonify({
        "app": "CI/CD Demo App",
        "author": "Nayan Nayak",
        "version": "1.0.0",
        "stack": ["Python", "Flask", "Docker", "Azure DevOps"]
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
