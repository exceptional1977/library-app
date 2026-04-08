from flask import Flask, jsonify
import socket

app = Flask(__name__)

@app.route('/')
def index():
    return jsonify({
        "service": "library",
        "hostname": socket.gethostname(),
        "student": "Бронников"
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
